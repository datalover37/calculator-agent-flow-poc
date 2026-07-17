# What to customize

This PoC is intentionally minimal. Change these areas before applying it to a real repository.

## Models and providers

Current defaults:

```text
leader    opencode/gpt-5.5
developer opencode/deepseek-v4-pro
reviewer  opencode/big-pickle
```

Edit the `model` field in `.opencode/agents/*.md`.

For proprietary code, verify provider retention and training policies. Replace a free reviewer model when its data policy does not meet your requirements.

## Task output contract

The leader currently creates exactly two Markdown task briefs. A larger workflow should use a machine-validated JSON/YAML schema and task IDs supplied by an issue tracker or orchestrator.

## Scope enforcement

`check_scope.py` parses exact file paths under `## Allowed files`. Real projects may need:

- directory glob support;
- generated-file exceptions;
- migration ownership rules;
- protected infrastructure and security paths;
- validation using the checker from the protected base branch rather than the PR branch.

## Validation

Replace `make test` with repository-specific gates such as:

- formatter and lint;
- type checking;
- unit and integration tests;
- dependency and license checks;
- secret and SAST scans;
- build and container checks.

## GitHub governance

Configure:

- protected `main`;
- required PRs and status checks;
- CODEOWNERS;
- stale-review dismissal;
- merge queue;
- restricted GitHub Actions permissions.

The included CI is educational and intentionally small.

## Parallel task design

Parallelism works here because tasks do not share files. In real planning, the leader should identify:

- file ownership overlap;
- task dependencies;
- shared API or schema changes;
- expected merge order;
- rebase/replan conditions.

Do not run tasks in parallel merely because two worktrees can be created.
