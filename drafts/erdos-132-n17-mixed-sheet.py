"""Exclude parameter intervals on mixed shortest-triangle sheets."""

import argparse
from collections import Counter
from fractions import Fraction
from functools import cache, partial
from itertools import combinations, combinations_with_replacement, product
from math import comb
from pathlib import Path
import runpy


polynomials = runpy.run_path(str(Path(__file__).with_name("erdos-132-n17-lower-mixed.py")))
poly_add, poly_mul, poly_scale, poly_evaluate, poly_divide, poly_gcd = (
    polynomials[name] for name in ("add", "mul", "scale", "evaluate", "divide", "gcd"))

# A Laurent term (k,a,b) represents (a+b*zeta) * z^k, with zeta=e^(i*pi/3).
# Thus zeta^2=zeta-1 and conjugation sends zeta to 1-zeta and z to z^-1.
ZERO = ()
ONE = ((0, 1, 0),)
ZETA = ((0, 0, 1),)
SHORT_TURNS = ((1, 1, 0), (-1, 1, 0), (-1, 0, 1), (1, 1, -1))
TURNS = SHORT_TURNS + ((0, -1, 1), (0, 0, -1))


def add(*words):
    coefficients = {}
    for word in words:
        for k, a, b in word:
            old_a, old_b = coefficients.get(k, (0, 0))
            coefficients[k] = old_a + a, old_b + b
    return tuple((k, a, b) for k, (a, b) in sorted(coefficients.items()) if a or b)


def scale(factor, word):
    return tuple((k, factor * a, factor * b) for k, a, b in word) if factor else ZERO


def sub(left, right):
    return add(left, scale(-1, right))


def rotate(word, turn):
    shift, c, d = turn
    return tuple((k + shift, a * c - b * d, a * d + b * c + b * d) for k, a, b in word)


@cache
def multiply(left, right):
    return add(*(rotate(left, term) for term in right))


@cache
def squared_norm(word):
    conjugate = tuple((-k, a + b, -b) for k, a, b in reversed(word))
    return multiply(word, conjugate)


Z = ((1, 1, 0),)
U = squared_norm(add(ONE, Z))
T = squared_norm(add(ZETA, Z))
SHORT_LABELS = (ONE, U, T, add(U, T), add(ONE, scale(2, U)))
GAMMA = add(multiply(sub(U, ONE), sub(T, ONE)), ONE)
FAMILIES = {
    1: SHORT_LABELS,
    2: SHORT_LABELS[:-1] + (add(ONE, scale(2, T)),),
    3: SHORT_LABELS[:3] + (multiply(sub(U, ONE), sub(U, ONE)), GAMMA),
    4: SHORT_LABELS[:3] + (multiply(sub(T, ONE), sub(T, ONE)), GAMMA),
}
LONG_FLOOR = scale(9, ONE)
DENOMINATOR = (1, 0, 3)
LOWER_BOUNDARY = (-1, 6, 3)
UPPER_BOUNDARY = (1, -3)
CRITICAL = (-1, 4, 1)
CRITICAL_WINDOW = Fraction(2360679, 10**7), Fraction(2360680, 10**7)
ANGLE_40 = (1, -3, -9, 3)
ANGLE_45 = (1, 0, -18, 0, 9)
ANGLE_SEVENTH_TURN = (7, 0, -105, 0, 189, 0, -27)
LONG_COLLISION = (5, -6, -117, -36, 171, -54, -27)
CRITICAL_FACTORS = {
    1: (CRITICAL,),
    2: (),
    3: (ANGLE_40, ANGLE_SEVENTH_TURN),
    4: (LONG_COLLISION, ANGLE_40, ANGLE_45),
}


@cache
def denominator_power(exponent):
    return poly_mul(DENOMINATOR, denominator_power(exponent - 1)) if exponent else (1,)


@cache
def z_numerator_power(exponent):
    if not exponent:
        return (1,), ()
    a, b = z_numerator_power(abs(exponent) - 1)
    c, d = (1, -2, -3), (0, 4)
    ac, bd = poly_mul(a, c), poly_mul(b, d)
    real = poly_add(ac, poly_scale(-1, bd))
    imaginary = poly_add(poly_mul(a, d), poly_mul(b, c), bd)
    return (real, imaginary) if exponent > 0 else (poly_add(real, imaginary), poly_scale(-1, imaginary))


