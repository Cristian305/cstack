"""Order totals for the shop. All amounts are integer cents."""

FREE_SHIPPING_MIN = 5000  # orders of $50.00 or more ship free
SHIPPING_FEE = 599


def line_total(item):
    return item["price"] * item["qty"]


def subtotal(items):
    return sum(line_total(i) for i in items)


def apply_discount(amount, discount_pct):
    return amount - amount * discount_pct // 100


def shipping(amount):
    if amount > FREE_SHIPPING_MIN:
        return 0
    return SHIPPING_FEE


def total(items, discount_pct=0):
    discounted = apply_discount(subtotal(items), discount_pct)
    return discounted + shipping(discounted)
