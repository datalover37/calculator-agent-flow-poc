#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_command opencode
root="$(repo_root)"
wt_root="$(worktree_root "$root")"
log_dir="$root/.opencode/runtime/developers"
mkdir -p "$log_dir"

run_task() {
  local task="$1"
  local wt="$wt_root/$task"
  local log="$log_dir/$task.log"

  [[ -d "$wt" ]] || {
    echo "Missing worktree: $wt" >&2
    return 1
  }

  opencode run \
    --agent developer \
    --dir "$wt" \
    --file "$wt/tasks/$task.md" \
    --file "$wt/plans/calculator.md" \
    --title "Implement $task" \
    "Implement only the attached approved task. Run make test and do not commit." \
    >"$log" 2>&1
}

run_task T01-sum &
pid_sum=$!
run_task T02-subtract &
pid_subtract=$!

status=0
wait "$pid_sum" || status=1
wait "$pid_subtract" || status=1

cat <<MSG
Developer logs:
  $log_dir/T01-sum.log
  $log_dir/T02-subtract.log
MSG

if [[ "$status" -ne 0 ]]; then
  echo "At least one developer run failed. Inspect the logs." >&2
  exit "$status"
fi

echo "Both developer runs completed. Review their diffs before committing."