@cache
def numerator(word):
    """Return P,m with the real Laurent value equal to P(q)/(1+3q^2)^m."""
    assert word
    degree = max(abs(k) for k, _, _ in word)
    real, imaginary = (), ()
    for k, a, b in word:
        c, d = z_numerator_power(k)
        denominator = denominator_power(degree - abs(k))
        real = poly_add(real, poly_mul(denominator, poly_add(poly_scale(a, c), poly_scale(-b, d))))
        imaginary = poly_add(imaginary, poly_mul(denominator,
                              poly_add(poly_scale(a + b, d), poly_scale(b, c))))
    assert not imaginary
    return real, degree


def polynomial_range(poly, midpoint, radius):
    """Enclose a polynomial by its shifted monomials on [-radius,radius]."""
    low = high = poly_evaluate(poly, midpoint)
    for power in range(1, len(poly)):
        coefficient = sum(comb(j, power) * poly[j] * midpoint**(j - power)
                          for j in range(power, len(poly)))
        endpoint = coefficient * radius**power
        if power % 2:
            low -= abs(endpoint)
            high += abs(endpoint)
        else:
            low += min(0, endpoint)
            high += max(0, endpoint)
    return low, high


def refine_root(factor, low, high):
    midpoint = (low + high) / 2
    value = poly_evaluate(factor, midpoint)
    if not value:
        return midpoint, midpoint
    if value * poly_evaluate(factor, low) > 0:
        return midpoint, high
    return low, midpoint


@cache
def sign_at_root(poly, factor, low, high):
    """Read a polynomial sign at the unique isolated root of factor."""
    residual = poly_divide(poly, factor)[1]
    if not residual:
        return 0
    common = poly_gcd(residual, factor)
    if poly_evaluate(common, low) * poly_evaluate(common, high) < 0:
        return 0
    for _ in range(64):
        left, right = polynomial_range(residual, (low + high) / 2, (high - low) / 2)
        if left > 0 or right < 0 or low == high:
            return (left > 0) - (right < 0)
        low, high = refine_root(factor, low, high)
    raise AssertionError("unresolved comparison at isolated root")


@cache
def remove_factors(poly, critical_factor):
    """Remove factors whose sign is known from the parameter side conditions."""
    critical_power = 0
    for factor in (LOWER_BOUNDARY, UPPER_BOUNDARY, critical_factor):
        while poly:
            quotient, remainder = poly_divide(poly, factor)
            if remainder:
                break
            poly = quotient
            critical_power += factor == critical_factor
    return poly, critical_power


@cache
def circumradius_defect(radius, a, b, c):
    pair_products = add(multiply(a, b), multiply(a, c), multiply(b, c))
    squares = add(multiply(a, a), multiply(b, b), multiply(c, c))
    heron = sub(scale(2, pair_products), squares)
    return sub(multiply(multiply(a, b), c), multiply(radius, heron))


