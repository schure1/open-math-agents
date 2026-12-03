"""Classify small odd induced cycles of shortest edges on the d2=3*d1 face."""
from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction
from functools import cache
from importlib import import_module
from itertools import combinations, product


def quotient_monic(poly, divisor):
    quotient = [0] * (len(poly) - len(divisor) + 1)
    rem = list(poly)
    for i in reversed(range(len(quotient))):
        quotient[i] = rem[i + len(divisor) - 1]
        for j, v in enumerate(divisor):
            rem[i + j] -= quotient[i] * v
    assert not any(rem)
    return tuple(quotient)


@cache
def cyclotomic(n):
    poly = (-1,) + (0,) * (n - 1) + (1,)
    for d in range(1, n):
        if n % d == 0:
            poly = quotient_monic(poly, cyclotomic(d))
    return poly


def root_powers(n):
    poly = cyclotomic(n)
    row = (1,) + (0,) * (len(poly) - 2)
    result = []
    for _ in range(n):
        result.append(row)
        row = tuple(a - row[-1] * b for a, b in zip((0,) + row[:-1], poly))
    assert row == result[0]
    return result


def classify(n, fixed=None):
    assert n in (7, 8, 9, 10, 11, 12, 13, 15, 17)
    turns = [fixed] if fixed is not None else sorted({Fraction(6 - a, b)
                    for a in range(-n, n + 1) for b in range(-n, n + 1)
                    if b and abs(a) + abs(b) <= n and (n - a - b) % 2 == 0
                    and 0 < Fraction(6 - a, b) < 1})
    output = Counter()
    for angle in turns:
        s, r = angle.denominator, angle.numerator
        order = 6 * s
        powers = root_powers(order)
        one = powers[0]
        def integer(k):
            return tuple(k * a for a in one)

        @cache
        def norm(steps):
            # Squared modulus of a sum of unit steps, expressed in the power basis.
            if len(steps) == 1:
                return one
            old = norm(steps[:-1])
            last = steps[-1]
            row = list(old)
            row[0] += 1
            for direction in steps[:-1]:
                for j, add in enumerate(powers[(direction-last) % order]):
                    row[j] += add
                for j, add in enumerate(powers[(last-direction) % order]):
                    row[j] += add
            return tuple(row)

        t = norm((0, r))
        def walk(directions, total_turn, labels):
            # directions start from the first oriented edge, with actual turns unreduced.
            used = len(directions)
            if abs(order - total_turn) > (n - used + 1) * s:
                return
            for delta in (-s, -r, r, s):
                following = directions[-1] + delta
                new = directions + (following,)
                added = set(labels)
                for first in range(len(new)-1):
                    suffix = tuple((d - new[first]) % order for d in new[first:])
                    z = norm(suffix)
                    if len(new) == n and first == 0:
                        if z != integer(0):
                            break
                    elif z == integer(0) or z == integer(4):
                        break
                    elif z == one and not (len(suffix) == n-1):
                        break
                    else:
                        added.add(z)
                        if len(added) > 8:
                            break
                else:
                    if len(new) < n:
                        walk(new, total_turn + delta, added)
                    else:
                        closing = order - (total_turn + delta)
                        if closing in (-s, -r, r, s):
                            pattern = tuple(b-a for a, b in zip(new, new[1:])) + (closing,)
                            cyclic = min(pattern[i:] + pattern[:i] for i in range(n))
                            output[angle, cyclic] += 1

        walk((0,), 0, {one, integer(3), t})
        norm.cache_clear()
    return output


def exceptional_exterior(order, turns):
    """Bound completions of each fixed nonregular convex polygon."""
    axial = import_module("erdos-132-axial-five-anchors")
    I, Q = axial.I, axial.Q
    root = I["sqrt_interval"]((3*Q, 3*Q))
    step = (axial.div(root, axial.two), axial.div(axial.one, axial.two))
    if order != 12:
        regular = import_module("erdos-132-boundary-regular")
        cos_double = regular.first_turn_cosine(order // 2)
        cosine = I["sqrt_interval"](axial.div(axial.add(axial.one, cos_double), axial.two))
        step = (cosine, I["sqrt_interval"](axial.sub(axial.one, I["sq"](cosine))))
    vectors = [(axial.one, axial.zero)]
    for _ in range(order-1):
        vectors.append(I["cmul"](vectors[-1], step))
    x = axial.origin
    points = []
    direction = 0
    for dt in turns:
        points.append(x)
        x = axial.vadd(x, vectors[direction])
        direction += dt
    squares = [I["square_dist"](p, q) for p, q in combinations(points, 2)]
    known = I["groups"](squares + [(3*Q, 3*Q)])
    slots = 8 - len(known)
    assert slots >= 0 and len(points) >= 2 * slots + 2
    raw = [p for u, v in combinations(points, 2)
           for a, b in product(known, repeat=2) for p in I["circles"](u, v, a, b)]
    for u, v, w in combinations(points, 3):
        a, b = axial.vsub(v, u)
        c, d = axial.vsub(w, u)
        det = axial.sub(axial.mul(a, d), axial.mul(b, c))
        assert det[0] > 0 or det[1] < 0
        first = axial.div(axial.dot((a, b), (a, b)), axial.two)
        second = axial.div(axial.dot((c, d), (c, d)), axial.two)
        off = (axial.div(axial.sub(axial.mul(first, d), axial.mul(b, second)), det),
               axial.div(axial.sub(axial.mul(a, second), axial.mul(first, c)), det))
        raw.append(axial.vadd(u, off))
    return len(known), axial.shared_cap(points, known, raw, 17-len(points), slots=slots)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--length", type=int, choices=(7, 8, 9, 10, 11, 12, 13, 15, 17))
    length = parser.parse_args().length
    for n in ([length] if length else (7, 8, 9, 10, 11, 12, 13, 15, 17)):
        result = classify(n, fixed=Fraction(1, 2) if n == 12 else None)
        regular_angle = Fraction(6, n)
        regular = (regular_angle, (regular_angle.numerator,) * n)
        expected = Counter({regular: 1}) if n < 17 else Counter()
        if n == 8:
            expected[Fraction(1, 2), (1, 2)*4] = 2
            expected[Fraction(2, 3), (2, 2, 2, 3)*2] = 4
        if n == 10:
            expected[Fraction(1, 5), (1, 5)*5] = 2
        if n == 9:
            expected[Fraction(1, 2), (1, 1, 2)*3] = 3
        assert result == expected, result
        print("length, cyclic turn words, starting choices:", n, len(result), sum(result.values()))
    examples = ((12, (1, 1, 2)*3, (6, (6, 3))), (12, (1, 2)*4, (6, (4, 2))),
                (18, (2, 2, 2, 3)*2, (8, (0, 0))), (30, (1, 5)*5, (7, (0, 0))))
    for order, turns, expected in examples:
        result = exceptional_exterior(order, turns)
        assert result == expected
        print("number of vertices, direction order, known labels, boxes and capacity:",
              len(turns), order, *result)
