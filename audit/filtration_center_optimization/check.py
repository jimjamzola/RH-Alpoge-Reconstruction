"""Exact scalar optimizer and independent controls. Run with Python 3.10+."""
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import total_ordering
from itertools import combinations_with_replacement, groupby, product


def sign(x):
    return (x > 0) - (x < 0)


@total_ordering
@dataclass(frozen=True, eq=False)
class Root:
    """a + sqrt(b), b nonnegative. Only square nonnegative sides."""
    a: Q
    b: Q = Q(0)

    def compare(self, other):
        d = self.a - other.a
        if d < 0:
            return -other.compare(self)
        # Compare 2*d*sqrt(self.b) with e.
        e = other.b - self.b - d*d
        return 1 if e < 0 else sign(4*d*d*self.b - e*e)

    def __lt__(self, other):
        return self.compare(other) < 0

    def __eq__(self, other):
        return isinstance(other, Root) and self.compare(other) == 0


def candidates(J0, words):
    """Yield distinct (c, J(c)) for (positive dimension, margin) pairs."""
    items = sorted(words, key=lambda pair: pair[1])
    if not items or J0 < 0 or any(d <= 0 or m < 0 for d, m in items):
        raise ValueError("invalid source data")
    total = sum(d for d, _ in items)
    count = moment = 0
    yield Q(0), Q(J0)
    for c, block in groupby(items, key=lambda pair: pair[1]):
        if c:
            yield Q(c), J0 + Q(c*count - moment, total)
        size = sum(d for d, _ in block)
        count += size
        moment += size*c


@dataclass(frozen=True)
class Test:
    H: Q
    q: Q
    eta: Q = Q(0)
    chi: Q = Q(1)

    def __post_init__(self):
        if self.H <= 0 or self.q < 1 or self.eta < 0 or not 0 < self.chi <= 1:
            raise ValueError("invalid spectral parameters")

    def phi(self, c, Jc):
        h, e = self.H+c, self.eta
        j = min(1, Q(Jc, self.chi*h))
        scale = Q(h*self.q, 2*(1+e))
        value = Root(scale*(2*j+e)-c, scale**2*(e**2+4*e*j*(1-j)))
        return min(Root(self.H), value)

    def feasible(self, c, Jc, E):
        if E >= self.H:
            return True
        if E+c <= 0:
            return E+c == 0 and Jc == self.eta == 0
        h = self.H+c
        j = min(1, Q(Jc, self.chi*h))
        z = Q(E+c, self.q*h)
        return j <= z and self.eta*z*(1-z) <= (z-j)**2

    def optimize(self, J0, words):
        """Return (signed minimum as a Root, smallest minimizing candidate)."""
        return min((self.phi(c, J), c) for c, J in candidates(J0, words))


def direct(J0, words, c):
    return J0 + Q(sum(d*max(0, c-m) for d, m in words), sum(d for d, _ in words))


def chord_data(H, blocks):
    """Return equivalent hinge data for (dimension, margin, normalized word cost)."""
    words = []
    baseline = 0
    total = sum(d for d, _, _ in blocks)
    for d, m, j in blocks:
        rho = min(1, Q(j, H+m))
        baseline += d*rho*H
        if rho:
            words.append((d*rho, 0))
        if rho < 1:
            words.append((d*(1-rho), m))
    return Q(baseline, total), words


