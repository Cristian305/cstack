import unittest

from cart import total


class BoundaryTest(unittest.TestCase):
    def test_exactly_fifty_ships_free(self):
        self.assertEqual(total([{"price": 5000, "qty": 1}]), 5000)

    def test_just_under_fifty_pays_shipping(self):
        self.assertEqual(total([{"price": 4999, "qty": 1}]), 5598)

    def test_discount_below_threshold_pays_shipping(self):
        self.assertEqual(total([{"price": 5000, "qty": 1}], discount_pct=10), 5099)


if __name__ == "__main__":
    unittest.main()
