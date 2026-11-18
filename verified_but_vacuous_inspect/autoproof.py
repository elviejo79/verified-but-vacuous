"""Run AutoProof on Eiffel classes inside the eiffel.sif image and read the result from its output.

AutoProof exits with 0 even when verification fails or Boogie cannot start,
so the result is taken from the output: one block per feature, separated by lines of '='.
The parsing is that of tools/run_autoproof.py in the AlgoVeri Eiffel translation.
"""

from __future__ import annotations

import os
import re
import shutil
import tempfile
from pathlib import Path

from inspect_ai.util import subprocess

ROOT = Path(__file__).resolve().parent.parent
IMAGE = Path(os.environ.get("EIFFEL_SIF", ROOT / "apptainer_imgs" / "eiffel.sif"))
ECF = ROOT / "config" / "project.ecf"

CLASS_NAME = re.compile(r"^\s*(?:(?:deferred|frozen|expanded)\s+)*class\s+([A-Z][A-Z0-9_]*)", re.MULTILINE)
SEPARATOR = re.compile(r"^={10,}\s*$")
STATUS = [
    (re.compile(r"^Successfully verified"), "verified"),
    (re.compile(r"^Verification failed"), "failed"),
    (re.compile(r"^AutoProof error"), "error"),
]
COMPILE_ERROR = re.compile(r"^Error code: (.+?)\s*$")
NOT_ERRORS = {"Obsolete Call"}  # the base library prints these under "Error code:", but they are warnings
FEEDBACK_LIMIT = 6000  # characters of verifier output given back to the model


def class_name(text: str) -> str | None:
    """Name of the class declared in `text`, or None."""
    found = CLASS_NAME.search(text)
    return found.group(1) if found else None


def parse(output: str) -> tuple[list[str], list[dict]]:
    """(compile errors, result blocks) of an AutoProof run; each block has `name`, `status` and `text`."""
    chunks, current = [], []
    for line in output.splitlines():
        if SEPARATOR.match(line):
            chunks.append(current)
            current = []
        else:
            current.append(line)
    chunks.append(current)

    compile_errors = []
    for line in chunks[0]:
        found = COMPILE_ERROR.match(line)
        if found and found.group(1) not in NOT_ERRORS:
            compile_errors.append(found.group(1))
        elif line.startswith("Syntax error"):
            compile_errors.append(line.strip())

    features = []
    for block in chunks[1:]:
        lines = [line for line in block if line.strip()]
        if not lines:
            continue
        status = "unknown"
        if len(lines) > 1:
            for pattern, value in STATUS:
                if pattern.match(lines[1].strip()):
                    status = value
        features.append({"name": lines[0].strip(), "status": status, "text": "\n".join(lines)})
    return compile_errors, features


def verdict(output: str, timed_out: bool = False) -> dict:
    """`verified`, `state` and the `feedback` for the model, from the output of one AutoProof run.

    state: "ran" (AutoProof gave results), "compile_error", "no_results" or "timeout".
    verified: the run gave results and every one of them is "Successfully verified".
    """
    compile_errors, features = parse(output)
    if timed_out:
        state, feedback = "timeout", "AutoProof did not finish within the time limit."
    elif compile_errors:
        state = "compile_error"
        feedback = "The classes do not compile.\n" + output.split("=" * 10)[0][-FEEDBACK_LIMIT:]
    elif not features:
        state, feedback = "no_results", "AutoProof compiled the classes but gave no results.\n" + output[-FEEDBACK_LIMIT:]
    else:
        state = "ran"
        feedback = "\n\n".join(f["text"] for f in features if f["status"] != "verified")[:FEEDBACK_LIMIT]
    verified = state == "ran" and all(f["status"] == "verified" for f in features)
    statuses = {f["name"]: f["status"] for f in features}
    return {"verified": verified, "state": state, "feedback": feedback, "features": statuses}


async def verify(files: dict[str, str], timeout: int = 300) -> dict:
    """Verify every class of `files` (file name -> text) in a new directory; see `verdict` for the result.

    `timeout` is the limit for the whole run (compilation and all proofs), in seconds.
    AutoProof's own "-timeout" option cannot be used: Boogie 2.11.1 rejects what it generates.
    """
    work = Path(tempfile.mkdtemp(prefix="verified_but_vacuous_"))  # under /tmp, which apptainer binds by default
    try:
        shutil.copy(ECF, work / "project.ecf")
        for name, text in files.items():
            # with a byte order mark: without it the compiler reads the Unicode operators as ISO-8859-1
            (work / name).write_text(text, encoding="utf-8-sig")
        classes = [class_name(text) or Path(name).stem.upper() for name, text in files.items()]
        # --pid: when the run is stopped at the time limit, its Boogie and Z3 processes end with it
        command = ["apptainer", "exec", "--pid", "--pwd", str(work), str(IMAGE),
                   "autoproof", "-batch", "-config", "project.ecf", "-autoproof", *classes]
        try:
            done = await subprocess(command, input="", cwd=work, timeout=timeout)
        except TimeoutError:
            return verdict("", timed_out=True)
        return verdict(done.stdout + done.stderr)
    finally:
        shutil.rmtree(work, ignore_errors=True)
