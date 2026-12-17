"""Exact controls for the period-map rank bound. Run with Python 3."""
from fractions import Fraction as F
from itertools import product
from math import isqrt


def le_sqrt(x, y):
    """Compare x <= sqrt(y), retaining the sign of x."""
    assert y >= 0
    return x <= 0 or x*x <= y


def rational_sqrt(x):
    y = F(isqrt(x.numerator), isqrt(x.denominator))
    assert y*y == x
    return y


def compare(r, e, q):
    """Three tests, including a direct comparison with the radical in R."""
    assert 0 <= r <= 1 and 0 <= e < 1 and 0 <= q <= 1
    direct = le_sqrt(r-q, e*r*(1-r)/(1-e))
    polynomial = r <= q or r*r - (2*(1-e)*q+e)*r + (1-e)*q*q <= 0
    rad = e**2 + 4*e*(1-e)*q*(1-q)
    root = le_sqrt(2*r - 2*(1-e)*q - e, rad)
    assert direct == polynomial == root
    return direct


def frame(blocks, drop=True, *, broken=False):
    """Two target axes. Each block has orthogonal coordinate columns.

    A column is (axis, squared length, B coefficient on the surviving axis).
    drop removes axis 0. A live B entry above a killed column is allowed.
    """
    Q = [F(0), F(0)]
    retained = set()
    defect = EG = F(0)
    null = dead = size = 0
    contained = True
    for block in blocks:
        assert len(set(i for i, _, _ in block)) == len(block)
        live = 0
        factors = set()
        for axis, length2, entry in block:
            assert length2 >= 0
            Q[axis] += length2
            defect += (length2-1)**2
            if entry:
                assert axis >= int(drop) or len(block) == 1
                retained.add(max(axis, int(drop)))
                factors.add(length2 / F(entry)**2 if axis >= int(drop) else F(0))
                live += 1
            else:
                EG += length2
                contained &= axis < int(drop) or length2 == 0
        assert len(factors) <= 1  # compatible squared row factors within each block
        null += len(block)-live
        if not live:
            dead += len(block)
        size += len(block)
    t = sum(Q)
    e, m, z, r = defect/size, t/size, F(dead, size), F(null, size)
    assert 0 <= z <= r <= 1 and e < 1 and m > 0 and (m-1)**2 <= e
    eta = 2*sum(x*x for x in Q)/t**2 - 1
    delta = F(int(drop), 2)
    PQ = Q[0] if drop else F(0)
    q = min(F(1), delta + rational_sqrt(eta*delta*(1-delta)))
    assert (q < 1) == (delta < 1/(1+eta))
    assert le_sqrt(PQ/t-delta, eta*delta*(1-delta)) and PQ/t <= q
    assert le_sqrt(r-EG/t, r*(1-r)*(e-(m-1)**2)/m**2)
    assert (1-e)*(e-(m-1)**2) + (m-(1-e))**2 == e*m**2
    assert le_sqrt(r-EG/size, e*r)
    assert contained == (not broken)
    assert (EG <= PQ) == (not broken)
    assert compare(r, e, q) == (not broken)
    return (z, r, e, eta, q, m, size-null, len(retained), EG, PQ)


def singles(*columns):
    return [[c] for c in columns]


def examples():
    a, b = (0, F(1), 0), (1, F(1), 1)
    small, large = (0, F(1, 2), 0), (1, F(3, 2), 1)
    h, k = F(1, 2), F(3, 4)
    fixtures = [
        ("attained", singles(small, small, small, large), True,
         (k, k, F(1, 4), 0, h, k, 1, 1, 3*h, 3*h)),
        ("balanced", singles(a, b, a, b), True, (h, h, 0, 0, h, 1, 2, 1, 2, 2)),
        ("one dead", singles(a, b, b), True,
         (F(1, 3), F(1, 3), 0, F(1, 9), F(2, 3), 1, 2, 1, 1, 1)),
        ("proper kernel", [[a, b]], True, (0, h, 0, 0, h, 1, 1, 1, 1, 1)),
        ("same image", singles(*([b]*9)), True, (0, 0, 0, 1, 1, 1, 9, 1, 0, 0)),
        ("zero scalar", singles((0, F(1), 1), b), True, (0, 0, 0, 0, h, 1, 2, 1, 0, 1)),
        ("q=1 killed", singles(a), True, (1, 1, 0, 1, 1, 1, 0, 0, 1, 1)),
        ("broken", singles((1, F(1), 0)), False, (1, 1, 0, 1, 0, 1, 0, 0, 1, 0)),
    ]
    # The zero-scalar block has rho A = 0, B = 1, kappa = 0.
    print("case: z r e eta q m sumRank jointRank EG PQ")
    for name, blocks, drop, expected in fixtures:
        got = frame(blocks, drop, broken=name == "broken")
        assert got == expected, (name, got, expected)
        print(name + ":", *got)
    z, r, e, eta, q, m, _, _, EG, PQ = fixtures[0][3]
    assert z == r == (1-e)*q + (e+rational_sqrt(e*e+4*e*(1-e)*q*(1-q)))/2
    assert EG == PQ and m == 1-e
    centered = r*(1-r)*(e-(m-1)**2)
    assert (r-q)**2 == centered/m**2
    assert not le_sqrt(r-q, centered)  # deleting division by m fails
    # Non-coordinate kernel. A=(1,1)/sqrt(2) into C, rho=id, B=A.
    # G is the all-halves matrix, E=I-G. Compute the matrix products.
    G = [[h, h], [h, h]]
    E = [[h, -h], [-h, h]]
    for i, j in product(range(2), repeat=2):
        assert sum(E[i][l]*E[l][j] for l in range(2)) == E[i][j]
        assert sum(E[i][l]*G[l][j] for l in range(2)) == 0
    r = (E[0][0]+E[1][1])/2
    e = sum((G[i][j]-int(i == j))**2 for i, j in product(range(2), repeat=2))/2
    assert e == r == h and compare(r, e, F(0))
    m = (G[0][0] + G[1][1]) / 2
    assert m == h
    print("rotated kernel:", 0, r, e, 0, 0, m, 1, 1, 0, 0)
    print("9 fixtures including broken containment, lost normalization rejected")


def grid():
    cols = [(axis, F(n, 2), axis) for axis in (0, 1) for n in (1, 2, 3)]
    frames = 0
    for n in range(1, 5):
        for columns in product(cols, repeat=n):
            frame(singles(*columns))
            frames += 1
    values = [F(i, 20) for i in range(21)]
    tests = [compare(r, e, q) for r, e, q in product(values, values[:-1], values)]
    # Uniform native margin from s <= 1/32 and theta >= 31/32.
    s, theta, a = F(1, 32), F(31, 32), F(1, 31)
    assert s*s/theta <= a*a < F(1, 4)
    moment = (1+s)/(1-a)**2 * ((1+s)/theta**2 + (1+a)**2/theta)
    assert moment == F(22517, 9300) < 3
    print(f"native upper envelope for 1+eta: {moment}")
    print(f"{frames} coordinate frames passed")
    print(f"{len(tests)} scalar comparisons: {sum(tests)} accepted, {tests.count(False)} rejected")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable assertions")
    examples()
    grid()
