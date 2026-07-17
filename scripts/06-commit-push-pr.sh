#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if [[ "$#" -ne 1 ]]; then
  echo "usage: $0 T01-sum|T02-subtract" >&2
  exit 2
fi

require_command git
require_command gh

task="$1"
root="$(repo_root)"
wt_root="$(worktree_root "$root")"
wt="$wt_root/$task"
branch="$(task_branch "$task")"

"$root/scripts/05-validate.sh" "$task"

case "$task" in
  T01-sum)
    title="feat: add sum function"
    ;;
  T02-subtract)
    title="feat: add subtract function"
    ;;
  *)
    echo "Unsupported task: $task" >&2
    exit 2
    ;;
esac

(
  cd "$wt"
  git add src/calculator tests
  git commit -m "$title"
  git push -u origin "$branch"
)

if gh pr view "$branch" >/dev/null 2>&1; then
  echo "Pull request already exists for $branch"
else
  gh pr create \
    --base main \
    --head "$branch" \
    --title "$title" \
    --body "Implements approved task \`$task\`.\n\nValidation: \`make test\`."
fi
