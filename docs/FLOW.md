# Why this flow is structured this way

## Runtime proposal versus approved contract

The leader writes under `.opencode/runtime/`, which is ignored by Git. This output can be wrong and can be regenerated. The human approval step copies only accepted artifacts into `tasks/` and `plans/`, where they become version-controlled inputs.

## Worktree versus branch

A branch isolates committed history. A worktree also isolates the index and uncommitted files. Two developer agents therefore do not see or overwrite each other's in-progress changes.

## Agent output versus deterministic gates

An agent saying “tests pass” is not evidence. The scripts and GitHub Actions rerun the checks. Scope is derived from the approved task brief, not from the developer's summary.

## Developer versus reviewer

The developer edits code in its task worktree. The reviewer receives no edit permission and runs in a new detached checkout of the pushed branch. This provides basic separation of duties without adding a large orchestration platform.

## Why no shared calculator file

A shared `calculator.py` would make the example conflict by construction. Separate `sum.py` and `subtract.py` modules make the parallelism meaningful. A later integration task could add package-level exports after both feature PRs merge.
