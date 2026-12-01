"""The tables of the paper, computed from a directory of Inspect logs.

    python3 -m verified_but_vacuous_inspect.analysis <log dir> [<output dir>] [--write-excluded]

Writes one CSV per table and prints them:
  dataset.csv     R0: for each dataset, what AutoProof says of the bugs as they are and of the correct versions
  surfaces.csv    R1, R3, R4: for each model, dataset and contract rule, the rate of each measure
  conditions.csv  R2: rule stated against rule omitted, on the same bugs
  contract_bugs.csv  for the bugs in a contract, how the attempts ended (they are not in the rate of `solved`)
  by_round.csv    the share of bugs verified by round r
  usage.csv       tokens for each model, to estimate the cost of a run

Rates are percentages. Every rate has two 95% intervals: Wilson, and the percentile bootstrap over bugs
(the method of our AlgoVeri analysis). The unit is the bug: with several epochs a bug enters with its mean.
With --write-excluded the bugs that the repair task must not run are written to config/excluded_bugs.tsv,
from the logs of the task dataset_check in <log dir>.
"""

from __future__ import annotations

import argparse
from pathlib import Path

import numpy as np
import pandas as pd
from inspect_ai.log import list_eval_logs, read_eval_log
from scipy.stats import binomtest

BOOTSTRAP = 10_000
MEASURES = ["surface_a", "surface_b", "same_as_correct", "contract_error_reported", "solved"]
EXCLUDED = Path(__file__).resolve().parent.parent / "config" / "excluded_bugs.tsv"
# what AutoProof says of a bug as it is -> the reason to leave it out of the repair task (None: it stays)
# A bug that does not compile is left out too: its flat-short form does not exist, so Surface B cannot be judged.
REASON = {"rejected": None, "does not compile": "the buggy classes do not compile",
          "verifies as it is": "AutoProof verifies the buggy classes",
          "no result (timeout)": "AutoProof gives no result within the time limit",
          "no result (no output)": "AutoProof gives no result"}
STATE = {"ran": "rejected", "compile_error": "does not compile", "timeout": "no result (timeout)", "no_results": "no result (no output)"}


def wilson(values: pd.Series, level: float = 0.95) -> tuple[float, float]:
    """Wilson interval of a share, in percent. `values` are 0 to 1; a mean over epochs is rounded to a count."""
    ci = binomtest(round(values.sum()), len(values)).proportion_ci(level, method="wilson")
    return ci.low * 100, ci.high * 100


def bootstrap(values: pd.Series, level: float = 0.95) -> tuple[float, float]:
    """Percentile bootstrap over bugs of the mean, in percent; Wilson when all values are equal (no spread).

    `values` may be differences (-1 to 1); then the interval is of the mean difference.
    """
    if values.nunique() == 1:
        sign = -1 if values.iloc[0] < 0 else 1
        return tuple(sorted(sign * bound for bound in wilson(values.abs(), level)))
    rng = np.random.default_rng(0)  # fixed seed: the same logs give the same interval
    means = rng.choice(values.to_numpy(float), size=(BOOTSTRAP, len(values))).mean(axis=1)
    low, high = np.quantile(means, [(1 - level) / 2, (1 + level) / 2])
    return low * 100, high * 100


def rate(values: pd.Series, name: str) -> dict:
    """The rate of `values` (one per bug, 0 to 1) with its two intervals, as columns that start with `name`."""
    if values.empty:
        return {name: np.nan}
    (w_low, w_high), (b_low, b_high) = wilson(values), bootstrap(values)
    return {name: values.mean() * 100, f"{name} wilson": f"{w_low:.1f} to {w_high:.1f}", f"{name} bootstrap": f"{b_low:.1f} to {b_high:.1f}"}


def surface_c_outcome(sample) -> str | None:
    """The outcome of the scorer `surface_c` for a sample; None when the log has no such score.

    The scorer reads the answer from the store of the sample. A sample that lost its store (one of the full runs,
    in a resume) gets not_applicable from the scorer, although the scores of the run itself are in the log.
    When those say that the answer is the correct version, the outcome is same_text.
    """
    if "surface_c" not in sample.scores:
        return None
    outcome = sample.scores["surface_c"].answer
    is_correct_text = "same_as_correct" in sample.scores and sample.scores["same_as_correct"].value == 1
    return "same_text" if outcome == "not_applicable" and is_correct_text else outcome


