"""Checks of the harness for the tests that AutoProof generates. The last one builds a harness, so it needs apptainer_imgs/eiffel.sif.

    python3 -m pytest test/test_branch_tests.py
"""

import asyncio

from verified_but_vacuous_inspect import branch_tests
from verified_but_vacuous_inspect.task import JML, dataset

TESTS = """class FAILED_TESTS

inherit
	EQA_TEST_SET

feature -- Tests from failed proofs

	test_ACCOUNT_1
		do
				test_ACCOUNT_1_make_1
		end

	test_ACCOUNT_1_make_1
		local
			current_object: ACCOUNT_1
			amount: INTEGER_32
			letter: CHARACTER_8
		do
			create current_object.make (Void)
			amount := 1
			letter := 97
			current_object.make (amount)
		end

	test_ACCOUNT_1_broken_1
		local
			current_object: ACCOUNT_1
			area:
		do
			create current_object.make (0)
		end

end
"""
ACCOUNT = "class ACCOUNT_1\n\ncreate\n\tmake\n\nfeature {NONE}\n\n\tmake (a: SIMPLE_ARRAY [INTEGER])\n\t\tdo\n\t\tend\n\nend\n"


def test_harness_text():
    built = branch_tests.harness(TESTS, {"account_1.e": ACCOUNT})
    tests = built["tests.e"]
    assert tests.startswith("class TESTS\n")
    assert "create current_object.make (create {SIMPLE_ARRAY [INTEGER]}.make_empty)" in tests  # no Void for an array
    assert "\t\t\tcreate current_object.make (amount)" in tests  # a creation procedure is not called as a command
    assert "letter := (97).to_character_8" in tests
    assert 'print ("letter = " + shown (letter, 0) + "%N")\n\t\tend' in tests  # the locals are printed at the end
    assert "broken" not in tests and "\ttest_ACCOUNT_1\n" not in tests  # no test without a type, no routine of all tests
    assert built["runner.e"].count('run ("') == 1 and "feature {NONE}" not in built["account_1.e"]


def test_renamed():
    text = "test_GCD_1_gcd_10 GCD_1 GCD_10"
    assert branch_tests.renamed(text, ["GCD_1"], ["GCD_7"]) == "test_GCD_7_gcd_10 GCD_7 GCD_10"


def test_compare_finds_a_planted_bug():
    sample = next(sample for sample in dataset(JML) if sample.id == "absolute_1")
    bug = asyncio.run(branch_tests.compare(JML, "absolute", sample.metadata["files"]))
    assert bug["outcome"] == "different" and "test_ABSOLUTE_1_absolute_short_1" in bug["differences"]
