# Validation performed on the packaged PoC

The packaged source was checked without model credentials using a local bare Git remote.

Validated:

- all shell scripts pass `bash -n`;
- Python files compile;
- `opencode.json` and `pyproject.toml` parse;
- the bootstrap repository passes its smoke test;
- bootstrap contains no `tasks/`, `plans/`, or `.opencode/runtime/` artifacts;
- simulated leader artifacts can be approved and committed;
- two branches and worktrees are created from `origin/main`;
- simulated `sum` and `subtract` implementations pass scope validation and tests independently;
- modifying `README.md` from the `T01-sum` worktree is rejected as a scope violation.

Not executed in the packaging environment:

- real GPT-5.5 planning;
- real DeepSeek implementation;
- real Big Pickle review;
- GitHub repository creation and PR posting.

Those steps require the user's OpenCode and GitHub credentials.
