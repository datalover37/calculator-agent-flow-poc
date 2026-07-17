#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

require_command opencode
root="$(repo_root)"
runtime="$root/.opencode/runtime"

rm -rf "$runtime"
mkdir -p "$runtime/tasks"

cat <<'MSG'
Running the GPT-5.5 leader.
It may write only under .opencode/runtime/.
MSG

opencode run \
  --agent leader \
  --dir "$root" \
  --file "$root/REQUEST.md" \
  --title "Plan calculator parallel tasks" \
  "Read the attached request and repository instructions. Create the required plan and exactly two task brief files now." \
  | tee "$runtime/leader-output.log"

required=(
  "$runtime/plan.md"
  "$runtime/tasks/T01-sum.md"
  "$runtime/tasks/T02-subtract.md"
)

for file in "${required[@]}"; do
  [[ -s "$file" ]] || {
    echo "Leader did not create required file: $file" >&2
    exit 1
  }
done

cat <<MSG

Generated, but not approved:
  $runtime/plan.md
  $runtime/tasks/T01-sum.md
  $runtime/tasks/T02-subtract.md

Review them, then run:
  ./scripts/02-approve.sh
MSG
