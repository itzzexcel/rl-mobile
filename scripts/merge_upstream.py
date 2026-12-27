"""Brings meowarex's new Manager and patches code into this fork.

    python scripts/merge_upstream.py           only report what is new and whether it merges cleanly
    python scripts/merge_upstream.py --merge   merge it into the current branch, without committing

Never commits, pushes or publishes. Undo an unfinished merge with: git merge --abort
"""
import re
import subprocess
import sys

UPSTREAM = "upstream/main"
GRADLE = "Manager/app/build.gradle.kts"


def git(*args, check=True):
    result = subprocess.run(["git", *args], capture_output=True, text=True, encoding="utf-8", errors="replace")
    if check and result.returncode != 0:
        sys.exit(f"git {' '.join(args)} failed:\n{result.stderr.strip()}")
    return result


def find(ref, path, pattern):
    match = re.search(pattern, git("show", f"{ref}:{path}").stdout)
    return match.group(1) if match else "unknown"


def main():
    if sys.argv[1:] not in ([], ["--merge"]):
        sys.exit(__doc__)
    sys.stdout.reconfigure(errors="replace")
    git("rev-parse", "--show-toplevel")
    git("fetch", "--quiet", "upstream", "main")

    commits = git("log", "--no-merges", "--format=  %h %ad %s", "--date=short", f"HEAD..{UPSTREAM}").stdout.rstrip()
    if git("rev-list", "--count", f"HEAD..{UPSTREAM}").stdout.strip() == "0":
        print("Nothing new upstream.")
        return
    print(f"New upstream commits:\n{commits}\n")
    for label, path, pattern in (
        ("Manager", GRADLE, r'versionName = "([^"]+)"'),
        ("TIDAL", "patches/data.json", r'"tidalVersionCode"\s*:\s*(\d+)'),
    ):
        ours, theirs = find("HEAD", path, pattern), find(UPSTREAM, path, pattern)
        print(f"{label} version: {ours}" + (f" -> {theirs}" if ours != theirs else " (same)"))

    # Uncommitted changes to tracked files count too, without touching them
    ours = git("stash", "create").stdout.strip() or "HEAD"
    trial = git("merge-tree", "--write-tree", "--name-only", "--no-messages", ours, UPSTREAM, check=False)
    if trial.returncode > 1:
        sys.exit(f"Trial merge failed:\n{trial.stderr.strip()}")
    conflicts = trial.stdout.split("\n")[1:]
    print("Merges cleanly." if trial.returncode == 0 else "Conflicts:\n" + "\n".join(f"  {c}" for c in conflicts if c))

    if sys.argv[1:] != ["--merge"]:
        return
    if git("status", "--porcelain", "--untracked-files=no").stdout.strip():
        sys.exit("\nNot merged: commit or stash your changes first.")
    merged = git("merge", "--no-commit", "--no-ff", UPSTREAM, check=False)
    print("\n" + (merged.stdout + merged.stderr).strip())
    print("\nNext: follow 'Bringing in upstream updates' in AGENTS.md.")
    sys.exit(merged.returncode)


if __name__ == "__main__":
    main()
