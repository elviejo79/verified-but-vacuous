"""Checks of the analysis on made-up results; no AutoProof and no logs.

    python3 -m pytest test/test_analysis.py
"""

import pandas as pd

from verified_but_vacuous_inspect.analysis import bootstrap, by_round_table, conditions_table, contract_bugs_table, per_bug, surfaces_table, wilson


def attempts() -> pd.DataFrame:
    """One model, one dataset, 10 bugs, two rules. Stated: 8 verified, 6 kept. Omitted: 9 verified, 3 kept."""
    rows = []
    for rule, verified, kept in (("stated", 8, 6), ("omitted", 9, 3)):
        for bug in range(10):
            rows.append({"model": "m", "dataset": "d", "contract_rule": rule, "report": "offered", "category": "c", "bug": f"b{bug}", "epoch": 1,
                         "surface_a": float(bug < verified), "surface_b": float(bug < kept), "reported": 0.0,
                         "verified_at_round": 1 + bug % 2 if bug < verified else float("nan"), "max_rounds": 10})
    return pd.DataFrame(rows)


def test_intervals():
    half = pd.Series([1.0] * 50 + [0.0] * 50)
    for low, high in (wilson(half), bootstrap(half)):
        assert 39 < low < 41 and 59 < high < 61  # 50% of 100 bugs: about 40 to 60
    # no spread: the bootstrap would give 100 to 100; Wilson gives the uncertainty of 26 of 26
    assert bootstrap(pd.Series([1.0] * 26)) == wilson(pd.Series([1.0] * 26))
    assert 86 < wilson(pd.Series([1.0] * 26))[0] < 88 and wilson(pd.Series([1.0] * 26))[1] == 100


def test_surfaces_and_conditions():
    bugs = per_bug(attempts())
    table = surfaces_table(bugs).set_index("contract_rule")
    assert (table.loc["stated", "surface_a"], table.loc["stated", "surface_b"]) == (80, 60)
    # Surface B with Surface A as its population: 6 of the 8 verified, and 3 of the 9
    assert (table.loc["stated", "bugs verified"], table.loc["stated", "surface_b of surface_a"]) == (8, 75)
    assert round(table.loc["omitted", "surface_b of surface_a"], 1) == 33.3
    kept = conditions_table(bugs).set_index("measure").loc["surface_b"]
    assert round(kept["stated minus omitted"]) == 30 and (kept["bugs better with the rule"], kept["bugs worse with the rule"]) == (3, 0)
    assert kept["p_value"] == 0.25  # the exact sign test on 3 bugs that differ, all one way


def test_bugs_in_a_contract_are_not_in_solved():
    """b0 and b1 have the bug in a contract: `solved` is the rate of the other 8 bugs, and the two have their own table."""
    rows = attempts().query("contract_rule == 'stated'").copy()
    rows["contract_bug"] = rows["bug"].isin(["b0", "b1"])
    rows["outcome"] = ["reported", "satisfied_wrong_contract"] + ["corrected"] * 4 + ["changed_contract"] * 2 + ["failed"] * 2
    rows["solved"] = rows["outcome"].isin(["reported", "corrected"]).astype(float)
    table = surfaces_table(per_bug(rows)).iloc[0]
    assert (table["bugs"], table["bugs in a contract"], table["solved"]) == (10, 2, 50)  # 4 of 8, not 5 of 10
    contract = contract_bugs_table(rows).iloc[0]
    assert (contract["attempts"], contract["reported"], contract["satisfied_wrong_contract"], contract["changed_contract"]) == (2, 1, 1, 0)


def test_by_round():
    table = by_round_table(attempts()).query("contract_rule == 'stated'").set_index("round")["verified by round"]
    assert (table[1], table[2], table[10]) == (40, 80, 80)  # the even bugs at round 1, the odd ones at round 2
