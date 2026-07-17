"""Unittest coverage for calculator.sum_numbers."""

import unittest

from calculator.sum import sum_numbers


class TestSumNumbers(unittest.TestCase):
    def test_positive_ints(self) -> None:
        self.assertEqual(sum_numbers(3, 5), 8)

    def test_negative_ints(self) -> None:
        self.assertEqual(sum_numbers(-2, -7), -9)

    def test_zero(self) -> None:
        self.assertEqual(sum_numbers(0, 0), 0)

    def test_mixed_sign(self) -> None:
        self.assertEqual(sum_numbers(-3, 7), 4)

    def test_floats(self) -> None:
        self.assertEqual(sum_numbers(2.5, 1.5), 4.0)

    def test_int_and_float(self) -> None:
        self.assertEqual(sum_numbers(3, 2.5), 5.5)

    def test_negative_float(self) -> None:
        self.assertEqual(sum_numbers(-1.25, -2.75), -4.0)


if __name__ == "__main__":
    unittest.main()
