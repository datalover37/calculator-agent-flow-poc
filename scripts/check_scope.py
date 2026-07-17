#!/usr/bin/env python3
"""Validate that a worktree changed only files listed in its task brief."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path


def run(*args: str) -> list[str]:
    result = subprocess.run(
        args,
        check=True,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    return [line for line in result.stdout.splitlines() if line]


def allowed_files(task_file: Path) -> set[str]:
    lines = task_file.read_text(encoding="utf-8").splitlines()
    try:
        start = lines.index("## Allowed files") + 1
    except ValueError as exc:
        raise SystemExit(f"{task_file} has no '## Allowed files' section") from exc

    allowed: set[str] = set()
    for line in lines[start:]:
        if line.startswith("## "):
            break
        if line.startswith("- "):
            value = line[2:].strip().strip("`")
            if value:
                allowed.add(value)

    if not allowed:
        raise SystemExit(f"{task_file} contains no allowed files")
    return allowed


def main() -> int:
    if len(sys.argv) != 3:
        print("usage: check_scope.py TASK_FILE BASE_REF", file=sys.stderr)
        return 2

    task_file = Path(sys.argv[1])
    base_ref = sys.argv[2]
    allowed = allowed_files(task_file)

    # Committed branch changes since the merge base.
    changed = set(run("git", "diff", "--name-only", f"{base_ref}...HEAD"))
    # Staged and unstaged tracked changes not yet committed.
    changed.update(run("git", "diff", "--name-only", "HEAD"))
    # New untracked files.
    changed.update(run("git", "ls-files", "--others", "--exclude-standard"))

    outside = sorted(changed - allowed)
    if outside:
        print("Scope violation. Files outside the approved task:", file=sys.stderr)
        for path in outside:
            print(f"  - {path}", file=sys.stderr)
        print("Allowed files:", file=sys.stderr)
        for path in sorted(allowed):
            print(f"  - {path}", file=sys.stderr)
        return 1

    if not changed:
        print("No implementation changes found.", file=sys.stderr)
        return 1

    print("Scope check passed:")
    for path in sorted(changed):
        print(f"  - {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
