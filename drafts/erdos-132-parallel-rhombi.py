"""Classify cross-distance coincidences for parallel unit rhombi, using rationals."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd


OFFSETS = ((0, 0), (2, 0), (-2, 0), (0, 2), (0, -2), (1, 1),
           (1, -1), (-1, 1), (-1, -1))


def norm(v):
    a, b = v
    return a*a + 3*b*b


def palette(x, y):
    return {F(x*x, 16) + F(y*y, 48) + F(a*x+b*y+norm((a, b)), 4)
            for a, b in OFFSETS}


def line_counts():
    counts = Counter()
    for u, v in combinations(OFFSETS, 2):
        a, b, c = u[0]-v[0], u[1]-v[1], norm(v)-norm(u)
        g = gcd(gcd(a, b), c)
        if a < 0 or (a == 0 and b < 0):
            g = -g
        counts[a//g, b//g, c//g] += 1
    return counts


def level_three_roots(slope, offset, expected):
    """Split at equalities and stationary points to isolate every minimum of level 3."""
    # On y=slope*x+offset, each of 48 times the squared distances is A*x^2+B*x+C.
    A = 3 + slope**2
    forms = {(2*slope*offset+12*(a+b*slope), offset**2+12*(b*offset+norm((a, b))))
             for a, b in OFFSETS}
    assert len(forms) == 7
    cuts = set(expected) | {F(-b, 2*A) for b, _ in forms}
    for (b, c), (e, f) in combinations(forms, 2):
        if b != e:
            cuts.add(F(f-c, b-e))
    values = [(x, min(A*x*x+b*x+c for b, c in forms) - 144) for x in sorted(cuts)]
    assert {x for x, y in values if y == 0} == set(expected)
    # Within a gap the active quadratic is fixed and strictly monotone. At both
    # infinite ends all distances tend to infinity.
    signs = [1, *(y for _, y in values), 1]
    assert all(a*b >= 0 and (a or b) for a, b in zip(signs, signs[1:]))
    for x in expected:
        assert 4 in palette(x, slope*x+offset)


def extension_capacity(x, y):
    labels = {F(1), F(3)} | palette(x, y)
    assert len(labels) == 8
    first = ((-2, 0), (2, 0), (0, -6), (0, 6))
    anchors = first + tuple((a+x, b+y) for a, b in first)

    def square(p, q):
        return (p[0]-q[0])**2/F(16) + (p[1]-q[1])**2/F(48)

    coordinates = {2*(a-b) for a, b in product(labels, repeat=2)}
    external = [p for p in product(coordinates, repeat=2)
                if all(square(p, q) in labels for q in anchors)]
    cliques = Counter()
    for size in range(len(external)+1):
        for points in combinations(external, size):
            if all(square(p, q) in labels for p, q in combinations(points, 2)):
                cliques[size] += 1
    assert cliques == {0: 1, 1: 4, 2: 2}


def check():
    lines = line_counts()
    three = {(0, 1, 0), (1, 0, 0), (1, -1, 0), (1, 1, 0)}
    two = {(3, 1, 0), (3, -1, 0)} | {(1, b, c) for b in (-1, 1) for c in (-4, 4)}
    assert len(lines) == 22
    assert {l for l, k in lines.items() if k == 3} == three
    assert {l for l, k in lines.items() if k == 2} == two
    assert max(lines.values()) == 3
    for a, b, c in two | three:
        # Generic cross levels on a line are pairs (slope,intercept) after restriction.
        x0, y0 = (F(c, a), 0) if a else (0, F(c, b))
        classes = {(i*b-j*a, i*x0+j*y0+norm((i,j))) for i, j in OFFSETS}
        assert len(classes) == 9-lines[a, b, c]

    points = set()
    for (a, b, c), (d, e, f) in combinations(lines, 2):
        det = a*e-b*d
        if det:
            points.add((F(c*e-f*b, det), F(a*f-d*c, det)))
    assert len(points) == 75
    distant = {(abs(x), abs(y)) for x, y in points if min(palette(x, y)) >= 3}
    assert distant == {(10, 6), (14, 6), (16, 8), (26, 6)}
    for x, y in distant:
        ds = palette(x, y)
        assert 4 in ds or sum(d > 4 for d in ds) > 5

    level_three_roots(3, 0, (-6, 6))
    level_three_roots(1, 4, (-10, 8))
    for x, y in ((11, 0), (0, 25), (9, 9), (9, -9)):
        ds = palette(x, y)
        assert len(ds) == 6 and 3 < min(ds) < 4 and sum(d > 4 for d in ds) == 5
        extension_capacity(x, y)
    print("22 bisectors, 75 isolated intersections, six seven-label lines excluded.")
    print("Each of four rational witnesses has four exterior candidates, two pairs and no triple.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    check()
