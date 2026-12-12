"""Exact synthetic controls for the proportionality and descent audit."""

from fractions import Fraction

from check import LocalComparison, check, integral, power, valuation


def compare(native, printed):
    """Return a verdict, a ratio when determined, and all mixed differences."""
    pivot = next((i for i, value in enumerate(native) if value), None)
    if pivot is None:
        return ("native zero" if any(printed) else "both zero"), None, ()
    differences = tuple(
        p * native[pivot] - n * printed[pivot]
        for n, p in zip(native, printed, strict=True)
    )
    if any(differences):
        return "mixed failure", None, differences
    ratio = Fraction(printed[pivot], native[pivot])
    return ("proportional" if ratio else "printed zero"), ratio, differences


def quadratic_product(left, right, square):
    """Multiply in the basis (1, root), where root squared is square."""
    a, b = left
    c, d = right
    return a * c + square * b * d, a * d + b * c


def gaussian_quotient(numerator, divisor):
    a, b = divisor
    conjugate = a, -b
    norm, _ = quadratic_product(divisor, conjugate, -1)
    return tuple(Fraction(value, norm)
                 for value in quadratic_product(numerator, conjugate, -1))


def integral_gaussian(value):
    return all(Fraction(entry).denominator == 1 for entry in value)


def gaussian_valuation(value, prime):
    exponent = 0
    quotient = gaussian_quotient(value, prime)
    while integral_gaussian(quotient):
        exponent += 1
        quotient = gaussian_quotient(quotient, prime)
    return exponent


def main():
    print("Synthetic controls")
    check("diagonal blocks have unit ratios", (1, -1),
          (compare((1,), (1,))[1], compare((1,), (-1,))[1]))
    check("diagonal pair on all rows and columns",
          ("mixed failure", None, (0, 0, 0, -2)),
          compare((1, 0, 0, 1), (1, 0, 0, -1)))

    native, printed = (1, 0), (1, 1)
    check("terminal forms restricted to the span of e1",
          ("proportional", 1, (0,)), compare(native[:1], printed[:1]))
    check("same forms on the ambient space, matching pivot",
          ("mixed failure", None, (0, 1)), compare(native, printed))
    zero = (0, 0)
    check("both forms zero", ("both zero", None, ()), compare(zero, zero))
    check("native form zero", ("native zero", None, ()), compare(zero, printed))
    check("printed form zero", ("printed zero", 0, (0, 0)), compare(native, zero))

    # In Q[T]/(T^2-2), comparison is exact in the basis (1,T).
    # Eisenstein at 2 makes that basis independent, so (0,1) lies outside Q.
    native = (1, 2)
    printed_coefficients = ((0, 1), (0, 2))
    check("sqrt(2) example, constant and radical cross differences",
          ((0, 0), (0, 0)),
          tuple(compare(native, component)[2] for component in zip(*printed_coefficients)))
    check("sqrt(2) pivot ratio coefficients in basis (1,T)", (0, 1),
          tuple(Fraction(coefficient, native[0]) for coefficient in printed_coefficients[0]))

    unit = (1, 1)
    conjugate = (1, -1)
    check("norm of 1+sqrt(2)", (-1, 0), quadratic_product(unit, conjugate, 2))
    check("integral inverse sqrt(2)-1", (1, 0), quadratic_product(unit, (-1, 1), 2))
    squared = quadratic_product(unit, unit, 2)
    conjugate_squared = quadratic_product(conjugate, conjugate, 2)
    check("two individual squared multipliers", ((3, 2), (3, -2)),
          (squared, conjugate_squared))
    check("product of squared multipliers", (1, 0),
          quadratic_product(squared, conjugate_squared, 2))

    plus, minus = (2, 1), (2, -1)
    # Norm 5 makes both generators prime in the Euclidean ring Z[i].
    check("Gaussian generator norms", (5, 5),
          (quadratic_product(plus, minus, -1)[0], quadratic_product(minus, plus, -1)[0]))
    ratio = gaussian_quotient(plus, minus)
    inverse = gaussian_quotient(minus, plus)
    check("Gaussian factor and inverse", ((Fraction(3, 5), Fraction(4, 5)),
                                          (Fraction(3, 5), Fraction(-4, 5))), (ratio, inverse))
    check("Gaussian generators do not divide each other", (False, False),
          tuple(integral_gaussian(q) for q in (ratio, inverse)))
    check("Gaussian factor norm", 1, ratio[0] ** 2 + ratio[1] ** 2)
    # Each generator has norm 5, so its square cannot divide an element of norm 5.
    check("Gaussian principal ideal valuations at plus and minus", (1, -1),
          tuple(gaussian_valuation(plus, p) - gaussian_valuation(minus, p)
                for p in (plus, minus)))
    check("Gaussian factor fails the standard lattice on generator 1", False,
          integral_gaussian(ratio))

    eta = Fraction(1, 3)
    for source_exponent, shift, expected_value in ((0, 0, eta), (1, -1, Fraction(1))):
        model = LocalComparison(source_print=source_exponent, s=shift)
        expected_integrality = expected_value == 1
        check(f"source inclusion at shift {shift}", True,
              integral(power(model.source_print + shift - model.source_native)))
        check(f"source inclusion at shift {shift - 1}", False,
              integral(power(model.source_print + shift - 1 - model.source_native)))
        check(f"local certificate for exponent {source_exponent}", expected_integrality,
              model.a + model.s + model.t <= model.b + valuation(eta))
        printed_value = eta * model.printed_value()
        check(f"pairing value for exponent {source_exponent}", expected_value, printed_value)
        check(f"local integrality for exponent {source_exponent}", expected_integrality, integral(printed_value))


if __name__ == "__main__":
    main()