def check_interval(low, high, critical_side=None, family=1, critical_factor=CRITICAL,
                   required_longs=None, adjacent=False, free_sixth=False, surplus_test=None):
    midpoint, radius = (low + high) / 2, (high - low) / 2
    ordering_point = midpoint
    if critical_side in (-1, 1):
        ordering_point = low if poly_evaluate(critical_factor, low) * critical_side > 0 else high
    short_labels = FAMILIES[family]
    if required_longs is None:
        required_longs = scale(3, T), scale(4, U)

    @cache
    def sign(word):
        if not word:
            return 0
        poly, _ = numerator(word)
        if critical_side == 0:
            return sign_at_root(poly, critical_factor, low, high)
        residual, critical_power = remove_factors(poly, critical_factor)
        if critical_power and critical_side is None:
            residual = poly
        left, right = polynomial_range(residual, midpoint, radius)
        orientation = critical_side**critical_power if critical_side is not None else 1
        return orientation * (1 if left > 0 else -1 if right < 0 else 0)

    if free_sixth and any(sign(sub(a, b)) == 0 for a, b in combinations(short_labels, 2)):
        return False, [], Counter(), Counter()

    @cache
    def ordering_value(word):
        poly, degree = numerator(word)
        return poly_evaluate(poly, ordering_point) / (1 + 3 * ordering_point**2)**degree

    @cache
    def radii_have_witnesses(labels):
        # Try the labels with fewer witnesses first.
        for index in (2, 3, 4, 5, 1, 6, 0):
            if not any(sign(circumradius_defect(labels[index], *sides)) == 0
                       for sides in combinations_with_replacement(labels, 3)):
                return False
        return True

    @cache
    def below_long_range(square):
        if not (adjacent or free_sixth):
            return sign(sub(square, LONG_FLOOR)) < 0
        # The adjacent case assumes d6 >= (1 + sqrt(t))^2, t=d3.
        delta = sub(sub(square, ONE), T)
        return sign(delta) < 0 or sign(sub(multiply(delta, delta), scale(4, T))) < 0

    def exclusion(squares):
        long = []
        below = []
        for square in squares:
            if any(sign(sub(square, label)) == 0 for label in short_labels):
                continue
            if free_sixth:
                if sign(sub(square, scale(4, ONE))) < 0 or square == scale(4, ONE):
                    return "forbidden distance"
                if below_long_range(square):
                    if any(sign(sub(square, earlier)) for earlier in below):
                        return "two free short labels"
                    below.append(square)
            elif below_long_range(square):
                return "forbidden distance"
            long.append(square)
        ordered = []
        for square in sorted(long, key=lambda square: (ordering_value(square), square)):
            if not ordered or sign(sub(square, ordered[-1])) > 0:
                ordered.append(square)
        if len(ordered) >= 4:
            return "four long labels"
        if len(ordered) == 3:
            if free_sixth:
                delta = sub(sub(ordered[0], ONE), T)
                if sign(delta) > 0 and sign(sub(multiply(delta, delta), scale(4, T))) > 0:
                    return "three upper labels"
            if adjacent and (ordered[0] == LONG_FLOOR or sign(sub(ordered[0], LONG_FLOOR)) > 0):
                return "three long labels at least nine"
            gap = add(ordered[1], ONE, scale(-1, ordered[2]))
            if not gap or sign(gap) > 0 or (critical_side == 0 and sign(gap) == 0):
                return "diameter bound"
            if (family != 1 or free_sixth) and not radii_have_witnesses(short_labels + tuple(ordered)):
                return "required circumradius"
        return None

    # The mathematical domain has LOWER_BOUNDARY>0 and UPPER_BOUNDARY>0.
    # When a critical side is specified, CRITICAL has the specified sign there.
    assert 0 < low <= high <= Fraction(1, 3)
    assert all(squared_norm((turn,)) == ONE for turn in TURNS)
    assert [squared_norm(add(ONE, (turn,))) for turn in TURNS] == [U, U, T, T, ONE, ONE]
    layer = {frozenset((ZERO, ONE, ZETA))}
    widths = []
    cuts = Counter()
    exceptional_surpluses = Counter()
    for size in range(3, 18):
        if not layer:
            break
        widths.append(len(layer))
        extensions = set()
        for points in sorted(map(sorted, layer)):
            distances = [squared_norm(sub(a, b)) for a, b in combinations(points, 2)]
            units = sum(sign(sub(square, ONE)) == 0 for square in distances)
            if units > size:
                if surplus_test and surplus_test(points, distances, short_labels):
                    cuts["exterior cap", size] += 1
                    continue
                if critical_side != 0:
                    return False, widths, cuts, exceptional_surpluses
                # All unit-surplus templates at the exceptional point must
                # supply these two distinct long ratios.
                for ratio in required_longs:
                    assert sign(sub(ratio, LONG_FLOOR)) > 0
                    assert any(sign(sub(square, ratio)) == 0 for square in distances)
                exceptional_surpluses[size, units] += 1
            if size == 17:
                continue
            candidates = set()
            for endpoint in points:
                predecessor = next(point for point in points if squared_norm(sub(endpoint, point)) == ONE)
                incoming = sub(endpoint, predecessor)
                candidates.update(add(endpoint, rotate(incoming, turn)) for turn in TURNS)
            point_set = frozenset(points)
            for vertex in sorted(candidates - point_set):
                squares = set(distances) | {squared_norm(sub(vertex, point)) for point in points}
                reason = exclusion(squares)
                if reason is None:
                    extensions.add(point_set | {vertex})
                elif reason in ("diameter bound", "required circumradius"):
                    cuts[reason, size + 1] += 1
        layer = extensions
    return not exceptional_surpluses, widths, cuts, exceptional_surpluses