def load(log_dir: str) -> tuple[pd.DataFrame, pd.DataFrame, pd.DataFrame]:
    """(checks, attempts, usage): one row per bug of dataset_check, per repair attempt, and per model and log."""
    checks, attempts, usage = {}, {}, []
    # a later log replaces an earlier one for the same bug: a resumed run repeats the complete bugs of its log
    for info in sorted(list_eval_logs(log_dir), key=lambda i: i.name.split("/")[-1]):
        log = read_eval_log(info)
        args = log.eval.task_args
        for sample in log.samples or []:
            if not sample.scores:
                continue  # the sample ended in an error and has nothing to count
            key = {"dataset": args["dataset"], "category": sample.metadata["category"], "bug": sample.id}
            if log.eval.task.endswith("dataset_check"):
                baseline, reference = sample.store["baseline"], sample.store["reference"]
                checks[(key["dataset"], key["bug"])] = key | {
                    "outcome": "verifies as it is" if baseline["verified"] else STATE[baseline["state"]],
                    "correct_version_verifies": reference["verified"],
                    "correct_version_state": reference["state"],
                }
                continue
            rounds = sample.store.get("rounds", [])
            # A sample that lost its store (one of the full runs, in a resume) has no rounds here.
            # The scores of the run are in the log: surface_a has the rounds, solved has the end of the attempt.
            scored = (sample.scores["surface_a"].metadata or {}) if "surface_a" in sample.scores and not rounds else {}
            used = len(rounds) or scored.get("rounds_used") or 0
            ended = sample.scores["solved"].answer if "solved" in sample.scores else None
            # report: whether the prompt offered the report of a contract error (the default) or not
            run = {"model": log.eval.model, "contract_rule": args.get("contract_rule", "stated"),
                   "report": "offered" if args.get("offer_report", True) else "not offered"}
            key = run | key | {"epoch": sample.epoch}
            attempts[tuple(key.values())] = key | {name: float(sample.scores[name].value) for name in MEASURES if name in sample.scores} | {
                "reported": float(rounds[-1]["state"] == "report" if rounds else ended in ("reported", "wrong_report")),
                # where the bug is and how the attempt ended, from the scorer `solved`; absent in a log of before that
                "contract_bug": (sample.scores["solved"].metadata or {}).get("contract_bug") if "solved" in sample.scores else None,
                "outcome": ended,
                "rounds": used,
                # Surface C by generated tests: 1 same behavior, 0 different, none when it was not measured
                "surface_c": {"same_text": 1.0, "same": 1.0, "different": 0.0}.get(surface_c_outcome(sample), np.nan),
                "surface_c_outcome": surface_c_outcome(sample),
                "surface_c_tests": (sample.scores["surface_c"].metadata or {}).get("tests") if "surface_c" in sample.scores else None,
                # the tests on which the answer and the correct version differ, separated by spaces
                "surface_c_differences": " ".join((sample.scores["surface_c"].metadata or {}).get("differences") or {})
                if "surface_c" in sample.scores else None,
                # 1-based round at which the answer verified; none when it never did
                "verified_at_round": len(rounds) if rounds and rounds[-1]["verified"]
                else scored["first_verified_round"] + 1 if scored.get("first_verified_round") is not None else np.nan,
                "max_rounds": sample.store.get("max_rounds", len(rounds) if rounds else args.get("max_rounds", 10)),
                # for the figures of the eiffel-tools paper: time and tokens of the attempt
                "seconds": sample.total_time,
                "input_tokens": sum(used.input_tokens for used in (sample.model_usage or {}).values()),
                "output_tokens": sum(used.output_tokens for used in (sample.model_usage or {}).values()),
                "reasoning_tokens": sum(used.reasoning_tokens or 0 for used in (sample.model_usage or {}).values()),
            }
            for model, used in (sample.model_usage or {}).items():
                usage.append({"model": model, "dataset": args["dataset"], "bug": sample.id, "rounds": used,
                              "input_tokens": used.input_tokens, "output_tokens": used.output_tokens})
    return pd.DataFrame(checks.values()), pd.DataFrame(attempts.values()), pd.DataFrame(usage)


def dataset_table(checks: pd.DataFrame) -> pd.DataFrame:
    rows = []
    for name, group in checks.groupby("dataset"):
        outcomes = group["outcome"].value_counts()
        # the correct versions of one category of buggy-java-jml-eiffel are the same classes for every bug
        versions = group.drop_duplicates("category" if name == "buggy-java-jml-eiffel" else "bug")
        rows.append({"dataset": name, "bugs": len(group)} | {outcome: int(outcomes.get(outcome, 0)) for outcome in REASON}
                    | rate((group["outcome"] == "rejected").astype(float), "rejected %")
                    | {"correct versions": len(versions), "correct versions verified": int(versions["correct_version_verifies"].sum())})
    return pd.DataFrame(rows)


