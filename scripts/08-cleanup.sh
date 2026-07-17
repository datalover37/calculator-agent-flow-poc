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
path="$wt_root/$task"
branch="$(task_branch "$task")"

if [[ -d "$path" ]]; then
  git -C "$root" worktree remove "$path"
fi

git -C "$root" branch -d "$branch" 2>/dev/null || true
git -C "$root" worktree prune

echo "Cleaned local worktree for $task. Remote branch is kept for audit unless you delete it explicitly."
