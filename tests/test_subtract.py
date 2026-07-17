"""Unit tests for subtract_numbers."""

import unittest

from calculator.subtract import subtract_numbers


class TestSubtractNumbers(unittest.TestCase):
    def test_positive_numbers(self) -> None:
        self.assertEqual(subtract_numbers(5, 3), 2)

    def test_positive_minus_negative(self) -> None:
        self.assertEqual(subtract_numbers(5, -3), 8)

    def test_negative_minus_positive(self) -> None:
        self.assertEqual(subtract_numbers(-5, 3), -8)

    def test_negative_numbers(self) -> None:
        self.assertEqual(subtract_numbers(-5, -3), -2)

    def test_zero_minus_number(self) -> None:
        self.assertEqual(subtract_numbers(0, 5), -5)

    def test_number_minus_zero(self) -> None:
        self.assertEqual(subtract_numbers(5, 0), 5)

    def test_zero_minus_zero(self) -> None:
        self.assertEqual(subtract_numbers(0, 0), 0)

    def test_float_inputs(self) -> None:
        self.assertAlmostEqual(subtract_numbers(3.5, 1.2), 2.3)

    def test_negative_float_inputs(self) -> None:
        self.assertAlmostEqual(subtract_numbers(-2.5, -1.5), -1.0)

    def test_mixed_int_float(self) -> None:
        self.assertAlmostEqual(subtract_numbers(10, 3.5), 6.5)


if __name__ == "__main__":
    unittest.main()
