import unittest

from cart import apply_discount, subtotal, total


class CartTest(unittest.TestCase):
    def test_subtotal(self):
        self.assertEqual(subtotal([{"price": 250, "qty": 2}, {"price": 100, "qty": 1}]), 600)

    def test_small_order_pays_shipping(self):
        self.assertEqual(total([{"price": 1000, "qty": 1}]), 1599)

    def test_large_order_ships_free(self):
        self.assertEqual(total([{"price": 3000, "qty": 3}]), 9000)

    def test_discount(self):
        self.assertEqual(apply_discount(10000, 10), 9000)


if __name__ == "__main__":
    unittest.main()
