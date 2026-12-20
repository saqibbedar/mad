#!/usr/bin/env python3
"""Versions and releases. The release itself is described in
.github/release.toml.

    python3 scripts/release.py bump 1.1.0   set the version everywhere
    python3 scripts/release.py plan         what a release would publish
    python3 scripts/release.py build        build and check the signed files

Needs Python 3.11 or newer.
"""
import os
import re
import shutil
import subprocess
import sys
import tomllib
from pathlib import Path

APP = Path(__file__).resolve().parent.parent
REPO = APP.parent
PUBSPEC = APP / "pubspec.yaml"
VERSION_DART = APP / "lib" / "app" / "version.dart"
RELEASE = REPO / ".github" / "release.toml"
OUTPUT = APP / "build" / "release"


def parts(version):
    """(1, 2, 3) for "1.2.3", or None."""
    match = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", version)
    return tuple(map(int, match.groups())) if match else None


def pubspec_version(text=None):
    """("1.2.3", 4) for "version: 1.2.3+4"."""
    text = PUBSPEC.read_text(encoding="utf-8") if text is None else text
    match = re.search(r"^version: *([^+\s]+)\+(\d+)", text, re.MULTILINE)
    if not match:
        sys.exit("pubspec.yaml needs a version like 1.2.3+4")
    return match[1], int(match[2])


def load():
    return tomllib.loads(RELEASE.read_text(encoding="utf-8"))


def version_problems():
    """Reasons why the files do not describe one valid release."""
    wanted = load().get("version", "")
    if not parts(wanted):
        return [f'release.toml: "{wanted}" is not a version like 1.2.3']
    problems = []
    if pubspec_version()[0] != wanted:
        problems.append(f"release.toml has version {wanted}, "
                        f"pubspec.yaml has {pubspec_version()[0]}")
    if f"'{wanted}'" not in VERSION_DART.read_text(encoding="utf-8"):
        problems.append(f"lib/app/version.dart is not {wanted}")
    for field in ("heading", "description"):
        if not load().get(field, "").strip():
            problems.append(f"release.toml needs a {field}")
    return problems


def git(*args):
    return subprocess.run(["git", *args], cwd=REPO, capture_output=True,
                          text=True, encoding="utf-8")


def last_release():
    """The highest version tag, such as v1.2.3, or None."""
    tags = [t for t in git("tag", "--list", "v*").stdout.split()
            if parts(t[1:])]
    return max(tags, key=lambda t: parts(t[1:]), default=None)


def bump(version):
    if not parts(version):
        sys.exit("Use a version like 1.2.3")
    current, build = pubspec_version()
    if parts(version) <= parts(current):
        sys.exit(f"The version is {current} now. Choose a higher one.")

    def replace(path, pattern, new):
        text = path.read_text(encoding="utf-8")
        text, count = re.subn(pattern, new, text, count=1, flags=re.MULTILINE)
        if count != 1:
            sys.exit(f"No version found in {path}")
        path.write_text(text, encoding="utf-8", newline="\n")

    # Android installs an update only when the build number is higher.
    replace(PUBSPEC, r"^version: .*$", f"version: {version}+{build + 1}")
    replace(VERSION_DART, r"'[^']*'", f"'{version}'")
    replace(RELEASE, r'^version = .*$', f'version = "{version}"')
    print(f"{current}+{build} is now {version}+{build + 1}.\n"
          "Next: write the heading, description and changes in "
          ".github/release.toml.")


def notes(data, tag):
    """The text of the release page, with direct download links."""
    repository = os.environ.get("GITHUB_REPOSITORY", "saqibbedar/mad")
    link = f"https://github.com/{repository}/releases/download/{tag}"
    apk = apk_name(tag)
    lines = [data["description"].strip(), "", "## Download", "",
             f"**[{apk}]({link}/{apk})** for Android phones. Open the file on "
             "the phone and allow the installation when it asks.", "",
             f"To check the download, compare it with [{apk}.sha256]"
             f"({link}/{apk}.sha256)."]
    if data.get("changes"):
        lines += ["", "## What is included", ""]
        lines += [f"- {change}" for change in data["changes"]]
    return "\n".join(lines) + "\n"