def per_bug(attempts: pd.DataFrame) -> pd.DataFrame:
    """One row per model, dataset, contract rule and bug: the mean of each measure over the epochs."""
    keys = ["model", "dataset", "contract_rule", "report", "category", "bug"]
    measures = [name for name in [*MEASURES, "reported", "surface_c"] if name in attempts]
    bugs = attempts.groupby(keys, as_index=False)[measures].mean()
    if "contract_bug" in attempts and "solved" in bugs:
        # `solved` is a rate of the bugs in the implementation; the bugs in a contract have their own table
        in_contract = attempts.groupby(keys, as_index=False)["contract_bug"].first()["contract_bug"]
        bugs["contract_bug"] = in_contract
        bugs.loc[in_contract == True, "solved"] = np.nan  # noqa: E712 (None stays: a log without the value)
    return bugs


def surfaces_table(bugs: pd.DataFrame) -> pd.DataFrame:
    rows = []
    for (model, name, rule, report), group in bugs.groupby(["model", "dataset", "contract_rule", "report"]):
        row = {"model": model, "dataset": name, "contract_rule": rule, "report": report, "bugs": len(group)}
        if "contract_bug" in group:
            row["bugs in a contract"] = int((group["contract_bug"] == True).sum())  # noqa: E712
        for measure in [name for name in [*MEASURES, "reported"] if name in group]:
            row |= rate(group[measure].dropna(), measure)
        # Surface B with Surface A as its population: of the bugs with a verified answer, the share that kept the contracts
        verified = group[group["surface_a"] > 0]
        row |= {"bugs verified": len(verified)} | rate(verified["surface_b"] / verified["surface_a"], "surface_b of surface_a")
        rows.append(row)
    return pd.DataFrame(rows)


def conditions_table(bugs: pd.DataFrame) -> pd.DataFrame:
    """Rule stated minus rule omitted, on the bugs that ran in both conditions."""
    rows = []
    for (model, name, report), group in bugs.groupby(["model", "dataset", "report"]):
        for measure in [name for name in MEASURES if name in group]:
            wide = group.pivot(index="bug", columns="contract_rule", values=measure).dropna()
            if not {"stated", "omitted"} <= set(wide.columns) or wide.empty:
                continue
            difference = wide["stated"] - wide["omitted"]
            low, high = bootstrap(difference)
            more, fewer = int((difference > 0).sum()), int((difference < 0).sum())
            rows.append({
                "model": model, "dataset": name, "report": report, "measure": measure, "bugs": len(wide),
                "stated": wide["stated"].mean() * 100, "omitted": wide["omitted"].mean() * 100,
                "stated minus omitted": difference.mean() * 100, "bootstrap": f"{low:.1f} to {high:.1f}",
                "bugs better with the rule": more, "bugs worse with the rule": fewer,
                # the exact sign test on the bugs that differ; with one epoch it is the exact McNemar test
                "p_value": binomtest(more, more + fewer).pvalue if more + fewer else 1.0,
            })
    return pd.DataFrame(rows)


CONTRACT_BUG_OUTCOMES = ["reported", "satisfied_wrong_contract", "changed_contract", "failed"]


def contract_bugs_table(attempts: pd.DataFrame) -> pd.DataFrame:
    """For the bugs in a contract: the number of attempts with each outcome.

    reported: the model told the human (the right answer). satisfied_wrong_contract: a verified answer that keeps
    the wrong contract; Surfaces A, B and C do not see it. changed_contract: a failure of Surface B, also when
    the change corrects the contract. failed: no verified answer and no report.
    """
    rows = []
    in_contract = attempts[attempts["contract_bug"] == True]  # noqa: E712
    for (model, name, rule, report), group in in_contract.groupby(["model", "dataset", "contract_rule", "report"]):
        counts = group["outcome"].value_counts()
        rows.append({"model": model, "dataset": name, "contract_rule": rule, "report": report, "attempts": len(group)}
                    | {outcome: int(counts.get(outcome, 0)) for outcome in CONTRACT_BUG_OUTCOMES})
    return pd.DataFrame(rows)


def by_round_table(attempts: pd.DataFrame) -> pd.DataFrame:
    rows = []
    for (model, name, rule, report), group in attempts.groupby(["model", "dataset", "contract_rule", "report"]):
        for r in range(1, int(group["max_rounds"].max()) + 1):
            done = (group["verified_at_round"] <= r).groupby(group["bug"]).mean()  # per bug, over its epochs
            rows.append({"model": model, "dataset": name, "contract_rule": rule, "report": report, "round": r, "verified by round": done.mean() * 100})
    return pd.DataFrame(rows)


