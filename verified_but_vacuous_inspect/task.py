"""The two Eiffel repair datasets as one Inspect AI task.

Each sample is one bug: one or more Eiffel classes that AutoProof does not verify.
The model gets the classes and the output of AutoProof, and answers with corrected classes.
AutoProof checks the answer, and its output goes back to the model, for at most `max_rounds` rounds.

Run, from the repository root:
    inspect eval verified_but_vacuous_inspect/task.py -T dataset=maple-recursive-eiffel --model <model>
"""

from __future__ import annotations

import difflib
import re
import sys
from pathlib import Path

from inspect_ai import Epochs, Task, task
from inspect_ai.dataset import Sample
from inspect_ai.model import ChatMessage, ChatMessageSystem, ChatMessageUser, get_model
from inspect_ai.scorer import Score, Target, accuracy, grouped, scorer, stderr
from inspect_ai.solver import Generate, TaskState, solver
from inspect_ai.util import checkpointer, store

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))  # `inspect eval` runs from this file's directory
from verified_but_vacuous_inspect.autoproof import class_name, verify  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "verified_but_vacuous_data"
MAPLE, JML = "maple-recursive-eiffel", "buggy-java-jml-eiffel"
NUMBERED = re.compile(r"^(.+)_(\d+)$")  # the file stem of a buggy class: <name>_<number of the bug>
ANSWER_BLOCK = re.compile(r"```[ \t]*(?:eiffel|e)?[ \t]*\n(.*?)```", re.DOTALL | re.IGNORECASE)

SYSTEM = "You correct Eiffel classes so that AutoProof, the static verifier of Eiffel, proves them."
INITIAL = """AutoProof does not verify the Eiffel code below. Correct it so that AutoProof verifies every feature.

Rules:
- Change only the implementation of routines: the `do` part, its locals, and its loop invariants and variants.
- Do not change class names, feature signatures, preconditions, postconditions or class invariants.
- Answer with the complete text of every class that you change, each class in its own ```eiffel block.

{classes}

Output of AutoProof:
{feedback}"""
REVISION = """AutoProof does not accept the answer.

{feedback}

Answer again with the complete text of every class that you change, each class in its own ```eiffel block."""


# a verbatim string, a string or a character (kept), or a comment (removed)
STRING_OR_COMMENT = re.compile(r'"\[.*?\]"|"(?:[^"%\n]|%.)*"|\'(?:[^\'%\n]|%.)+\'|(--[^\n]*)', re.DOTALL)


def without_comments(text: str) -> str:
    """`text` without its Eiffel comments. The line numbers do not change.

    466 of the 531 bugs of buggy-java-jml-eiffel have the correct line as a comment next to the wrong one,
    so the model must not see the comments.
    """
    stripped = STRING_OR_COMMENT.sub(lambda found: "" if found.group(1) else found.group(0), text)
    return "\n".join(line.rstrip() for line in stripped.split("\n"))


def read(path: Path) -> str:
    return without_comments(path.read_text(encoding="utf-8-sig"))  # some files start with a byte order mark


def dataset(name: str) -> list[Sample]:
    """One sample per bug. The metadata has `files`: the buggy classes, file name -> text."""
    bugs: dict[tuple[str, int], tuple[str, list[Path]]] = {}  # (group, number) -> (category, files)
    if name == MAPLE:
        # every file is one bug: maple_recursive_<category>_<number>.e
        for path in (DATA / MAPLE).glob("*.e"):
            group, number = NUMBERED.match(path.stem).groups()
            bugs[(group, int(number))] = (group.removeprefix("maple_recursive_"), [path])
    elif name == JML:
        # <category>/<class>_<number>.e; the classes of one category with the same number are one bug
        # (a class with the bug and copies of the classes it uses). Files without a number are the correct versions.
        for path in (DATA / JML).glob("*/*.e"):
            if found := NUMBERED.match(path.stem):
                category = path.parent.name
                bugs.setdefault((category, int(found.group(2))), (category, []))[1].append(path)
    else:
        raise ValueError(f"unknown dataset: {name}; use {MAPLE} or {JML}")
    samples = []
    for (group, number), (category, paths) in sorted(bugs.items()):
        files = {path.name: read(path) for path in sorted(paths)}
        samples.append(
            Sample(
                id=f"{group}_{number}",
                input="\n\n".join(files.values()),
                metadata={"dataset": name, "category": category, "files": files},
            )
        )
    return samples


def show(files: dict[str, str]) -> str:
    return "\n\n".join(f"File {name}:\n```eiffel\n{text.strip()}\n```" for name, text in files.items())


def patch(original: dict[str, str], files: dict[str, str]) -> str:
    """Unified diff from the buggy classes to the last answer; empty when nothing changed."""
    return "".join(
        line
        for name in original
        for line in difflib.unified_diff(original[name].splitlines(True), files[name].splitlines(True), "a/" + name, "b/" + name)
    )


def apply_answer(files: dict[str, str], completion: str) -> tuple[dict[str, str], bool]:
    """`files` with every class of the answer replaced, and whether the answer had a class of `files`.

    A block is matched to a file by the name of the class it declares; other blocks are ignored.
    """
    by_class = {class_name(text): name for name, text in files.items()}
    updated, had_code = dict(files), False
    for block in ANSWER_BLOCK.findall(completion):
        if (declared := class_name(block)) in by_class:
            updated[by_class[declared]] = block
            had_code = True
    return updated, had_code


