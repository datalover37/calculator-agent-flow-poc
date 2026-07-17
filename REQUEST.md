# Calculator PoC request

Build a very small Python calculator package with two independent features:

1. `sum_numbers(a, b)` returns `a + b`.
2. `subtract_numbers(a, b)` returns `a - b`.

Required behavior:

- Support `int` and `float` inputs.
- Include tests for positive, negative, zero, and float values.
- Do not add dependencies.
- Keep the features isolated so two developers can implement them in parallel.

The leader must split this request into exactly two parallel tasks:

- `T01-sum`, allowed to edit only:
  - `src/calculator/sum.py`
  - `tests/test_sum.py`
- `T02-subtract`, allowed to edit only:
  - `src/calculator/subtract.py`
  - `tests/test_subtract.py`