def cover(low, high, depth, family=1, adjacent=False):
    pending = [(low, high, 0)]
    certified = []
    unresolved = []
    punctures = []
    all_cuts = Counter()
    while pending:
        a, b, level = pending.pop()
        proven, widths, cuts, _ = check_interval(a, b, family=family, adjacent=adjacent)
        all_cuts.update(cuts)
        if proven:
            certified.append((a, b, widths))
        elif level == depth:
            for factor in CRITICAL_FACTORS[family]:
                if poly_evaluate(factor, a) * poly_evaluate(factor, b) >= 0:
                    continue
                derivative = tuple(i * coefficient for i, coefficient in enumerate(factor) if i)
                lower, upper = polynomial_range(derivative, (a + b) / 2, (b - a) / 2)
                if lower <= 0 <= upper:
                    continue
                left, _, left_cuts, _ = check_interval(a, b, -1, family, factor, adjacent=adjacent)
                right, _, right_cuts, _ = check_interval(a, b, 1, family, factor, adjacent=adjacent)
                all_cuts.update(left_cuts)
                all_cuts.update(right_cuts)
                if left and right:
                    punctures.append((a, b, factor))
                    break
            else:
                unresolved.append((a, b))
        else:
            midpoint = (a + b) / 2
            pending.extend(((midpoint, b, level + 1), (a, midpoint, level + 1)))
    return certified, unresolved, punctures, all_cuts


def check_exceptional_example():
    """Replay a surplus configuration at the point omitted by the certificate."""
    def equal_at_root(left, right):
        difference = sub(left, right)
        return not difference or not poly_divide(numerator(difference)[0], CRITICAL)[1]

    negative_turn = ((-1, 0, -1),)
    negative_anchor = scale(-1, ZETA)
    points = (ZERO, ONE, ZETA, negative_turn, add(negative_anchor, negative_turn),
              add(negative_anchor, scale(2, negative_turn)),
              add(negative_anchor, ((-1, 1, -2),)))
    distances = [squared_norm(sub(a, b)) for a, b in combinations(points, 2)]
    known = SHORT_LABELS + (scale(3, T), scale(4, U))
    assert all(any(equal_at_root(square, label) for label in known) for square in distances)
    assert all(any(equal_at_root(square, label) for square in distances) for label in known)
    assert sum(equal_at_root(square, ONE) for square in distances) == 8
    assert equal_at_root(scale(4, U), add(scale(2, U), scale(2, T), scale(-1, ONE)))
    assert equal_at_root(sub(T, U), ((0, Fraction(1, 2), 0),))


def check_exceptional_catalogue():
    low, high = CRITICAL_WINDOW
    assert poly_evaluate(CRITICAL, low) < 0 < poly_evaluate(CRITICAL, high)
    _, widths, cuts, surpluses = check_interval(low, high, 0)
    assert surpluses == {(7, 8): 6}
    return widths, cuts


def critical_product(*factors, modulus=CRITICAL):
    """Multiply in Q[q] modulo the polynomial isolating the parameter."""
    result = (1,)
    for factor in factors:
        result = poly_divide(poly_mul(result, factor), modulus)[1]
    return result


@cache
def critical_inverse(element, modulus=CRITICAL):
    """Find a reciprocal modulo the parameter polynomial by Euclidean division."""
    upper, lower = modulus, element
    previous, current = (), (1,)
    while lower:
        quotient, remainder = poly_divide(upper, lower)
        upper, lower = lower, remainder
        previous, current = current, poly_add(previous, poly_scale(-1, poly_mul(quotient, current)))
    assert len(upper) == 1
    return poly_divide(poly_scale(Fraction(1) / upper[0], previous), modulus)[1]


