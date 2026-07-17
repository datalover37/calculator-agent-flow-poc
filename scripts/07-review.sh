#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if [[ "$#" -lt 1 || "$#" -gt 2 ]]; then
  echo "usage: $0 T01-sum|T02-subtract [--post]" >&2
  exit 2
fi

require_command opencode
require_command git

task="$1"
post="${2:-}"
root="$(repo_root)"
branch="$(task_branch "$task")"
review_root="$(dirname "$root")/calculator-agent-flow-poc-reviews"
review_dir="$review_root/$task"
output_dir="$root/.opencode/runtime/reviews"
output="$output_dir/$task.md"

mkdir -p "$review_root" "$output_dir"
git -C "$root" fetch origin main:refs/remotes/origin/main
git -C "$root" fetch origin "$branch:refs/remotes/origin/$branch"

if [[ -e "$review_dir" ]]; then
  git -C "$root" worktree remove --force "$review_dir" >/dev/null 2>&1 || rm -rf "$review_dir"
fi

git -C "$root" worktree add --detach "$review_dir" "origin/$branch"
cleanup() {
  git -C "$root" worktree remove --force "$review_dir" >/dev/null 2>&1 || true
}
trap cleanup EXIT

(
  cd "$review_dir"
  python3 scripts/check_scope.py "tasks/$task.md" origin/main
  make test
)

opencode run \
  --agent reviewer \
  --dir "$review_dir" \
  --file "$review_dir/tasks/$task.md" \
  --title "Review $task" \
  "Review the fixed diff origin/main...HEAD. Return the required Markdown verdict and findings. Do not edit files." \
  | tee "$output"

if [[ "$post" == "--post" ]]; then
  require_command gh
  pr_number="$(gh pr view "$branch" --json number --jq .number)"
  gh pr comment "$pr_number" --body-file "$output"
  echo "Posted review to PR #$pr_number"
else
  echo "Review saved to: $output"
  echo "Add --post to publish it as a PR comment."
fi
