"""Exact small controls for the interlacing and assembly comparisons."""

from fractions import Fraction
from itertools import combinations, product
from math import prod


def vandermonde(weight):
    return prod(a - b for a, b in combinations(weight, 2))


def check_weights(k, delta, endpoint_case):
    # All word coordinates and interlacing nodes are doubled.
    nodes = tuple(8 * delta * (k - 2 - i) for i in range(k - 1))
    interiors = [range(lo + 1, hi, 2) for hi, lo in zip(nodes, nodes[1:])]
    if endpoint_case == "top":
        first, last = (nodes[0] + k - 1,), 1 - k
    elif endpoint_case == "large top":
        first, last = (2 * 10**80 + k - 1,), -2 * 10**70 + 1 - k
    else:
        # All gaps involving the first coordinate, and the product,
        # increase with it. These endpoints suffice for the extrema.
        first, last = (nodes[0] + 8 * k * delta + 1, nodes[0] + 16 * k * delta - 1), -1
        assert all(8 * k * delta <= w - nodes[0] <= 16 * k * delta for w in first)

    pairs = tuple(combinations(range(k), 2))
    gap_min = [None] * len(pairs)
    gap_max = [0] * len(pairs)
    vand_min, vand_max = None, 0
    denominator = prod(j - i for i, j in pairs)
    for coordinates in product(first, *interiors):
        word = (*coordinates, last)
        assert all(w % 2 == 1 for w in word)
        assert all(nodes[i] < word[i] < nodes[i - 1] for i in range(1, k - 1))
        weight = tuple((w - k + 1 + 2 * i) // 2 for i, w in enumerate(word))
        assert all(a >= b for a, b in zip(weight, weight[1:]))
        gaps = []
        for p, (i, j) in enumerate(pairs):
            gap = (word[i] - word[j]) // 2
            assert gap == weight[i] - weight[j] + j - i and gap >= 1
            gap_min[p] = gap if gap_min[p] is None else min(gap_min[p], gap)
            gap_max[p] = max(gap_max[p], gap)
            gaps.append(gap)
        value = prod(gaps)
        assert value % denominator == 0
        vand_min = value if vand_min is None else min(vand_min, value)
        vand_max = max(vand_max, value)

    ratio_bound = Fraction(1)
    for (i, j), lo, hi in zip(pairs, gap_min, gap_max):
        d = j - i
        if i == 0 or j == k - 1:
            assert hi - lo <= 8 * k * delta
            bound = 1 + 8 * k * delta
        elif d == 1:
            assert 1 <= lo <= hi < 8 * delta
            bound = 8 * delta
        else:
            assert 4 * delta * (d - 1) < lo <= hi < 4 * delta * (d + 1)
            bound = Fraction(d + 1, d - 1)
        assert Fraction(hi, lo) <= bound
        ratio_bound *= bound
    assert Fraction(vand_max, vand_min) <= ratio_bound
    return len(first) * prod(map(len, interiors))


def check_centres_and_intervals():
    dimensions = ((1, 21, 10**400), (35, 1, 10**380))
    mass, index = Fraction(17, 41), Fraction(221, 13)
    target, gamma = Fraction(91, 23), Fraction(19, 3)
    a, b = (prod(word) for word in dimensions)
    # The powered lower endpoint is rational even when its root is irrational.
    lower_a = target / (mass * index * a * gamma**2)
    lower_b = target / (mass * index * b * gamma**2)
    expected = Fraction(b, a)
    assert lower_a / lower_b == expected
    for changed_target, changed_index, changed_gamma in (
        (2 * target, index, gamma), (target, 2 * index, gamma), (target, index, 2 * gamma)
    ):
        changed = changed_target / (mass * changed_index * a * changed_gamma**2)
        assert changed / lower_b != expected

    fk = 12
    cap = 1 + Fraction(1, fk)
    offsets = (1 + Fraction(1, 1000), 1 + Fraction(1, 2 * fk), cap)
    for offset_a, offset_b in product(offsets, repeat=2):
        ratio_power = lower_a * offset_a**fk / (lower_b * offset_b**fk)
        assert expected / cap**fk <= ratio_power <= expected * cap**fk
    assert lower_a * (2 * cap)**fk / lower_b > expected * cap**fk
    singleton = (lower_a * cap**fk,)
    assert max(singleton) / min(singleton) == 1


def check_negative_controls():
    assert vandermonde((0, 0)) == 0 and vandermonde((1, -1)) == 2
    assert (13 - 9) // 2 < 4  # Distance two in a cluster of consecutive half-integers.
    for delta in (1, 16, 2**64):
        # The two interior entries can have gap one or 4*delta.
        top, bottom = 64 * delta + 1, -64 * delta - 1
        narrow = (top, 8 * delta + 1, 8 * delta - 1, bottom)
        wide = (top, 12 * delta + 1, 4 * delta + 1, bottom)
        assert Fraction(vandermonde(wide), vandermonde(narrow)) > 2 * delta
    assert Fraction(vandermonde((10**100 + 1, -1)), vandermonde((1, -1))) > 17


def check_margin():
    # With epsilon=1/64 and x=root^64, both accounting orders are integers.
    margin, constant = Fraction(1, 8), 32
    for root in (3, 4, 5):
        reduced_budget = (1 - margin) * root**5
        assert (reduced_budget + constant * root <= root**5) == (Fraction(constant, root**4) <= margin)
        assert reduced_budget + 8 > (1 - margin) * root**5


if __name__ == "__main__":
    total = 0
    for rank, spacing in product((2, 4, 6, 8), (1, 2)):
        counts = [check_weights(rank, spacing, case) for case in ("top", "large top", "non-top")]
        print(f"k={rank}, Delta={spacing}, top / large top / non-top: {counts}")
        total += sum(counts)
    check_centres_and_intervals()
    check_negative_controls()
    check_margin()
    print(f"OK: {total} weight configurations, 9 interval comparisons, 3 margin sizes and negative controls")