def critical_value(word, modulus=CRITICAL):
    poly, degree = numerator(word)
    denominator = poly_divide(denominator_power(degree), modulus)[1]
    return critical_product(poly, critical_inverse(denominator, modulus), modulus=modulus)


def coprime_nonzero(poly, modulus):
    """A nonzero comparison needs to stay nonzero at roots of the modulus."""
    if not poly:
        return False
    assert len(poly_gcd(poly, modulus)) == 1
    return True


def radius_candidates(radius, known, modulus=CRITICAL):
    """Return monic polynomials for the unknown square in a chord triangle."""
    multiply = partial(critical_product, modulus=modulus)
    for a, b, c in combinations_with_replacement(known, 3):
        heron = poly_add(poly_scale(2, poly_add(multiply(a, b), multiply(b, c), multiply(c, a))),
                         poly_scale(-1, poly_add(multiply(a, a), multiply(b, b), multiply(c, c))))
        defect = poly_add(multiply(a, b, c), poly_scale(-1, multiply(radius, heron)))
        assert coprime_nonzero(defect, modulus)

    reciprocal = critical_inverse(radius, modulus)
    candidates = set()
    for a, b in combinations_with_replacement(known, 2):
        difference = poly_add(a, poly_scale(-1, b))
        candidates.add((multiply(difference, difference),
                        poly_add(multiply(a, b, reciprocal), poly_scale(-2, poly_add(a, b))), (1,)))
    for a in known:
        candidates.add((multiply(radius, a), poly_scale(-4, radius), (1,)))
    candidates.add((poly_scale(-3, radius), (1,)))
    return candidates


def common_polynomial(first, second, modulus=CRITICAL):
    """Return the monic common factor of two monic polynomials of degree one or two."""
    if first == second:
        return first
    if len(first) > len(second):
        first, second = second, first
    if len(first) == 2:
        linear, other = first, second
    else:
        slope = poly_add(first[1], poly_scale(-1, second[1]))
        constant = poly_add(first[0], poly_scale(-1, second[0]))
        if not slope:
            assert coprime_nonzero(constant, modulus)
            return None
        linear, other = (critical_product(constant, critical_inverse(slope, modulus), modulus=modulus), (1,)), first
    root = poly_scale(-1, linear[0])
    value = ()
    for coefficient in reversed(other):
        value = poly_add(critical_product(value, root, modulus=modulus), coefficient)
    return None if coprime_nonzero(value, modulus) else linear


def common_radius_polynomials(known, first_radius, second_radius, modulus=CRITICAL):
    values = tuple(critical_value(word, modulus) for word in known)
    first = radius_candidates(values[first_radius], values, modulus)
    second = radius_candidates(values[second_radius], values, modulus)
    assert len(first) == len(second) == 36
    return {factor for a, b in product(first, second)
            if (factor := common_polynomial(a, b, modulus)) is not None}


def check_exceptional_radii():
    known = SHORT_LABELS + (scale(3, T), scale(4, U))
    assert common_radius_polynomials(known, 1, 3) == {((), (1,))}


def fourth_long_squares():
    """Three long chords of a seven-vertex template in the fourth family."""
    point = add(ZETA, ((-1, -1, 1), (-2, -1, 0)))
    first = add(point, ((-3, -1, 0),))
    second = add(point, ((-3, 0, -1),))
    return squared_norm(second), squared_norm(first), squared_norm(sub(ONE, first))


