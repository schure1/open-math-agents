"""Exact bisector and distance-three tests for two unit rhombi at 60 degrees."""
from collections import Counter
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import combinations
from math import gcd


vertices = [(-2, 0), (2, 0), (0, -6), (0, 6)]
rotated = [((x-y)//2, (3*x+y)//2) for x, y in vertices]
offsets = {(x-a, y-b) for x, y in rotated for a, b in vertices}
forms = sorted((6*x, 2*y, 3*x*x+y*y) for x, y in offsets)


def bisector(p, q):
    a, b, c = (i-j for i, j in zip(p, q))
    g = gcd(a, b, c)
    if a < 0 or (a == 0 and b < 0):
        g = -g
    return a//g, b//g, -c//g


def restricted(line):
    a, b, c = line
    x, y = (F(c, a), F(0)) if a else (F(0), F(c, b))
    return x, y, sorted({(i*b-j*a, i*x+j*y+k) for i, j, k in forms})


def permitted(distinct, compare):
    # Values are 48 times squared lengths. Cross chords span unit components.
    return (len(distinct) <= 7 and all(compare(v, 144) >= 0 for v in distinct)
            and all(compare(v, 192) != 0 for v in distinct)
            and sum(compare(v, 192) > 0 for v in distinct) <= 5
            and sum(compare(v, 144) > 0 and compare(v, 192) < 0 for v in distinct) <= 1)


def sign(x):
    return (x > 0) - (x < 0)


def radical_sign(p, q, rad):
    """Sign of p + q sqrt(rad) with nonnegative rational rad."""
    if not rad or not q:
        return sign(p)
    if not p or sign(p) == sign(q):
        return sign(q)
    return sign(p) * sign(p*p-q*q*rad)


def test_seven(line):
    a, b, _ = line
    x, y, levels = restricted(line)
    assert len(levels) == 7
    # Parametrize (x+b*s,y-a*s). Choose the level giving 144, then
    # its quadratic in s. Every other chord differs by an affine function.
    A = 3*b*b+a*a
    roots = admitted = 0
    for slope, intercept in levels:
        B = 6*x*b-2*y*a+slope
        C = 3*x*x+y*y+intercept-144
        rad = B*B-4*A*C
        if rad < 0:
            continue
        for branch in ([0] if not rad else [-1, 1]):
            roots += 1
            def cmp(p, q):
                return radical_sign(p[0]-q[0], p[1]-q[1], rad)
            values = [(144+h-intercept-(k-slope)*B/(2*A),
                       F((k-slope)*branch, 2*A)) for k, h in levels]
            values.sort(key=cmp_to_key(cmp))
            distinct = [v for i, v in enumerate(values) if i == 0 or cmp(v, values[i-1])]
            if permitted(distinct, lambda v, t: cmp(v, (t, 0))):
                admitted += 1
    return roots, admitted


def check():
    lines = {bisector(p, q) for p, q in combinations(forms, 2)}
    intersections = set()
    for (a, b, c), (d, e, f) in combinations(lines, 2):
        det = a*e-b*d
        if det:
            intersections.add((F(c*e-f*b, det), F(a*f-d*c, det)))
    for x, y in intersections:
        cross = {3*x*x+y*y+i*x+j*y+k for i, j, k in forms}
        assert not permitted(cross, lambda v, t: sign(v-t))
    by_count = Counter(len(restricted(line)[2]) for line in lines)
    assert len(forms) == 10 and len(lines) == 24 and len(intersections) == 89
    assert by_count == {6: 1, 7: 7, 8: 4, 9: 12}
    assert [line for line in lines if len(restricted(line)[2]) == 6] == [(1, -1, 0)]
    for line in sorted(lines):
        if len(restricted(line)[2]) == 7:
            roots, admitted = test_seven(line)
            print(line, "real roots counted by chord:", roots, "admitted:", admitted)
            assert admitted == 0
    levels = {(a+b, c) for a, b, c in forms}
    assert levels == {(-24, 36), (-24, 84), (0, 12), (0, 108), (24, 36), (24, 84)}
    u = F(19, 2)
    witness = {4*u*u+slope*u+intercept for slope, intercept in levels}
    assert len(witness) == 6 and permitted(witness, lambda v, t: sign(v-t))


def check_extensions():
    from importlib import import_module
    extension = import_module("erdos-132-parallel-interiors")
    rotated = (((-1,), (-3,)), ((1,), (3,)), ((3,), (-3,)), ((-3,), (3,)))
    palette, sites = extension.exterior_signatures((0, 1), (0, 1), rotated)
    shortest = (36, -24, 4)
    assert shortest in palette
    generic = [point for point, constraints in sites.items() if () in constraints]
    assert len(generic) == 5
    for constraints in sites.values():
        for f in constraints:
            if f:
                assert not extension.interior_roots(f, shortest, 9, 10)
    simultaneous = [group for group in combinations(generic, 4)
                    if () in extension.compatible_parameters(group, palette)]
    assert len(simultaneous) == 1
    u = F(19, 2)
    def at_sample(polynomial):
        return sum(c * u**i for i, c in enumerate(polynomial))
    sites = [(-2, 0), (2, 0), (0, -6), (0, 6)]
    sites.extend((u+x[0], u+y[0]) for x, y in rotated)
    sites.extend((at_sample(x)/24, at_sample(y)/24) for x, y in simultaneous[0])
    distances = {3*(a-c)**2 + (b-d)**2 for (a,b), (c,d) in combinations(sites, 2)}
    assert len(set(sites)) == 12 and distances == {at_sample(p) for p in palette}
    for f in extension.compatible_parameters(generic, palette):
        assert f and not extension.interior_roots(f, shortest, 9, 10)
    print("Five possible exterior sites throughout the interval. Four coexist and five cannot.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    check()
    check_extensions()
