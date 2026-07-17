# Calculator Agent Flow PoC

A deliberately small repository for testing this workflow:

```text
REQUEST.md
   ↓
GPT-5.5 leader creates plan + two task briefs
   ↓ human approval
approved tasks committed to main
   ↓
Git worktree T01              Git worktree T02
DeepSeek implements sum       DeepSeek implements subtract
   ↓                              ↓
local scope check + tests     local scope check + tests
   ↓                              ↓
GitHub PR                     GitHub PR
   ↓                              ↓
Big Pickle read-only review   Big Pickle read-only review
   └──────────────┬───────────────┘
                  ↓
             human merge
```

The repository starts with **no `tasks/` or `plans/` directory**. Those files exist only after the leader runs and a human approves its output.

## What the PoC demonstrates

- role separation between leader, developer, and reviewer;
- generated planning artifacts rather than pre-created tasks;
- two developers running concurrently in isolated Git worktrees;
- deterministic scope validation independent of agent self-reporting;
- pull requests and CI as the integration boundary;
- a clean detached checkout for review.

## Quick start

Read [docs/RUNBOOK.md](docs/RUNBOOK.md) and execute the numbered scripts in order.

## Models

All three use OpenCode Zen to reduce provider setup:

- leader: `opencode/gpt-5.5`
- developer: `opencode/deepseek-v4-pro`
- reviewer: `opencode/big-pickle`

See [docs/CUSTOMIZE.md](docs/CUSTOMIZE.md) before using this pattern on a real repository.
