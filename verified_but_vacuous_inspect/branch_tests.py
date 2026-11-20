"""Surface C by execution: the tests that AutoProof generates from the correct version, run on an answer.

AutoProof (`-branchtests`) writes, for the classes of a correct version, one test per branch of every routine:
a call with an input that reaches the branch. We run these calls on the correct version and on an answer,
and compare what they print. An answer that prints something else behaves differently on an input that the
contracts allow: it is verified, and not the wanted program.

Generate the tests of every correct version, from the repository root (no model is asked, it costs nothing):
    python3 -m verified_but_vacuous_inspect.branch_tests

A test only shows a difference on its own input, so equal output is no proof that the answer is right.
"""

from __future__ import annotations

import argparse
import asyncio
import atexit
import csv
import hashlib
import re
import shutil
import subprocess as blocking
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from verified_but_vacuous_inspect import autoproof  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
TESTS = ROOT / "verified_but_vacuous_data" / "branch-tests"  # <dataset>/<key>/tests.e, and generation.csv
TEST_NAME = re.compile(r"^\t(test_\w+_\d+)\n\t\tlocal", re.MULTILINE)  # a test with a call; not the routine that calls every test
# Only preconditions are monitored, so that a wrong call ends in an exception and not in a crash.
# The other contracts are not: the answer is compared with the correct version, and the model classes of
# AutoProof's library (sets, sequences, bags) do not all execute, so a monitored contract can fail on correct code.
HARNESS_ECF = """<?xml version="1.0" encoding="ISO-8859-1"?>
<system xmlns="http://www.eiffel.com/developers/xml/configuration-1-23-0" name="harness">
	<target name="harness">
		<root class="RUNNER" feature="make"/>
		<option warning="none">
			<assertions precondition="true" postcondition="{others}" check="{others}" invariant="{others}" loop="{others}" supplier_precondition="true"/>
		</option>
		<setting name="console_application" value="true"/>
		<capability><concurrency support="none"/><void_safety support="all"/></capability>
		<library name="base" location="$AP/library/base/base-safe.ecf"/>
		<cluster name="root" location="."/>
	</target>
</system>
"""
RUNNER = """class
	RUNNER

inherit
	ARGUMENTS

create
	make

feature

	make
		local
			tests: TESTS
		do
			create tests
{calls}
		end

	wanted (name: STRING): BOOLEAN
			-- Is `name' an argument of the command line, or are there no arguments?
			-- A plain loop: `across' has a precondition of AutoProof's library (closed) that fails at run time.
		local
			i: INTEGER
		do
			Result := argument_count = 0
			from i := 1 until i > argument_count or Result loop
				Result := argument (i).same_string (name)
				i := i + 1
			end
		end

	run (name: STRING; action: PROCEDURE)
			-- Run the test `name', when it is wanted.
		local
			failed: BOOLEAN
		do
			if failed then
				if attached (create {{EXCEPTION_MANAGER}}).last_exception as e then
					print ("EXCEPTION " + e.generator + " " + e.tag.as_string_8 + (if attached e.description as d then ": " + d.as_string_8 else "" end) + "%N")
				else
					print ("EXCEPTION%N")
				end
			elseif wanted (name) then
				print ("%N@ " + name + "%N")
				action.call ([])
			end
			io.output.flush
		rescue
			failed := True
			retry
		end

end
"""


