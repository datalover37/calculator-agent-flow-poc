# Repository rules

This repository is a minimal proof of concept for a multi-agent coding workflow.

## Product rules

- Use Python 3.12 or newer.
- Do not add third-party runtime dependencies.
- Keep `sum` and `subtract` in separate modules so two worktrees can implement them independently.
- Tests use the Python standard library `unittest`.
- Run `make test` before declaring a task complete.

## Workflow rules

- The leader may only create files under `.opencode/runtime/`.
- A developer may only edit files listed in its approved task brief.
- A developer must not commit, push, merge, or change agent configuration.
- The reviewer is read-only and reviews a fixed branch/commit against `origin/main`.
- Human approval is required before generated task briefs are copied into `tasks/` and `plans/`.
