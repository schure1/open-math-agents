"""Bound exterior sites for two parallel shortest-edge rhombi by polynomial gcds.

Coordinates (x,y) represent (x/4, y/(4*sqrt(3))). Polynomials in the
center parameter are stored in ascending degree order with integer coefficients.
"""
from fractions import Fraction
from itertools import combinations, product
from math import gcd, isqrt


def trim(coeffs):
    coeffs = list(coeffs)
    while coeffs and coeffs[-1] == 0:
        coeffs.pop()
    return tuple(coeffs)


def add(p, q):
    result = list(p) + [0] * max(0, len(q) - len(p))
    for i, value in enumerate(q):
        result[i] += value
    return trim(result)


def scale(p, k):
    return trim(k * coefficient for coefficient in p)


def sub(p, q):
    return add(p, scale(q, -1))


def mul(p, q):
    if not p or not q:
        return ()
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return trim(out)


def primitive(p):
    if not p:
        return ()
    content = gcd(*p)
    if p[-1] < 0:
        content = -content
    return tuple(c // content for c in p)


def polynomial_gcd(p, q):
    """Primitive gcd over Q via degree-decreasing pseudo-remainders."""
    p, q = primitive(p), primitive(q)
    while q:
        if len(q) == 1:
            return (1,)
        while len(p) >= len(q):
            p = primitive(sub(scale(p, q[-1]), (0,) * (len(p)-len(q)) + scale(q, p[-1])))
        p, q = q, p
    return p


def dist48(point, anchor):
    dx, dy = (sub(a, b) for a, b in zip(point, anchor))
    return add(scale(mul(dx, dx), 3), mul(dy, dy))


def exterior_signatures(dx, dy, second_rhombus=None):
    unit = (((-2,), ()), ((2,), ()), ((), (-6,)), ((), (6,)))
    if second_rhombus is None:
        second_rhombus = unit
    shifted = [(add(x, dx), add(y, dy)) for x, y in second_rhombus]
    palette = sorted({(48,), (144,)} | {dist48(u, v) for u in unit for v in shifted})
    assert len(palette) == 8
    survivors = {}
    for left, right, bottom, top in product(palette, repeat=4):
        # (24*x,24*y) are differences of the chosen scaled squared distances.
        point = sub(left, right), sub(bottom, top)
        first = sub(dist48(point, ((-48,), ())), scale(left, 576))
        # The sums of the two horizontal and two vertical distances differ by 48.
        constraint = polynomial_gcd(first, add(sub(add(left, right), add(bottom, top)), (48,)))
        if len(constraint) == 1:
            continue
        factors = {constraint}
        for x, y in shifted:
            value = dist48(point, (scale(x, 24), scale(y, 24)))
            equations = [sub(value, scale(label, 576)) for label in palette]
            factors = {g for f in factors for equation in equations
                       if len(g := polynomial_gcd(f, equation)) != 1}
            if not factors:
                break
        if factors:
            survivors.setdefault(point, set()).update(factors)
    return palette, survivors


def irreducible_real_factors(p):
    """Distinct primitive rational factors that have a real root."""
    if len(p) == 2:
        return {p}
    assert len(p) == 3
    c, b, a = p
    discriminant = b*b - 4*a*c
    if discriminant < 0:
        return set()
    k = isqrt(discriminant)
    if k*k == discriminant:
        return {primitive((b+k, 2*a)), primitive((b-k, 2*a))}
    return {p}


def root_intervals(factor):
    if len(factor) == 2:
        root = Fraction(-factor[0], factor[1])
        return [(root, root)]
    c, b, a = factor
    denominator = 10**12
    k = isqrt((b*b - 4*a*c) * denominator**2)
    center = -b * denominator
    width = 2*a*denominator
    return [(Fraction(center-k-1, width), Fraction(center-k, width)),
            (Fraction(center+k, width), Fraction(center+k+1, width))]


def interior_roots(constraint, shortest, low, high):
    roots = set()
    for factor in irreducible_real_factors(constraint):
        for index, (lo, hi) in enumerate(root_intervals(factor)):
            if hi <= low or lo >= high:
                continue
            assert 0 < low <= lo <= hi <= high
            if any(polynomial_gcd(factor, sub(shortest, (v,))) == factor for v in (144, 192)):
                continue
            # On the positive parameter range, each monomial increases.
            lower = sum(c * (lo if c >= 0 else hi)**i for i, c in enumerate(shortest))
            upper = sum(c * (hi if c >= 0 else lo)**i for i, c in enumerate(shortest))
            if upper < 144 or 192 < lower:
                continue
            assert 144 < lower <= upper < 192
            roots.add((factor, index))
    return roots


def compatible_parameters(sites, palette):
    factors = {()}
    for p, q in combinations(sites, 2):
        distance = dist48(p, q)
        equations = [sub(distance, scale(value, 576)) for value in palette]
        factors = {g for f in factors for equation in equations
                   if len(g := polynomial_gcd(f, equation)) != 1}
    return factors


def check_direction(name, dx, dy, sample, low, high):
    palette, sites = exterior_signatures(dx, dy)
    cross = [p for p in palette if len(p) > 1]
    assert len(cross) == 6
    shortest = min(cross, key=lambda p: sum(c * sample**i for i, c in enumerate(p)))
    generic = {point for point, constraints in sites.items() if () in constraints}
    assert len(generic) == 4
    special = {}
    for point, constraints in sites.items():
        for f in constraints:
            if f:
                for root in interior_roots(f, shortest, low, high):
                    special.setdefault(root, set()).add(point)

    # Every other center has just the four generic candidates. Test triples
    # among them to identify any exceptional value allowing three extra sites.
    for triple in combinations(generic, 3):
        for f in compatible_parameters(triple, palette):
            assert f
            for root in interior_roots(f, shortest, low, high):
                special.setdefault(root, set())
    if name != "oblique":
        assert not special
        print(f"{name}: at most two exterior sites throughout the open range")
        return
    factor = (24, -12, 1)
    assert set(special) == {(factor, 1)}
    candidates = sorted(generic | special[(factor, 1)])
    assert len(candidates) == 6
    edges = {(i, j) for i, j in combinations(range(len(candidates)), 2)
             if any(polynomial_gcd(factor, f) == factor
                    for f in compatible_parameters([candidates[i], candidates[j]], palette))}
    def clique(indices):
        return all(pair in edges for pair in combinations(indices, 2))
    assert not any(clique(group) for group in combinations(range(6), 4))
    # The three sites are expressed as (24*x, 24*y) polynomials in u.
    witness = [((48, 24), (0, -24)), ((0, 24), (144, -24)), ((-48, 24), (0, -24))]
    assert clique(sorted(candidates.index(p) for p in witness))
    rhombus = [((-48,), ()), ((48,), ()), ((), (-144,)), ((), (144,))]
    translated = [(add(x, (0, 24)), add(y, (0, 24))) for x, y in rhombus]
    assert all(polynomial_gcd(factor, sub(a, b)) != factor for a, b in combinations(palette, 2))
    for a, b in combinations(rhombus + translated + witness, 2):
        matches = [v for v in palette if polynomial_gcd(factor, sub(dist48(a, b), scale(v, 576))) == factor]
        assert len(matches) == 1
    # At u=6+2*sqrt(3), the short cross distance t is u/2-1 = 2+sqrt(3).
    assert polynomial_gcd(factor, sub(shortest, (-48, 24))) == factor
    print("oblique: at most two exterior sites except at 6+2*sqrt(3), where three coexist")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    check_direction("horizontal", (0, 1), (), 11, 10, 12)
    check_direction("vertical", (), (0, 1), 25, 24, 26)
    check_direction("oblique", (0, 1), (0, 1), 9, 8, 10)