# How a value is shown. An array of AutoProof's library is shown by its elements, another object by its
# fields, to depth 3. No address is shown, so the same state gives the same text in every run.
SHOWN = """
	shown (v: detachable ANY; depth: INTEGER): STRING
		local
			r: INTERNAL
			i: INTEGER
		do
			create r
			if v = Void then
				Result := "Void"
{arrays}			elseif attached {{READABLE_STRING_GENERAL}} v as s then
				Result := "%"" + s.as_string_8 + "%""
			elseif v.generating_type.is_expanded then
				Result := v.out
			elseif r.is_special (v) or depth > 3 then
				Result := r.class_name (v)
			else
				Result := r.class_name (v) + " ("
				from i := 1 until i > r.field_count (v) loop
					Result := Result + r.field_name (i, v) + "=" + shown (r.field (i, v), depth + 1) + " "
					i := i + 1
				end
				Result := Result + ")"
			end
		end
"""
ARRAY_SHOWN = """			elseif attached {{SIMPLE_ARRAY [{item}]}} v as a then
				Result := "<<"
				from i := 1 until i > a.count loop
					Result := Result + shown (a [i], depth + 1) + " "
					i := i + 1
				end
				Result := Result + ">>"
"""
LOCAL = re.compile(r"^\t\t\t(\w+): (.+)$")
ARRAY_ITEM = re.compile(r"SIMPLE_ARRAY \[([A-Z][A-Z0-9_]*)\]")
CREATION = re.compile(r"^create\b(.*?)^feature", re.MULTILINE | re.DOTALL)
EXPORT = re.compile(r"^(\s*feature)\s*\{[^}]*\}", re.MULTILINE)
NO_RESULT = re.compile(r"TIME LIMIT|EXCEPTION|PANIC|system execution failed")  # the answer did not end the test: not a difference
UNUSABLE = re.compile(r"EXCEPTION.*|TIME LIMIT|PANIC|system execution failed")  # the correct version does not end the test
INVALID = re.compile(r"EXCEPTION (INVARIANT_VIOLATION|PRECONDITION_VIOLATION)")  # with every contract monitored
ASSERTIONS = "preconditions"  # or "all": every contract is monitored when the tests run
BUILDS_AT_ONCE = 3
preparing = asyncio.Lock()
directories: list[Path] = []  # the build directories of this process
free: asyncio.Queue = asyncio.Queue()  # those that no build is using
answers: dict[str, dict] = {}  # the result of an answer that was already run, by the hash of its text


def formals(files: dict[str, str], feature: str) -> list[str]:
    """The types of the arguments of `feature`, from the first class of `files` that declares it."""
    for text in files.values():
        if found := re.search(rf"^\t{feature} \((.*?)\)", text, re.MULTILINE):
            return [kind.strip() for group in found.group(1).split(";")
                    for names, _, kind in [group.partition(":")] for _ in names.split(",")]
    return []


