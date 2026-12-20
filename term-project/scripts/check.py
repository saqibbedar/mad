#!/usr/bin/env python3
"""Every check a change has to pass. GitHub Actions runs this same file.

    python3 scripts/check.py                  all checks
    python3 scripts/check.py format analyze   only these

Needs Python 3.11 or newer and Flutter, nothing else.
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

import release

APP = Path(__file__).resolve().parent.parent
REPO = APP.parent
MIN_COVERAGE = 60
GENERATED = (".g.dart", ".freezed.dart", "firebase_options.dart")


class Failed(Exception):
    """The message says what to do about it."""


def run(*command, quiet=False):
    """Runs a command in the app folder and returns whether it succeeded."""
    program = shutil.which(command[0])  # Finds flutter.bat on Windows too.
    if program is None:
        raise Failed(f"{command[0]} is not installed or not on the PATH.")
    result = subprocess.run(
        [program, *command[1:]], cwd=APP,
        stdout=subprocess.DEVNULL if quiet else None)
    return result.returncode == 0


def tracked_files():
    """Files in git, and new ones that git does not ignore."""
    output = subprocess.run(
        ["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard"],
        cwd=APP, capture_output=True, check=True).stdout.decode()
    return [p for p in (APP / name for name in output.split("\0") if name)
            if p.is_file()]


def check_format():
    if not run("dart", "format", "--output=none", "--set-exit-if-changed",
               "lib", "test"):
        raise Failed("Run: just fix")


def check_analyze():
    if not run("flutter", "analyze"):
        raise Failed("Fix the issues listed above. Some can be fixed with: "
                     "just fix")


def check_secrets():
    """Keys in a public repository have to be replaced, not just deleted."""
    names = re.compile(
        r"(\.jks|\.keystore|\.p12|\.env|key\.properties|google-services\.json"
        r"|service-?account.*\.json)$", re.IGNORECASE)
    contents = re.compile(
        rb"AIza[0-9A-Za-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY-----"
        rb"|gh[pousr]_[0-9A-Za-z]{36}")
    # Firebase's own settings are public. The security rules protect the data.
    allowed = APP / "lib" / "firebase_options.dart"
    found = [p for p in tracked_files()
             if p != allowed
             and (names.search(p.name) or contents.search(p.read_bytes()))]
    if found:
        raise Failed("These files hold a secret. Remove them, and replace the "
                     "key if it was ever pushed:\n  "
                     + "\n  ".join(str(p.relative_to(APP)) for p in found))


def check_version():
    problems = release.version_problems()
    if problems:
        raise Failed("\n".join(problems) + "\nRun: just bump <version>")


def check_generated():
    """Drift, Freezed and JSON code must match the classes it is made from."""
    def state():
        return {p: hashlib.sha256(p.read_bytes()).hexdigest()
                for p in (APP / "lib").rglob("*.dart")
                if p.name.endswith(GENERATED[:2])}

    before = state()
    if not run("dart", "run", "build_runner", "build", quiet=True):
        raise Failed("The code generator failed. Run: just gen")
    if state() != before:
        raise Failed("Generated code was out of date. It is updated now: "
                     "commit the changed .g.dart and .freezed.dart files.")


def check_test():
    if not run("flutter", "test", "--coverage", "--reporter=failures-only"):
        raise Failed("Run one file with: flutter test test/<file>")
    percent = coverage()
    print(f"Line coverage: {percent:.1f}% (at least {MIN_COVERAGE}%)")
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as file:
            file.write(f"Line coverage: **{percent:.1f}%** "
                       f"(at least {MIN_COVERAGE}%)\n")
    if percent < MIN_COVERAGE:
        raise Failed("Add tests for the new code.")


def coverage():
    """Percentage of tested lines, without generated code."""
    hit = total = 0
    counted = False
    report = (APP / "coverage" / "lcov.info").read_text(encoding="utf-8")
    for line in report.splitlines():
        if line.startswith("SF:"):
            counted = not line.endswith(GENERATED)
        elif line.startswith("DA:") and counted:
            total += 1
            hit += int(line.split(",")[1]) > 0
    return 100 * hit / total if total else 0


def check_build():
    if not run("flutter", "build", "apk", "--debug"):
        raise Failed("The Android app does not build.")


CHECKS = {
    "format": check_format,
    "analyze": check_analyze,
    "secrets": check_secrets,
    "version": check_version,
    "generated": check_generated,
    "test": check_test,
    "build": check_build,
}


def main(names):
    unknown = [n for n in names if n not in CHECKS]
    if unknown:
        sys.exit(f"Unknown check: {', '.join(unknown)}. "
                 f"Choose from: {', '.join(CHECKS)}")
    results = []
    for name in names or CHECKS:
        print(f"\n=== {name} ===", flush=True)
        start = time.monotonic()
        error = None
        try:
            CHECKS[name]()
        except Failed as e:
            error = str(e)
            print(f"FAILED: {error}")
        results.append((name, time.monotonic() - start, error))

    print("\n=== Summary ===")
    for name, seconds, error in results:
        print(f"{'FAILED' if error else 'passed':8}{name:12}{seconds:5.0f}s")
    if any(error for _, _, error in results):
        sys.exit("\nNot ready for a pull request yet. See the messages above.")
    print("\nAll checks passed.")


if __name__ == "__main__":
    sys.stdout.reconfigure(line_buffering=True)
    main(sys.argv[1:])
