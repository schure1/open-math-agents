"""Rule out seven cross-distance values for two rhombi at angles other than 0 and 60 degrees."""
from collections import Counter
from fractions import Fraction
from functools import cache
from importlib import import_module
from itertools import combinations
from math import gcd, lcm

poly = import_module("erdos-132-parallel-interiors")
add, sub, mul, scale = poly.add, poly.sub, poly.mul, poly.scale
primitive, trim = poly.primitive, poly.trim
pgcd = cache(poly.polynomial_gcd)

# u = tan(theta/2)/sqrt(3). The rational rotation has cosine C/S.
S = (1, 0, 3)
C = (1, 0, -3)
A = ((1, 0), (-1, 0), (0, 1), (0, -1))


def quotient(p, q):
    """Divide exactly over Q and return the primitive polynomial with the same roots."""
    remainder = tuple(map(Fraction, p))
    coefficients = [0] * max(0, len(p) - len(q) + 1)
    while len(remainder) >= len(q):
        degree = len(remainder) - len(q)
        coefficient = remainder[-1] / q[-1]
        coefficients[degree] = coefficient
        remainder = sub(remainder, (0,) * degree + scale(q, coefficient))
    assert not remainder
    denominator = lcm(*(Fraction(a).denominator for a in coefficients))
    return primitive(tuple(int(denominator * a) for a in coefficients))


@cache
def squarefree(p):
    derivative = tuple(i * p[i] for i in range(1, len(p)))
    return quotient(p, pgcd(p, derivative))


def offsets():
    """Physical displacement for a row (x,y,n) is (x,sqrt(3)*y)/(2*S)."""
    points = []
    for a, b in A:
        for c, d in A:
            x = sub(add(scale(C, c), (0, -6*d)), scale(S, a))
            y = sub(add((0, 2*c), scale(C, d)), scale(S, b))
            norm = add(mul(x, x), scale(mul(y, y), 3))
            points.append((x, y, norm))
    return points


def det(a, b, c, d):
    return sub(mul(a, d), mul(b, c))


def center(points, triple):
    """Use equal distances to three offsets to eliminate the two center coordinates."""
    p, q, r = (points[i] for i in triple)
    a, b, h = (sub(v, w) for v, w in zip(q, p))
    c, d, k = (sub(v, w) for v, w in zip(r, p))
    denominator = det(a, b, c, d)
    if not denominator:
        return None
    x_numerator = det(h, b, k, d)
    y_numerator = det(a, h, c, k)
    levels = [
        sub(sub(mul(denominator, norm), mul(x_numerator, x)), mul(y_numerator, y))
        for x, y, norm in points
    ]
    return denominator, x_numerator, y_numerator, levels


def possible_factors(levels, denominator):
    """Split polynomial root sets until equality of every relevant pair is decided."""
    levels = list(dict.fromkeys(levels))
    assert len(levels) >= 8, "a generic parameter family needs separate treatment"
    differences = {
        (i, j): primitive(sub(levels[i], levels[j]))
        for i in range(len(levels)) for j in range(i)
    }

    # A pair of the first eight levels must agree. Discard poles and the
    # previously handled u=0 and u=1/3 orientations from these candidate roots.
    excluded = mul(denominator, mul(S, (0, -1, 3)))
    candidates = set()
    for i in range(8):
        for j in range(i):
            factor = squarefree(differences[i, j])
            if len(factor) > 1:
                factor = quotient(factor, pgcd(factor, excluded))
                if len(factor) > 1:
                    candidates.add(factor)

    def classify(factor):
        representatives = []
        for i in range(len(levels)):
            for j in representatives:
                common = pgcd(factor, differences[i, j])
                if common == factor:
                    break
                if len(common) > 1:
                    return classify(common) | classify(quotient(factor, common))
            else:
                representatives.append(i)
                if len(representatives) > 7:
                    return set()
        return {factor}

    return {g for f in candidates for g in classify(f)}