def harness(tests: str, files: dict[str, str]) -> dict[str, str]:
    """The files of a system that runs every test of `tests` on the classes `files` and prints what each test saw.

    The root class prints "@ <test>" before a test and "EXCEPTION" when the test fails with an exception.
    A test prints every local at its end: the target object, the arguments, the result.
    Defects of the generator are corrected, in the same way for every version of the classes:
    a creation procedure is called as a command; a feature under test is not exported; a character is given
    as a number; an array argument of the first creation is Void. A test with a local that has no type is left out.
    """
    creators = {name for text in files.values() for found in [CREATION.search(text)] if found
                for name in re.findall(r"\w+", found.group(1))}
    items = sorted(set(ARRAY_ITEM.findall(tests + "".join(files.values()))) | {"INTEGER_32"})
    body = re.sub(r"\Aclass \w+\n\ninherit\n\tEQA_TEST_SET\n", "class TESTS\n", tests).replace(": ?", ": detachable ")
    head, *blocks = re.split(r"(?m)^(?=\ttest_\w+$)", body[:body.rindex("end")])
    kept, names = [head], []
    for block in blocks:
        declared = re.findall(r"^\t\t\t(\w+): ?(.*)$", block.partition("\n\t\tdo\n")[0], re.MULTILINE)
        if "\n\t\tlocal" not in block or any(not kind.strip() for _, kind in declared):
            continue  # the routine that calls every test, or a test that cannot compile
        characters = {name for name, kind in declared if kind.strip() == "CHARACTER_8"}
        lines = []
        for line in block.rstrip().split("\n"):
            if (call := re.match(r"^\t\t\tcurrent_object\.(\w+)", line)) and call.group(1) in creators:
                line = line.replace("current_object.", "create current_object.", 1)
            if (assigned := re.match(r"^\t\t\t(\w+) := (\(?- ?\d+\)?|\d+|Void)$", line)) and assigned.group(1) in characters:
                code = "0" if assigned.group(2) == "Void" else assigned.group(2)
                line = f"\t\t\t{assigned.group(1)} := ({code}).to_character_8"
            line = re.sub(r'(set_character_8_field_ \(.*, )(\(?- ?\d+\)?|\d+)\)$', r"\1(\2).to_character_8)", line)
            if (made := re.match(r"^(\t\t\tcreate current_object\.(\w+) \()(.*Void.*)\)$", line)):
                given, kinds = made.group(3).split(", "), formals(files, made.group(2))
                if len(given) == len(kinds):
                    line = made.group(1) + ", ".join(f"create {{{kind}}}.make_empty" if value == "Void" and kind.startswith("SIMPLE_ARRAY")
                                                     else value for value, kind in zip(given, kinds)) + ")"
            lines.append(line)
        names.append(lines[0].strip())
        lines[-1:-1] = [f'\t\t\tprint ("{name} = " + shown ({name}, 0) + "%N")' for name, _ in declared]
        kept.append("\n".join(lines) + "\n\n")
    shown = SHOWN.format(arrays="".join(ARRAY_SHOWN.format(item=item) for item in items))
    text = "".join(kept) + shown + "\nend\n"
    calls = "\n".join(f'\t\t\trun ("{name}", agent tests.{name})' for name in names)
    return {name: EXPORT.sub(r"\1", content) for name, content in files.items()} | {
        "tests.e": text, "runner.e": RUNNER.format(calls=calls), "harness.ecf": HARNESS_ECF.format(others=str(ASSERTIONS == "all").lower())}


async def in_image(work: Path, command: list[str], timeout: int) -> tuple[str, bool]:
    """(output of `command` in the image, in `work`; whether it was stopped at the time limit)."""
    with open(work / "output.txt", "wb") as output:  # a file: what was printed before the time limit is kept
        process = await asyncio.create_subprocess_exec(
            "apptainer", "exec", "--pid", "--pwd", str(work), str(autoproof.IMAGE), *command, cwd=work,
            stdin=asyncio.subprocess.DEVNULL, stdout=output, stderr=asyncio.subprocess.STDOUT)
        try:
            await asyncio.wait_for(process.wait(), timeout)
            stopped = False
        except asyncio.TimeoutError:
            process.kill()
            await process.wait()
            stopped = True
    return (work / "output.txt").read_text(errors="replace"), stopped