def apk_name(tag):
    return f"crop-advisor-{tag}.apk"


def plan():
    """Writes the release text, and says whether there is something to do."""
    problems = version_problems()
    if problems:
        sys.exit("\n".join(problems))
    data = load()
    tag = f"v{data['version']}"
    last = last_release()
    is_new = git("rev-parse", "--verify", f"refs/tags/{tag}").returncode != 0
    if is_new and last:
        if parts(data["version"]) < parts(last[1:]):
            sys.exit(f"{last} is already released. Choose a higher version.")
        old = git("show", f"{last}:{PUBSPEC.relative_to(REPO).as_posix()}")
        if old.returncode == 0 and (
                pubspec_version()[1] <= pubspec_version(old.stdout)[1]):
            sys.exit("The number after + in pubspec.yaml must be higher than "
                     f"in {last}, or phones refuse the update.")

    OUTPUT.mkdir(parents=True, exist_ok=True)
    (OUTPUT / "notes.md").write_text(notes(data, tag), encoding="utf-8")
    result = {
        "new": str(is_new).lower(),
        "tag": tag,
        "title": f"{data['heading'].strip()} ({tag})".replace("\n", " "),
        "prerelease": str(bool(data.get("prerelease"))).lower(),
        "apk": apk_name(tag),
    }
    if "GITHUB_OUTPUT" in os.environ:
        with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as file:
            file.writelines(f"{k}={v}\n" for k, v in result.items())
    for key, value in result.items():
        print(f"{key:12}{value}")
    print("\n" + (OUTPUT / "notes.md").read_text(encoding="utf-8"))


def build():
    """Builds the APK and bundle, and refuses them without the release key."""
    import hashlib

    if not (APP / "android" / "key.properties").exists():
        sys.exit("android/key.properties is missing, so the app would be "
                 "signed with a debug key. It needs storeFile, storePassword, "
                 "keyAlias and keyPassword.")
    flutter = shutil.which("flutter") or sys.exit("flutter is not installed")
    for kind in ("apk", "appbundle"):
        subprocess.run([flutter, "build", kind, "--release"], cwd=APP,
                       check=True)
    tag = f"v{load()['version']}"
    OUTPUT.mkdir(parents=True, exist_ok=True)
    apk = OUTPUT / apk_name(tag)
    outputs = APP / "build" / "app" / "outputs"
    shutil.copy(outputs / "flutter-apk" / "app-release.apk", apk)
    shutil.copy(outputs / "bundle" / "release" / "app-release.aab",
                apk.with_suffix(".aab"))
    check_signature(apk)
    digest = hashlib.sha256(apk.read_bytes()).hexdigest()
    (OUTPUT / f"{apk.name}.sha256").write_text(f"{digest}  {apk.name}\n")
    print(f"Ready in {OUTPUT}")


def check_signature(apk):
    sdk = os.environ.get("ANDROID_HOME") or os.environ.get("ANDROID_SDK_ROOT")
    root = Path(sdk) if sdk else Path.home() / "Android" / "Sdk"
    tools = sorted((root / "build-tools").glob("*/apksigner*"),
                   key=lambda p: [int(n) for n in
                                  re.findall(r"\d+", p.parent.name)])
    if not tools:
        sys.exit("apksigner was not found in the Android SDK.")
    result = subprocess.run([tools[-1], "verify", "--print-certs", apk],
                            capture_output=True, text=True)
    if result.returncode != 0 or "CN=Android Debug" in result.stdout:
        sys.exit("The APK is not signed with the release key.\n"
                 + result.stdout + result.stderr)
    print(result.stdout)  # Holds the SHA values that Firebase needs.


if __name__ == "__main__":
    match sys.argv[1:]:
        case ["bump", version]:
            bump(version)
        case ["plan"]:
            plan()
        case ["build"]:
            build()
        case _:
            sys.exit(__doc__)
