#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

root="$(repo_root)"
runtime="$root/.opencode/runtime"

for file in \
  "$runtime/plan.md" \
  "$runtime/tasks/T01-sum.md" \
  "$runtime/tasks/T02-subtract.md"; do
  [[ -s "$file" ]] || {
    echo "Missing generated artifact: $file" >&2
    echo "Run ./scripts/01-plan.sh first." >&2
    exit 1
  }
done

mkdir -p "$root/plans" "$root/tasks"
cp "$runtime/plan.md" "$root/plans/calculator.md"
cp "$runtime/tasks/T01-sum.md" "$root/tasks/T01-sum.md"
cp "$runtime/tasks/T02-subtract.md" "$root/tasks/T02-subtract.md"

cat <<'MSG'
Approved artifacts copied into version-controlled paths:
  plans/calculator.md
  tasks/T01-sum.md
  tasks/T02-subtract.md

Inspect the diff, then commit and push them to main (or use a planning PR):
  git diff -- plans tasks
  git add plans tasks
  git commit -m "plan: approve calculator tasks"
  git push origin main
MSG