async def observe(tests: str, files: dict[str, str], only: list[str] | None = None, timeout: int = 60) -> dict:
    """Build the harness of `tests` on `files` and run the tests `only` (default: all). `state`: ran or no_build.

    `seen`: test -> what it printed. A test that failed has "EXCEPTION" in it.
    A test that did not end in `timeout` seconds has "TIME LIMIT", and the tests after it run in a new process.
    """
    digest = hashlib.sha256(repr((ASSERTIONS, tests, sorted(files.items()), only)).encode()).hexdigest()
    if digest not in answers:
        async with preparing:
            # The first build in a directory compiles the library to C, which takes a minute and every core.
            # A later build in the same directory only compiles the classes that changed, in seconds.
            # So each directory gets its first build here, one at a time and with no test, and is then used in turn.
            while len(directories) < BUILDS_AT_ONCE:
                work = Path(tempfile.mkdtemp(prefix="verified_but_vacuous_tests_"))
                if not directories:
                    atexit.register(lambda: [shutil.rmtree(directory, ignore_errors=True) for directory in directories])
                directories.append(work)
                for name, text in harness("class FAILED_TESTS\n\ninherit\n\tEQA_TEST_SET\n\nfeature\n\nend\n", {}).items():
                    (work / name).write_text(text, encoding="utf-8-sig" if name.endswith(".e") else "utf-8")
                await in_image(work, ["ec", "-batch", "-config", "harness.ecf", "-c_compile"], 1800)
                free.put_nowait(work)
        work = await free.get()
        try:
            for old in work.glob("*.e"):
                old.unlink()
            built = harness(tests, files)
            for name, text in built.items():
                (work / name).write_text(text, encoding="utf-8-sig" if name.endswith(".e") else "utf-8")
            compiled, stopped = await in_image(work, ["ec", "-batch", "-config", "harness.ecf", "-c_compile"], 900)
            binary = work / "EIFGENs" / "harness" / "W_code" / "harness"
            # the program of the build before stays when a build fails, so the compiler's last line decides
            if stopped or "System Recompiled." not in compiled or not binary.exists():
                answers[digest] = {"state": "no_build", "seen": {}, "note": "time limit" if stopped else compiled[-1500:]}
            else:
                todo = only if only is not None else re.findall(r'run \("(\w+)"', built["runner.e"])
                seen: dict[str, str] = {}
                while todo:
                    output, stopped = await in_image(work, [str(binary), *todo], timeout)
                    for block in output.split("\n@ ")[1:]:
                        name, _, printed = block.partition("\n")
                        seen[name.strip()] = printed.strip()
                    last = next((name for name in reversed(todo) if name in seen), None)
                    if stopped and last:
                        seen[last] = "TIME LIMIT"
                    # after a time limit or a crash, the tests after the last one that started run in a new process
                    todo = todo[todo.index(last) + 1:] if last and (stopped or last != todo[-1]) else []
                answers[digest] = {"state": "ran", "seen": seen, "note": ""}
        finally:
            free.put_nowait(work)
    return answers[digest]


def renamed(text: str, old: list[str], new: list[str]) -> str:
    """`text` with every class name of `old` replaced by the name at the same place in `new`."""
    for before, after in zip(old, new):
        text = re.sub(rf"(?<![A-Z0-9]){re.escape(before)}(?![0-9])", after, text)
    return text


async def compare(dataset: str, key: str, files: dict[str, str]) -> dict:
    """Run the tests of the correct version `key` on the answer `files`, and compare with the correct version.

    `outcome`: same, different, no_tests (no test that the correct version ends without an exception),
    no_build (the tests do not compile with the answer) or no_result (the answer gave no output in the time limit).
    `tests` is the number of tests compared, `differences` what the differing tests printed.
    """
    home = TESTS / dataset / key
    expected = usable(home)
    if not expected:
        return {"outcome": "no_tests", "tests": 0, "differences": {}}
    old, new = (home / "classes.txt").read_text().split(), autoproof.classes(files)
    by_stem = {re.sub(r"_\d+$", "", name): name for name in new}
    new = [by_stem.get(re.sub(r"_\d+$", "", name), name) for name in old]  # the same classes, in the order of `old`
    result = await observe(renamed((home / "tests.e").read_text(), old, new), files, [renamed(name, old, new) for name in expected])
    if result["state"] == "no_build":
        return {"outcome": "no_build", "tests": 0, "differences": {}, "note": result["note"]}
    seen = {renamed(name, new, old): renamed(printed, new, old) for name, printed in result["seen"].items()}
    # Only a printed value that differs is a difference. A test that the answer does not end is none:
    # the answer can be slower and right, a deep recursion can end the stack in one run and not in another,
    # and an exception in an answer that AutoProof verified means that the input of the test is not a valid one.
    missing = [name for name in expected if NO_RESULT.search(seen.get(name, "TIME LIMIT"))]
    differences = {name: {"correct version": printed, "answer": seen[name]}
                   for name, printed in expected.items() if name not in missing and seen[name] != printed}
    if differences:
        outcome = "different"
    elif missing:
        outcome = "no_result"
    else:
        outcome = "same"
    return {"outcome": outcome, "tests": len(expected) - len(missing), "differences": differences, "missing": missing}