def divide_exact(p, q):
    """Preserve the scalar in exact division in Z[u]."""
    if not p:
        return ()
    remainder = list(p)
    coefficients = [0] * (len(p) - len(q) + 1)
    while len(remainder) >= len(q):
        degree = len(remainder) - len(q)
        coefficient, residue = divmod(remainder[-1], q[-1])
        assert not residue
        coefficients[degree] = coefficient
        for i, part in enumerate(q):
            remainder[i + degree] -= coefficient * part
        while remainder and not remainder[-1]:
            remainder.pop()
    assert not remainder
    return trim(coefficients)


def signed_content(p):
    """Remove only a positive scalar so interval signs remain valid."""
    if not p:
        return ()
    content = gcd(*p)
    return tuple(c // content for c in p)


def separation_polynomials(points, ctr):
    denominator, x_numerator, y_numerator, _ = ctr
    result = set()
    for x, y, _ in points:
        dx = sub(scale(mul(denominator, x), 2), x_numerator)
        dy = sub(scale(mul(denominator, y), 6), y_numerator)
        common_denominator = mul(denominator, S)
        common = pgcd(pgcd(dx, dy), common_denominator)
        dx, dy, den = (divide_exact(v, common) for v in (dx, dy, common_denominator))
        # Cross squared distance >= 3 iff 3*dx^2 + dy^2 >= 144*den^2.
        numerator = add(scale(mul(dx, dx), 3), mul(dy, dy))
        result.add(signed_content(sub(numerator, scale(mul(den, den), 144))))
    return tuple(sorted(result))


@cache
def bounds(p, i, k):
    """Enclose 2^(k*degree) p(u) on [i/2^k, (i+1)/2^k] by termwise bounds."""
    low = high = 0
    degree = len(p) - 1
    for j, coefficient in enumerate(p):
        a, b = i**j, (i + 1)**j
        if coefficient < 0:
            a, b = b, a
        shift = (degree - j) * k
        low += (coefficient * a) << shift
        high += (coefficient * b) << shift
    return low, high


def exclude_displacements(points, ctr, factors):
    """Each physical u must lie in [0,1/sqrt(3)] and satisfy every separation test."""
    tests = separation_polynomials(points, ctr)
    depth = 0
    for factor in factors:
        pending = [(0, 0)]
        while pending:
            i, k = pending.pop()
            depth = max(depth, k)
            if 3 * i * i > 1 << (2 * k):
                continue
            if factor is not None:
                low, high = bounds(factor, i, k)
                if low > 0 or high < 0:
                    continue
            if any(bounds(test, i, k)[1] < 0 for test in tests):
                continue
            assert k < 20, (i, k, factor)
            pending.extend(((2 * i, k + 1), (2 * i + 1, k + 1)))
    return depth


def census():
    points = offsets()
    finite_cases = []
    generic_counts = Counter()
    depth = 0
    for triple in combinations(range(16), 3):
        ctr = center(points, triple)
        if ctr is None:
            continue
        denominator, _, _, levels = ctr
        count = len(set(levels))
        generic_counts[count] += 1
        if count < 8:
            depth = max(depth, exclude_displacements(points, ctr, [None]))
            continue
        factors = possible_factors(levels, denominator)
        if factors:
            depth = max(depth, exclude_displacements(points, ctr, factors))
            finite_cases.append((triple, factors))

    assert depth == 7
    assert generic_counts == {6: 8, 7: 96, 9: 80, 10: 96, 11: 24, 12: 80, 13: 8, 14: 152}
    assert len(finite_cases) == 440
    return generic_counts, finite_cases


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    _, finite_cases = census()
    frequencies = Counter(factor for _, factors in finite_cases for factor in factors)
    assert len(frequencies) == 24 and max(map(len, frequencies)) == 4
    print("560 triples, 16 identically collinear, 104 generic and 440 finite tests.")
    print("24 candidate vanishing polynomials of degree at most three. Every center fails separation.")
