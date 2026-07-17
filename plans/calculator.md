# Calculator Parallel Implementation Plan

## Request summary

Build a minimal Python calculator package with two isolated features:

- `sum_numbers(a, b)` returns `a + b`.
- `subtract_numbers(a, b)` returns `a - b`.

Both features must support `int` and `float` inputs, include `unittest` coverage for positive, negative, zero, and float values, and add no dependencies.

## Why this is split into two tasks

The work is split exactly along the two requested features because `sum_numbers` and `subtract_numbers` are independent calculator operations with separate implementation modules and separate test files. This keeps each task small, reviewable, and aligned with the repository rule to keep `sum` and `subtract` in separate modules so two worktrees can implement them independently.

- `T01-sum` owns only the sum feature.
- `T02-subtract` owns only the subtract feature.

## Why the tasks can run in parallel

The tasks can run in parallel because they do not share editable files:

- `T01-sum` may edit only `src/calculator/sum.py` and `tests/test_sum.py`.
- `T02-subtract` may edit only `src/calculator/subtract.py` and `tests/test_subtract.py`.

Neither task needs code from the other task to implement or test its function. Each developer can run `make test` in an isolated worktree and validate their own feature plus the existing package smoke test without coordinating implementation details.

## Expected files and tests

Expected implementation and test files:

- `src/calculator/sum.py` defines `sum_numbers(a, b)` and returns `a + b`.
- `tests/test_sum.py` uses standard-library `unittest` to cover positive, negative, zero, and float sum cases.
- `src/calculator/subtract.py` defines `subtract_numbers(a, b)` and returns `a - b`.
- `tests/test_subtract.py` uses standard-library `unittest` to cover positive, negative, zero, and float subtraction cases.

The existing `tests/test_package.py` smoke test remains unchanged. The expected validation command for both tasks and the merged result is:

```bash
make test
```

## Merge order and likely conflict risk

Either task may be merged first because there is no dependency between them. Prefer merging `T01-sum` first, then `T02-subtract`, only for a stable deterministic order in the workflow.

Conflict risk is low because the allowed file sets are disjoint. The only likely conflict would come from a developer editing outside the approved task brief, especially shared package files such as `src/calculator/__init__.py`, which is explicitly outside both task scopes.

## Validation

Each task must run `make test` before being declared complete. After both tasks are merged, run `make test` again from the combined branch to validate that:

- the baseline package smoke test still passes;
- sum behavior passes for positive, negative, zero, and float inputs;
- subtract behavior passes for positive, negative, zero, and float inputs;
- no third-party dependencies were introduced.

## Rollback

Because the tasks touch disjoint files, rollback can be done independently:

- To roll back `T01-sum`, remove or revert only `src/calculator/sum.py` and `tests/test_sum.py`.
- To roll back `T02-subtract`, remove or revert only `src/calculator/subtract.py` and `tests/test_subtract.py`.

After any rollback, run `make test` to confirm the remaining codebase is green. If a rollback is needed after both tasks have landed, revert the failed task first and keep the other task if its tests still pass.