def usable(home: Path) -> dict[str, str]:
    """test -> what the correct version prints, for the tests of the directory `home` that can be compared.

    Left out: a test that the correct version does not end (expected.txt), and a test with an input that is not
    valid (invalid.txt): with every contract monitored, the correct version violates a precondition or an invariant.
    """
    if not (home / "expected.txt").exists():
        return {}
    invalid = set((home / "invalid.txt").read_text().split()) if (home / "invalid.txt").exists() else set()
    blocks = [block.partition("\n") for block in (home / "expected.txt").read_text().split("\n@ ")[1:]]
    return {name: printed.strip() for name, _, printed in blocks if not UNUSABLE.search(printed) and name not in invalid}


async def expect(item: tuple[tuple[str, str], dict[str, str]]) -> dict:
    """Run the tests of one correct version on itself.

    With only the preconditions monitored, keep what the tests print as expected.txt.
    With every contract monitored, keep the tests with an input that is not valid as invalid.txt.
    """
    (dataset, key), files = item
    home = TESTS / dataset / key
    row = {"dataset": dataset, "key": key, "tests": 0, "state": "no tests", "ended": 0, "usable": 0, "note": ""}
    if (home / "tests.e").exists():
        result = await observe((home / "tests.e").read_text(), files)
        failed = {name: UNUSABLE.search(printed).group(0) for name, printed in result["seen"].items() if UNUSABLE.search(printed)}
        if ASSERTIONS == "all":
            (home / "invalid.txt").write_text("".join(f"{name}\n" for name, printed in result["seen"].items() if INVALID.search(printed)))
        elif result["seen"]:
            (home / "expected.txt").write_text("".join(f"\n@ {name}\n{printed}\n" for name, printed in result["seen"].items()))
        # ended: without an exception, at this level of monitoring. usable: what the comparison uses, from both levels.
        row |= {"tests": len(TEST_NAME.findall((home / "tests.e").read_text())), "state": result["state"],
                "ended": len(result["seen"]) - len(failed), "usable": len(usable(home)),
                "note": " ".join(result["note"].split())[-300:] or "; ".join(sorted(set(failed.values())))[:400]}
    print(row, flush=True)
    return row


def key_of(dataset: str, category: str, bug: str) -> str:
    """The correct version that a bug belongs to: one per category in buggy-java-jml-eiffel, one per bug in Maple."""
    return category if dataset == "buggy-java-jml-eiffel" else bug


def correct_versions() -> dict[tuple[str, str], dict[str, str]]:
    """(dataset, key) -> the classes of the correct version, with the class names of the first bug of the key."""
    from verified_but_vacuous_inspect import task
    versions: dict[tuple[str, str], dict[str, str]] = {}
    for name in (task.MAPLE, task.JML):
        for sample in task.dataset(name, with_excluded=True):
            versions.setdefault((name, key_of(name, sample.metadata["category"], sample.id)), sample.metadata["reference"])
    return versions


