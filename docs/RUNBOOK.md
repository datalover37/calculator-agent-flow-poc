# Runbook

## 1. Prerequisites

Install:

- Git
- GitHub CLI (`gh`)
- Python 3.12+
- OpenCode

On macOS:

```bash
brew install git gh python@3.12 anomalyco/tap/opencode
```

Authenticate:

```bash
gh auth login
opencode auth login --provider opencode
opencode models --refresh
opencode models opencode | grep -E 'gpt-5.5|deepseek-v4-pro|big-pickle'
```

The project uses OpenCode Zen for all roles, so one provider login is enough.

## 2. Create the GitHub remote

```bash
cd calculator-agent-flow-poc
git init -b main
git add .
git commit -m "chore: bootstrap calculator agent flow poc"

gh repo create YOUR_ACCOUNT/calculator-agent-flow-poc \
  --private \
  --source=. \
  --remote=origin \
  --push
```

Why: `main` contains only policies, agent definitions, source skeleton, and the raw request. It does not contain a pre-approved task or plan.

## 3. Ask the leader to plan

```bash
./scripts/01-plan.sh
```

GPT-5.5 reads `REQUEST.md`, `AGENTS.md`, and the repository. It may write only:

```text
.opencode/runtime/plan.md
.opencode/runtime/tasks/T01-sum.md
.opencode/runtime/tasks/T02-subtract.md
```

Inspect them:

```bash
cat .opencode/runtime/plan.md
cat .opencode/runtime/tasks/T01-sum.md
cat .opencode/runtime/tasks/T02-subtract.md
```

Why: these are untrusted proposals. They are ignored by Git and are not yet inputs to developers or CI.

## 4. Human approval

When the generated plan is correct:

```bash
./scripts/02-approve.sh
git diff -- plans tasks
```

The script copies generated files into version-controlled paths. Commit them:

```bash
git add plans tasks
git commit -m "plan: approve calculator tasks"
git push origin main
```

For a stricter setup, commit them on `planning/calculator` and merge a planning PR instead of pushing to `main`.

Why: only approved and committed task briefs become the source of truth for worktrees and CI.

## 5. Create two isolated worktrees

```bash
./scripts/03-create-worktrees.sh
git worktree list
```

Default locations:

```text
../calculator-agent-flow-poc-worktrees/T01-sum
../calculator-agent-flow-poc-worktrees/T02-subtract
```

Branches:

```text
agent/T01-sum
agent/T02-subtract
```

Why: each developer gets its own branch, index, working directory, and OpenCode session. They can operate concurrently without sharing uncommitted state.

## 6. Run both developers concurrently

```bash
./scripts/04-run-parallel.sh
```

Watch logs:

```bash
tail -f .opencode/runtime/developers/*.log
```

Expected ownership:

```text
T01-sum
├── src/calculator/sum.py
└── tests/test_sum.py

T02-subtract
├── src/calculator/subtract.py
└── tests/test_subtract.py
```

Why: separate modules and tests make the example genuinely parallel and avoid an artificial conflict on a shared file.

## 7. Validate each worktree

```bash
./scripts/05-validate.sh T01-sum
./scripts/05-validate.sh T02-subtract
```

The validation has two independent gates:

1. `check_scope.py` compares the worktree to `origin/main` and rejects files not listed in the approved task.
2. `make test` runs all standard-library unit tests.

Inspect the actual changes:

```bash
git -C ../calculator-agent-flow-poc-worktrees/T01-sum diff
git -C ../calculator-agent-flow-poc-worktrees/T02-subtract diff
```

## 8. Commit, push, and open two PRs

```bash
./scripts/06-commit-push-pr.sh T01-sum
./scripts/06-commit-push-pr.sh T02-subtract
```

Each script validates again before committing. GitHub CI repeats scope and test checks on the PR.

Why: the developer agent never receives commit or push permission. A deterministic script owns that transition.

## 9. Run independent reviews

```bash
./scripts/07-review.sh T01-sum --post
./scripts/07-review.sh T02-subtract --post
```

The script:

1. fetches the pushed branch;
2. checks it out in a new detached review worktree;
3. reruns scope validation and tests;
4. invokes the read-only Big Pickle reviewer;
5. saves the review under `.opencode/runtime/reviews/`;
6. posts it to the PR when `--post` is provided.

Why: the reviewer does not inspect the developer's dirty working directory. It reviews an immutable pushed branch state in a clean checkout.

## 10. Merge

Merge only when:

- CI passes;
- reviewer verdict is acceptable;
- a human has inspected the code and PR discussion.

Because the two tasks own different files, either PR can merge first. After the first merge, update or rerun CI on the second PR before merging it.

## 11. Cleanup

After merge:

```bash
git switch main
git pull --ff-only origin main
./scripts/08-cleanup.sh T01-sum
./scripts/08-cleanup.sh T02-subtract
```

## Manual mode

To observe each agent interactively rather than using scripts:

Leader:

```bash
opencode --agent leader
```

Developer terminal 1:

```bash
cd ../calculator-agent-flow-poc-worktrees/T01-sum
opencode --agent developer
```

Developer terminal 2:

```bash
cd ../calculator-agent-flow-poc-worktrees/T02-subtract
opencode --agent developer
```

Reviewer should still run against the clean review checkout created by `07-review.sh`.
