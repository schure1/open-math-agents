"""Exact four-cross-distance test for two Eisenstein-rational congruent rhombi."""

from collections import Counter
from fractions import Fraction
from functools import cache
from importlib import import_module
from itertools import combinations
from math import isqrt

geom = import_module("erdos-132-rotated-rhombi")


@cache
def divisors(n):
    positive = set()
    for k in range(1, isqrt(n) + 1):
        if n % k == 0:
            positive.update((k, n // k))
    return positive


@cache
def value(poly, u):
    result = 0
    for coefficient in reversed(poly):
        result = u * result + coefficient
    return result


@cache
def rational_roots(poly):
    assert poly
    if poly[0] == 0:
        return rational_roots(poly[1:]) | {Fraction(0)}
    candidates = {Fraction(a, b) for a in divisors(abs(poly[0]))
                  for b in divisors(abs(poly[-1])) if 3*a*a <= b*b}
    return {u for u in candidates if value(poly, u) == 0}


def census():
    points = geom.offsets()
    generic = Counter()
    four = set()
    for u, count in [(Fraction(0), 9), (Fraction(1,3), 10)]:
        assert len({(value(x,u),value(y,u)) for x,y,_ in points}) == count
    for triple in combinations(range(len(points)), 3):
        data = geom.center(points, triple)
        if data is None:
            continue
        den, xnum, ynum, levels = data
        levels = list(dict.fromkeys(levels))
        generic[len(levels)] += 1
        assert len(levels) > 4
        candidates = set()
        for a, b in combinations(levels[:5], 2):
            candidates.update(rational_roots(geom.primitive(geom.sub(a, b))))
        for u in candidates:
            d = value(den, u)
            if not d or len({value(level, u) for level in levels}) > 4:
                continue
            s = value(geom.S, u)
            # Coordinates (x,z) stand for (x,sqrt(3)*z) in the Euclidean plane.
            x, z = value(xnum, u)/(4*d*s), value(ynum, u)/(12*d*s)
            chords = frozenset((x-value(px,u)/(2*s))**2 + 3*(z-value(py,u)/(2*s))**2
                               for px, py, _ in points)
            assert len(chords) <= 4
            four.add((u, x, z, chords))
    assert generic == {6: 8, 7: 96, 9: 80, 10: 96, 11: 24, 12: 80, 13: 8, 14: 152}
    return four


def check_placements(rows):
    expected = {
        (Fraction(0), frozenset((0, 1, 3))): 1,
        (Fraction(0), frozenset((0, 1, 3, 4))): 2,
        (Fraction(0), frozenset(Fraction(a,3) for a in (1, 4, 7, 13))): 4,
        (Fraction(0), frozenset(Fraction(a,3) for a in (1, 4, 7, 16))): 2,
        (Fraction(1,3), frozenset((0, 1, 3, 4))): 4,
        (Fraction(1,3), frozenset(Fraction(a,3) for a in (1, 4, 7, 13))): 4,
        (Fraction(1,3), frozenset(Fraction(a,3) for a in (1, 4, 7))): 2,
        (Fraction(1,3), frozenset(Fraction(a,4) for a in (1, 3, 7, 9))): 1,
    }
    assert Counter((u,chords) for u,_,_,chords in rows) == expected
    for _,_,_,chords in rows:
        # In lowest terms, negative valuations at both 2 and 3 require a
        # denominator divisible by six. Every placement violates that condition.
        assert any(not d or d.denominator % 6 for d in chords)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    possible = census()
    check_placements(possible)
    print("544 nonzero triple-center formulas; 20 four-or-fewer-label placements.")
    print("Angles 0 and 60 degrees account for 9 and 11 placements. None passes both valuations.")