def fixtures():
    test = Test(1, Q(3, 2))
    r = Q(1, 4)
    for c, J, phi in [(0, r, Q(3, 8)), (Q(1, 10), r, Q(11, 40)),
                      (Q(1, 5), r, Q(7, 40)), (r, r, Q(1, 8)),
                      (Q(3, 10), Q(3, 10), Q(3, 20))]:
        assert direct(r, [(1, r)], c) == J and test.phi(c, J) == Root(phi)
        print(f"c={c} J={J} Phi={phi}")
    assert test.optimize(r, [(1, r), (4, r)]) == (Root(Q(1, 8)), r)
    assert test.optimize(r, [(5, 0)]) == (Root(Q(3, 8)), 0)
    # A second node can lack the whole margin. The first cannot certify both.
    assert not any(test.feasible(c, j, Q(1, 8)) for c, j in candidates(r, [(1, 0)]))
    # A real lower root at j=0, z=0. Positive eta rules out acceptance.
    assert not Test(1, 1, 1).feasible(0, 0, 0)
    assert Test(1, 1, 1).feasible(0, 0, Q(1, 2))
    assert Test(1, 1, Q(1, 4)).phi(0, r) == Root(Q(1, 2))
    # The polynomial alone accepts a point below both roots.
    assert not Test(1, 1, Q(1, 4)).feasible(0, r, Q(1, 100))
    assert Test(1, 1, 0, Q(1, 32)).phi(0, r) == Root(1)
    assert Test(1, 2).optimize(1, [(1, r)])[0] == Root(1)
    assert Test(1, 1).feasible(r, 0, -r)
    assert not Test(1, 1).feasible(r, 0, -2*r)
    # Tied groups coalesce. Erasing unequal dimensions can change the optimum.
    words = [(1, 1), (2, 1), (1, 2)]
    proj = Test(2, 2)
    assert proj.optimize(Q(3, 4), words) == (Root(Q(1, 2)), 1)
    assert proj.optimize(Q(3, 4), [(1, 1), (1, 2)])[0] == Root(Q(1, 2))
    assert test.optimize(r, [(3, r), (1, 2*r)])[1] == r
    assert test.optimize(r, [(1, r), (1, 2*r)]) == (Root(Q(1, 16)), 2*r)
    # Nonunique minima throughout the intervening segment.
    assert proj.phi(Q(3, 2), 1) == Root(Q(1, 2))
    # Six zero slopes plus a pair (1,-1), projecting onto (-1,0,0,0).
    assert Test(1, 2).optimize(r, [(6, 0), (2, 1)])[0] == Root(Q(1, 2))
    chord = chord_data(1, [(6, 0, 0), (2, 1, 1)])
    assert Test(1, 2).optimize(*chord) == (Root(r), 0)
    print("scalar fixtures, clipping, ties, weights and two-node control passed")


def lattice_checks():
    # Coordinates are orthogonal with squared lengths exp(-slope).
    # B is the projection onto retained coordinates, A the coordinate frame.
    for blocks, keep, H, want in [(((1, -1),), (0, 1), 1, 0),
                                  (((1, 1),), (0, 1), 1, -1),
                                  (((1, 1, -2), (2,)), (0, 2), 2, Q(1, 2))]:
        slopes = sum(blocks, ())
        n, D = len(slopes), len(keep)
        target = [slopes[i] for i in keep]
        assert min(target) >= -H
        words = [(len(b), max(0, max(b))) for b in blocks]
        J0 = Q(sum(len(b)*max(0, max(b))-sum(b) for b in blocks), n)
        t = Test(H, Q(n, D))
        loss = -Q(sum(target), D)
        value, arg = t.optimize(J0, words)
        assert value == Root(loss) == Root(want)
        if n == 4:
            assert arg == 1 and t.phi(0, J0) == Root(Q(3, 2))
            assert t.phi(2, direct(J0, words, 2)) == Root(1)
            relaxed = Test(2, 2, Q(1, 8))
            assert relaxed.optimize(J0, words) == (Root(Q(2, 3), Q(7, 9)), 1)
            assert relaxed.phi(0, J0) == relaxed.phi(2, direct(J0, words, 2)) == Root(2)
            assert relaxed.feasible(1, J0, Q(7, 4))
        if min(target) == -H:
            assert min(target) < arg-H  # old length fails at the new center
        assert t.phi(arg, direct(J0, words, arg)).a + 2*arg != loss  # plus sign
        for c, J in candidates(J0, words):
            # Integrate strict counts exactly by the unit cells' right endpoints.
            source = dest = 0
            for a in range(1-H, int(c)+1):
                k = sum(s < a for s in target)
                m = sum(s < a for s in slopes)
                assert k <= m
                source += m
                dest += k
            assert Q(source, n) <= J
            assert loss+c <= Q(dest, D) <= Q(source, D)
        print(f"slopes={slopes} retained={keep} J0={J0} optimum={loss} at {arg}")
    # Identity frame on two unit lines. A mixed threshold misses the second line.
    assert sum(s < 1 for s in (0, 0)) > sum(s < a for s, a in zip((0, 0), (1, 0)))


