#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_command git
root="$(repo_root)"
wt_root="$(worktree_root "$root")"

[[ -f "$root/tasks/T01-sum.md" && -f "$root/tasks/T02-subtract.md" ]] || {
  echo "Approved task briefs do not exist. Run planning and approval first." >&2
  exit 1
}

git -C "$root" diff --quiet
git -C "$root" diff --cached --quiet

git -C "$root" ls-files --error-unmatch \
  tasks/T01-sum.md tasks/T02-subtract.md plans/calculator.md >/dev/null

git -C "$root" fetch origin main
mkdir -p "$wt_root"

for task in T01-sum T02-subtract; do
  branch="$(task_branch "$task")"
  path="$wt_root/$task"

  [[ ! -e "$path" ]] || {
    echo "Worktree already exists: $path" >&2
    exit 1
  }

  if git -C "$root" show-ref --verify --quiet "refs/heads/$branch"; then
    git -C "$root" worktree add "$path" "$branch"
  else
    git -C "$root" worktree add -b "$branch" "$path" origin/main
  fi

done

cat <<MSG
Created:
  $wt_root/T01-sum     -> agent/T01-sum
  $wt_root/T02-subtract -> agent/T02-subtract
MSG
