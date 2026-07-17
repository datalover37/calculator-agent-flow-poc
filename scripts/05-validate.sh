#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if [[ "$#" -ne 1 ]]; then
  echo "usage: $0 T01-sum|T02-subtract" >&2
  exit 2
fi

task="$1"
root="$(repo_root)"
wt_root="$(worktree_root "$root")"
wt="$wt_root/$task"

[[ -d "$wt" ]] || {
  echo "Missing worktree: $wt" >&2
  exit 1
}

(
  cd "$wt"
  python3 scripts/check_scope.py "tasks/$task.md" origin/main
  make test
  git status --short
)