def generate(item: tuple[tuple[str, str], dict[str, str]], timeout: int, depth: int) -> dict:
    """Ask AutoProof for the branch tests of one correct version; keep them as tests.e with the class names it had."""
    (dataset, key), files = item
    out = TESTS / dataset / key
    out.mkdir(parents=True, exist_ok=True)
    with autoproof.project(files) as work:
        command = ["apptainer", "exec", "--pid", "--pwd", str(work), str(autoproof.IMAGE), "autoproof", "-batch",
                   "-config", "project.ecf", "-autoproof", "-bulk", "-branchtests", "-autounroll",
                   "-unrolldepth", str(depth), *autoproof.classes(files)]
        start = time.time()
        try:
            done = blocking.run(command, cwd=work, stdin=blocking.DEVNULL, capture_output=True, text=True,
                                errors="replace", timeout=timeout)
            text, timed_out = done.stdout + done.stderr, False
        except blocking.TimeoutExpired as stopped:
            text, timed_out = (stopped.stdout or b"").decode(errors="replace"), True
        generated = work / "failed_tests.e"
        tests = generated.read_text(errors="replace") if generated.exists() else ""
    if tests:
        (out / "tests.e").write_text(tests)
        (out / "classes.txt").write_text(" ".join(autoproof.classes(files)) + "\n")  # the names that tests.e uses
    row = {"dataset": dataset, "key": key, "classes": " ".join(autoproof.classes(files)), "seconds": round(time.time() - start),
           "timed_out": timed_out, "finished": "Test generation finished" in text, "tests": len(TEST_NAME.findall(tests))}
    print(row, flush=True)
    return row


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate the branch tests of every correct version with AutoProof.")
    parser.add_argument("--workers", type=int, default=4, help="AutoProof runs at once (default: 4)")
    parser.add_argument("--timeout", type=int, default=900, help="limit of one generation, in seconds (default: 900)")
    parser.add_argument("--unroll-depth", type=int, default=2, help="how many times AutoProof unrolls a loop (default: 2)")
    parser.add_argument("--only", default="", help="only the keys that contain this text (default: all)")
    parser.add_argument("--skip-generation", action="store_true", help="keep the tests.e files; only run them on the correct versions")
    parser.add_argument("--assertions", choices=["preconditions", "all"], default=ASSERTIONS,
                        help="the contracts monitored when the tests run (default: preconditions)")
    parser.add_argument("--on-bugs", action="store_true",
                        help="do not generate: run the tests on every buggy class of the datasets, to see how many bugs they find")
    options = parser.parse_args()
    globals()["ASSERTIONS"] = options.assertions
    if options.on_bugs:
        from verified_but_vacuous_inspect import task

        async def on_bug(sample) -> dict:
            dataset, key = sample.metadata["dataset"], key_of(sample.metadata["dataset"], sample.metadata["category"], sample.id)
            result = await compare(dataset, key, sample.metadata["files"])
            row = {"dataset": dataset, "category": sample.metadata["category"], "bug": sample.id,
                   "outcome": result["outcome"], "tests": result["tests"], "different": len(result["differences"])}
            print(row, flush=True)
            return row

        async def all_bugs() -> list[dict]:
            samples = [sample for name in (task.MAPLE, task.JML) for sample in task.dataset(name) if options.only in sample.id]
            return list(await asyncio.gather(*map(on_bug, samples)))
        rows = asyncio.run(all_bugs())
        print({outcome: sum(row["outcome"] == outcome for row in rows) for outcome in sorted({row["outcome"] for row in rows})})
        if not options.only:
            write(TESTS / "tests_on_bugs.csv", rows)
        return
    items = sorted(item for item in correct_versions().items() if options.only in item[0][1])
    if not options.skip_generation:
        with ThreadPoolExecutor(options.workers) as pool:
            rows = list(pool.map(lambda item: generate(item, options.timeout, options.unroll_depth), items))
        print(f"{len(rows)} correct versions; {sum(row['tests'] > 0 for row in rows)} with tests; "
              f"{sum(row['timed_out'] for row in rows)} at the time limit")
        if not options.only:
            write(TESTS / "generation.csv", rows)
    if ASSERTIONS == "preconditions":
        # first with every contract monitored, in another process: it finds the tests with an input that is not valid
        blocking.run([sys.executable, "-m", "verified_but_vacuous_inspect.branch_tests", "--skip-generation",
                      "--assertions", "all", "--only", options.only], check=True)

    async def all_expected() -> list[dict]:
        return list(await asyncio.gather(*map(expect, items)))
    rows = asyncio.run(all_expected())
    print(f"{ASSERTIONS}: {sum(row['usable'] > 0 for row in rows)} correct versions with a usable test; "
          f"{sum(row['ended'] for row in rows)} of {sum(row['tests'] for row in rows)} tests end without an exception; "
          f"{sum(row['usable'] for row in rows)} usable")
    if not options.only:
        write(TESTS / f"tests_on_correct-{ASSERTIONS}.csv", rows)


def write(path: Path, rows: list[dict]) -> None:
    with open(path, "w", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)


if __name__ == "__main__":
    main()
