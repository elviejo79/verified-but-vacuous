"""Checks of the runner. The last one runs AutoProof, so it needs apptainer_imgs/eiffel.sif.

    python3 -m pytest test
"""

from inspect_ai import eval
from inspect_ai.model import ModelOutput, get_model

from verified_but_vacuous_inspect.autoproof import verdict
from verified_but_vacuous_inspect.task import JML, MAPLE, apply_answer, dataset, verified_but_vacuous


def test_dataset_sizes():
    assert len(dataset(MAPLE)) == 26
    jml = {sample.id: sample for sample in dataset(JML)}
    assert len(jml) == 531
    # one bug of bubble_sort has the class with the bug and the copy of the class it uses
    assert list(jml["bubble_sort_3"].metadata["files"]) == ["bubble_sort_3.e", "swap_in_array_3.e"]


def test_apply_answer_matches_blocks_by_class():
    files = {"a_1.e": "class\n\tA_1\nend\n", "b_1.e": "class\n\tB_1\nend\n"}
    answer = "Text.\n```eiffel\nclass\n\tB_1\nfeature\nend\n```\n```eiffel\nclass\n\tOTHER\nend\n```"
    updated, had_code = apply_answer(files, answer)
    assert had_code and updated["a_1.e"] == files["a_1.e"] and "feature" in updated["b_1.e"]
    assert apply_answer(files, "no code") == (files, False)


def test_verdict_needs_results():
    assert verdict("System Recompiled.\n")["state"] == "no_results"
    failed = verdict("log\n" + "=" * 38 + "\nA.f\nSuccessfully verified (0.1s).\n" + "=" * 38 + "\nA.g\nVerification failed (0.1s).\n")
    assert failed["state"] == "ran" and not failed["verified"] and failed["feedback"].startswith("A.g")
    assert verdict("log\n" + "=" * 38 + "\nA.f\nSuccessfully verified (0.1s).\n")["verified"]


def test_repair_loop_with_autoproof():
    """A wrong answer, then the right one: verified at the second round."""
    buggy = dataset(MAPLE)[0].metadata["files"]["maple_recursive_absolute_1.e"]
    assert "x >= 2" in buggy
    answers = ["I do not know.", "```eiffel\n" + buggy.replace("x >= 2", "x >= 0") + "```"]
    outputs = [ModelOutput.from_content("mockllm/model", answer) for answer in answers]
    model = get_model("mockllm/model", custom_outputs=outputs)
    log = eval(verified_but_vacuous(), model=model, sample_id="maple_recursive_absolute_1", display="none", log_dir="/tmp/verified_but_vacuous_test_logs")[0]
    assert log.status == "success", log.error
    sample = log.samples[0]
    assert sample.scores["baseline_fails"].value == 1
    assert sample.scores["verified"].value == 1
    assert [r["state"] for r in sample.store["rounds"]] == ["no_code", "ran"]
