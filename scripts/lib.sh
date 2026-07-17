#!/usr/bin/env bash
set -euo pipefail

repo_root() {
  git rev-parse --show-toplevel 2>/dev/null || {
    cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd
  }
}

require_command() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

worktree_root() {
  local root="$1"
  printf '%s\n' "${WORKTREE_ROOT:-$(dirname "$root")/calculator-agent-flow-poc-worktrees}"
}

task_branch() {
  printf 'agent/%s\n' "$1"
}