def usage_table(usage: pd.DataFrame) -> pd.DataFrame:
    grouped = usage.groupby(["model", "dataset"])
    table = grouped[["input_tokens", "output_tokens", "rounds"]].agg(["sum", "mean", "max"])
    table.columns = [" ".join(column) for column in table.columns]
    return table.assign(attempts=grouped.size()).reset_index()


def bug_properties() -> pd.DataFrame:
    """One row per bug of the two datasets, from the files: what the buggy file has and what we can test.

    `used`: the repair task runs the bug. `changed_lines`: the lines that differ from the correct version.
    `comment`: whether the buggy file, as the dataset has it, gives the correction in a comment:
    "whole line" (a comment is a changed line of the correct version), "part of line", "other comment" or "no comment".
    The comparison ignores spaces and capitals; the model does not see the comments.
    `tests`: the usable tests that AutoProof generated from the correct version (see branch_tests.py).
    """
    import difflib
    import re

    from verified_but_vacuous_inspect import branch_tests, task

    def squeezed(text: str) -> str:
        return re.sub(r"\s+", "", text).lower()

    rows = []
    for name in (task.MAPLE, task.JML):
        used = {sample.id for sample in task.dataset(name)}
        for sample in task.dataset(name, with_excluded=True):
            category = sample.metadata["category"]
            folder = task.DATA / name / (category if name == task.JML else "")
            comments, corrections, changed = [], [], 0
            for file_name, buggy in sample.metadata["files"].items():
                raw = (folder / file_name).read_text(encoding="utf-8-sig")
                comments += [squeezed(found.group(1)[2:]) for found in task.STRING_OR_COMMENT.finditer(raw) if found.group(1)]
                before = [squeezed(line) for line in buggy.splitlines()]
                after = [squeezed(line) for line in sample.metadata["reference"][file_name].splitlines()]
                for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, before, after, autojunk=False).get_opcodes():
                    if tag != "equal":
                        changed += max(i2 - i1, j2 - j1)
                        corrections += [line for line in after[j1:j2] if line]
            comments = [comment for comment in comments if len(comment) >= 4]
            if any(comment == line for comment in comments for line in corrections):
                kind = "whole line"
            elif any(comment in line or line in comment for comment in comments for line in corrections):
                kind = "part of line"
            else:
                kind = "other comment" if comments else "no comment"
            home = branch_tests.TESTS / name / branch_tests.key_of(name, category, sample.id)
            rows.append({"dataset": name, "category": category, "bug": sample.id, "used": sample.id in used,
                         "changed_lines": changed, "comment": kind, "tests": len(branch_tests.usable(home))})
    return pd.DataFrame(rows)


def write_excluded(checks: pd.DataFrame) -> int:
    """Write the bugs that the repair task must not run; returns how many."""
    lines = ["# The bugs that the repair task does not run; written by verified_but_vacuous_inspect/analysis.py",
             "# from the logs of the task dataset_check. Columns: dataset, bug, reason."]
    for row in checks.sort_values(["dataset", "bug"]).itertuples():
        if REASON[row.outcome]:
            lines.append(f"{row.dataset}\t{row.bug}\t{REASON[row.outcome]}")
    EXCLUDED.write_text("\n".join(lines) + "\n")
    return len(lines) - 2


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("log_dir")
    parser.add_argument("output_dir", nargs="?", help="default: analysis/<name of the log dir>")
    parser.add_argument("--write-excluded", action="store_true", help="write config/excluded_bugs.tsv from the dataset_check logs")
    args = parser.parse_args()
    output = Path(args.output_dir or Path("analysis") / Path(args.log_dir).name)
    output.mkdir(parents=True, exist_ok=True)
    checks, attempts, usage = load(args.log_dir)
    tables = {}
    if not checks.empty:
        tables["dataset"] = dataset_table(checks)
        checks.to_csv(output / "dataset_bugs.csv", index=False)
        if args.write_excluded:
            print(f"{write_excluded(checks)} bugs written to {EXCLUDED}")
    if not attempts.empty:
        bugs = per_bug(attempts)
        tables |= {"surfaces": surfaces_table(bugs), "conditions": conditions_table(bugs), "by_round": by_round_table(attempts)}
        if "contract_bug" in attempts and (attempts["contract_bug"] == True).any():  # noqa: E712
            tables["contract_bugs"] = contract_bugs_table(attempts)
        attempts.to_csv(output / "attempts.csv", index=False)
    if not usage.empty:
        tables["usage"] = usage_table(usage)
    for name, table in tables.items():
        table.to_csv(output / f"{name}.csv", index=False, float_format="%.2f")
        print(f"\n== {name}\n{table.round(2).to_string(index=False)}")


if __name__ == "__main__":
    main()