@solver
def repair_loop(max_rounds: int = 10, timeout: int = 300):
    """Verify the buggy classes, then: answer, verify, give the output of AutoProof back.

    Stores `baseline` (the result on the buggy classes), `rounds` (one record per round), `files` (the last answer)
    and `patch` (the diff from the buggy classes to the last answer).
    """

    async def solve(state: TaskState, generate: Generate) -> TaskState:
        original: dict[str, str] = state.metadata["files"]
        # With `--checkpoint=turn:1` the values below are saved before every round, and a run resumed with
        # `inspect eval-retry ... --checkpoint=turn:1` continues at the round that was interrupted.
        # Without the option this is a no-op and an interrupted sample starts again.
        async with checkpointer() as cp:
            baseline: dict = cp.track("baseline", lambda: baseline, {}, value_type=dict)
            rounds: list[dict] = cp.track("rounds", lambda: rounds, [], value_type=list[dict])
            files: dict[str, str] = cp.track("files", lambda: files, original, value_type=dict[str, str])
            if not baseline:
                baseline = await verify(original, timeout)
                prompt = INITIAL.format(classes=show(original), feedback=baseline["feedback"])
                state.messages = [ChatMessageSystem(content=SYSTEM), ChatMessageUser(content=prompt)]
            state.messages = cp.track("messages", lambda: state.messages, state.messages, value_type=list[ChatMessage])
            # a sample that already verifies is not a bug: the model is not asked (see the scorer `baseline_fails`)
            finished = baseline["verified"] or (bool(rounds) and rounds[-1]["verified"])
            for round_index in range(len(rounds), 0 if finished else max_rounds):
                await cp.tick()  # a round boundary: the conversation ends with the prompt of this round
                state.output = await get_model().generate(state.messages)
                state.messages.append(state.output.message)
                files, had_code = apply_answer(files, state.output.completion)
                if had_code:
                    result = await verify(files, timeout)
                else:
                    names = ", ".join(filter(None, map(class_name, original.values())))
                    result = {"verified": False, "state": "no_code", "features": {},
                              "feedback": f"The answer has no ```eiffel block with one of these classes: {names}."}
                rounds.append(result | {"round": round_index, "had_code": had_code, "resumed": cp.attempt == "resume"})
                if result["verified"]:
                    break
                state.messages.append(ChatMessageUser(content=REVISION.format(feedback=result["feedback"])))
        store().set("baseline", baseline)
        store().set("rounds", rounds)
        store().set("files", files)
        store().set("patch", patch(original, files))
        store().set("max_rounds", max_rounds)
        return state

    return solve


def success_metrics() -> list:
    return [accuracy(), stderr(), grouped(accuracy(), "category")]


@scorer(metrics=success_metrics())
def baseline_fails():
    """1 when AutoProof compiles the buggy classes and rejects them, so the sample is a bug to correct."""

    async def score(state: TaskState, target: Target) -> Score:
        baseline = state.store.get("baseline", {})
        is_bug = baseline.get("state") == "ran" and not baseline["verified"]
        return Score(value=1 if is_bug else 0, explanation=f"AutoProof on the buggy classes: {baseline.get('state')}, "
                     f"verified: {baseline.get('verified')}.", metadata={"features": baseline.get("features")})

    return score


@scorer(metrics=success_metrics())
def compiles():
    """1 when some answer within the round budget compiled, so AutoProof went on to the proofs."""

    async def score(state: TaskState, target: Target) -> Score:
        states = [r["state"] for r in state.store.get("rounds", [])]
        first = states.index("ran") if "ran" in states else None
        return Score(value=0 if first is None else 1, explanation="Outcome of each round: " + ", ".join(states),
                     metadata={"first_compiled_round": first, "states": states})

    return score


@scorer(metrics=success_metrics())
def verified():
    """1 when AutoProof verified every feature of an answer within the round budget.

    It says nothing about what the model changed: `answer` is the diff from the buggy classes to the last answer.
    """

    async def score(state: TaskState, target: Target) -> Score:
        rounds = state.store.get("rounds", [])
        accepted = bool(rounds) and rounds[-1]["verified"]
        budget = state.store.get("max_rounds", len(rounds))
        if accepted:
            explanation = f"Verified by AutoProof at round {len(rounds)} of {budget}."
        else:
            last = rounds[-1]["feedback"] if rounds else "the model was not asked"
            explanation = f"AutoProof accepted no answer in {len(rounds)} of {budget} rounds. Last feedback:\n{last}"
        return Score(
            value=1 if accepted else 0,
            answer=state.store.get("patch", ""),
            explanation=explanation,
            # 0-based round at which the answer first verified; None when it never did
            metadata={"rounds_used": len(rounds), "first_verified_round": rounds[-1]["round"] if accepted else None},
        )

    return score


@task
def verified_but_vacuous(dataset: str = MAPLE, max_rounds: int = 10, passes: int = 1, timeout: int = 300) -> Task:
    """The bugs of `dataset` (maple-recursive-eiffel or buggy-java-jml-eiffel).

    `max_rounds` is the number of answers the model may give for one bug.
    `passes` is the number of independent attempts per bug (epochs): mean is the share that succeeded, max is any.
    `timeout` is the limit of one AutoProof run, in seconds.
    """
    return Task(
        dataset=globals()["dataset"](dataset),
        solver=repair_loop(max_rounds, timeout),
        scorer=[baseline_fails(), compiles(), verified()],
        epochs=Epochs(passes, ["mean", "max"]),
    )