def check_doubled_diameter(known, factor, low, high):
    """Enclose the eight squared labels when the last is twice the seventh."""
    for _ in range(26):
        low, high = refine_root(factor, low, high)
    midpoint, radius = (low + high) / 2, (high - low) / 2

    def value_bounds(word):
        poly, degree = numerator(word)
        left, right = polynomial_range(poly, midpoint, radius)
        assert left > 0
        return left / (1 + 3*high**2)**degree, right / (1 + 3*low**2)**degree

    long_low, long_high = value_bounds(known[-1])
    bounds = sorted((a / (2*long_high), b / (2*long_low)) for a, b in map(value_bounds, known[:-1]))
    precision = 10**10
    box = [(Fraction((a*precision) // 1, precision), Fraction(-((-b*precision) // 1), precision))
           for a, b in bounds]
    box.extend(((Fraction(1, 2), Fraction(1, 2)), (Fraction(1), Fraction(1))))
    assert all(b < c for (_, b), (c, _) in zip(box, box[1:]))
    real_boxes = runpy.run_path(str(Path(__file__).with_name("erdos-132-n17-real-boxes.py")))
    survivor, evidence = real_boxes["check_box"](box, graph_limit=14)
    assert survivor is None
    assert evidence == {"shortest-triangle continuation has too few compatible profiles": 1}
    return box


def check_fourth_exception(low, high, factor, adjacent=False):
    first, second, third = fourth_long_squares()
    if factor == LONG_COLLISION:
        assert sign_at_root(numerator(sub(second, third))[0], factor, low, high) == 0
        longs, radii = (first, second), (2, 3)
    else:
        assert factor == ANGLE_45
        assert sign_at_root(numerator(sub(first, second))[0], factor, low, high) == 0
        longs, radii = (third, first), (3, 4)
    _, widths, _, surpluses = check_interval(low, high, 0, 4, factor, longs, adjacent)
    assert surpluses == {(7, 8): 6}
    assert sign_at_root(numerator(sub(longs[1], longs[0]))[0], factor, low, high) > 0
    known = FAMILIES[4] + longs
    common = common_radius_polynomials(known, *radii, factor)
    zero_root = ((), (1,))
    if factor == LONG_COLLISION:
        assert common == {zero_root}
        print("Fourth-family first collision:", widths, "only zero remains for the last label")
    else:
        doubled = poly_scale(-2, critical_value(longs[1], factor))
        assert common == {zero_root, (doubled, (1,))}
        if adjacent:
            assert all(sign_at_root(numerator(sub(label, LONG_FLOOR))[0], factor, low, high) > 0
                       for label in longs)
            print("Fourth-family 45-degree case:", widths, "the missing d6 < 9 cannot be the doubled long label")
        else:
            box = check_doubled_diameter(known, factor, low, high)
            print("Fourth-family 45-degree case:", widths, "the doubled label box is excluded", box)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--family", type=int, choices=FAMILIES, default=1)
    parser.add_argument("--low", type=Fraction, default=Fraction(3, 20))
    parser.add_argument("--high", type=Fraction, default=Fraction(1, 3))
    parser.add_argument("--depth", type=int, default=8)
    parser.add_argument("--expected-omitted", type=int, default=0,
                        help="require exactly this many omitted isolated parameters")
    args = parser.parse_args()
    assert 0 < args.low <= args.high and args.depth >= 0
    certified, unresolved, punctures, cuts = cover(args.low, args.high, args.depth, args.family)
    print("Continuation family:", args.family)
    print("Rational parameter hull, restricted to 2/sqrt(3)-1 < q < 1/3:", args.low, args.high)
    print("Certified, punctured, and unresolved leaves:", len(certified), len(punctures), len(unresolved))
    print("Certified hull length:", sum(b - a for a, b, _ in certified + punctures))
    print("Cuts by reason and extension size:", dict(sorted(cuts.items())))
    print("Unresolved intervals:", unresolved)
    omitted = punctures
    if punctures and args.family == 1:
        print("Leaf treated separately at sqrt(5)-2:", [(a, b) for a, b, _ in punctures])
        check_exceptional_example()
        print("Exceptional example: seven vertices, eight unit edges, only two long labels")
        widths, cuts = check_exceptional_catalogue()
        print("Exceptional catalogue widths:", widths)
        print("Exceptional cuts:", dict(sorted(cuts.items())))
        check_exceptional_radii()
        print("Exceptional radii u and u+t: 36 polynomials each, only common root is zero")
        omitted = []
    elif args.family == 4:
        omitted = []
        for low, high, factor in punctures:
            if factor == ANGLE_40:
                difference, _ = numerator(sub(FAMILIES[4][3], GAMMA))
                assert not poly_divide(difference, factor)[1]
                omitted.append((low, high, factor))
            else:
                check_fourth_exception(low, high, factor)
    print("Omitted single roots by isolating interval and polynomial coefficients:", omitted)
    assert not unresolved
    assert len(omitted) == args.expected_omitted


if __name__ == "__main__":
    main()