def source_checks():
    # Synthetic scalar data, with an index loss concentrated on one coordinate.
    count = 0
    for U, E, R, A_log_T, loss, B in product((-1, 2), (-2, 1), (0, 1),
                                            (-1, 2), (0, 4), (1, 3)):
        gamma, L, correction = 4, -1, 2  # correction = A P_T - m A g
        K = gamma + L + correction
        b = E + correction - A_log_T
        mu = U-1
        z = [a + gamma + L - E - R - i + A_log_T
             for a, i in [(U, 0), (U-2, loss)]]
        I = Q(loss, 2)
        assert Q(sum(z), 2) == mu+K-b-R-I
        J0 = Q(I-mu+max(U, b+R), B)
        m = Q(max(0, U-b-R), B)
        H = Q(2)
        for c in (0, Q(1, 3), m, m+1):
            bound = Q(I-mu+max(U, b+R+c*B), B)
            assert bound == J0 + max(0, c-m)
            deficits = [max(0, c+Q(K-a, B)) for a in z]
            assert Q(sum(deficits), 2) <= bound
            clipped = Q(sum(min(H+c, v) for v in deficits), 2)
            rho = min(1, J0/(H+m))
            chord = rho*(H+c)+(1-rho)*max(0, c-m)
            assert clipped <= chord <= bound
            j, masses = chord_data(H, [(1, m, J0)])
            assert chord == direct(j, masses, c)
            count += 1
    print(f"{count} source and truncated chord checks")


def envelope_checks():
    n = 0
    for margins, dims in product(combinations_with_replacement(range(4), 3),
                                 [(1, 1, 1), (3, 1, 2)]):
        words = list(zip(dims, margins))
        for m0 in (1, 2, 3):
            mass = sum(d for d, m in words if m >= m0)
            omega = Q(mass, sum(dims))
            law = [(d, m) for d, m in ((mass, m0), (sum(dims)-mass, 0)) if d]
            t = Test(4, Q(3, 2))
            bound, _ = t.optimize(1, law)
            assert t.optimize(1, words)[0] <= bound
            assert (bound < t.phi(0, 1)) == (omega > 1-Q(1, t.q))
            for c in (0, Q(1, 2), m0, m0+1):
                env = 1 + (1-omega)*c + omega*max(0, c-m0)
                assert direct(1, words, c) <= env == direct(1, law, c)
                n += 1
    print(f"{n} dimension-tail bounds")


def sweep():
    cases = points = checks = 0
    # Every margin is a grid point. Additional points test the infinite tail.
    grid = [Q(i, 8) for i in range(17)]
    for margins, dims, H, J0, q, eta, chi in product(
            combinations_with_replacement((0, Q(1, 4), Q(3, 4), 1), 3),
            [(1, 1, 1), (3, 1, 2)], (Q(1, 2), 1), (0, Q(1, 4), 1),
            (1, Q(3, 2), 2), (0, Q(1, 8), 1), (1, Q(1, 4))):
        t = Test(H, q, eta, chi)
        words = list(zip(dims, margins))
        pairs = list(candidates(J0, words))
        assert [c for c, _ in pairs] == sorted({0, *margins})
        assert all(j == direct(J0, words, c) for c, j in pairs)
        best, arg = t.optimize(J0, words)
        assert best <= t.phi(0, J0)
        if q == chi == 1 and eta == 0:
            avg = Q(sum(d*m for d, m in words), sum(dims))
            assert best == Root(min(H, J0-avg))
        if eta == 0 and chi == 1 and best < Root(H):
            left = sum(d for d, m in words if m < arg)
            right = sum(d for d, m in words if m <= arg)
            assert q*left <= sum(dims) <= q*right
        if not any(margins):
            assert best == t.phi(0, J0)
        values = []
        for c in grid:
            j = direct(J0, words, c)
            value = t.phi(c, j)
            if c > max(margins):
                assert values[-1] <= value
            values.append(value)
            for E in (-c-Q(1, 8), -c, Q(1, 8), Q(H, 2), H):
                assert t.feasible(c, j, E) == (value <= Root(E))
                checks += 1
            points += 1
        assert min(values) == best and grid[values.index(best)] == arg
        cases += 1
    print(f"{cases} exact sweeps, {points} grid points, {checks} feasibility comparisons")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so assertions are active")
    fixtures()
    lattice_checks()
    source_checks()
    envelope_checks()
    sweep()
