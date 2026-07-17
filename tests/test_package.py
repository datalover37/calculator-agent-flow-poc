"""Baseline smoke test so the repository is green before feature work starts."""

import unittest

import calculator


class PackageSmokeTest(unittest.TestCase):
    def test_package_can_be_imported(self) -> None:
        self.assertEqual(calculator.__name__, "calculator")


if __name__ == "__main__":
    unittest.main()
