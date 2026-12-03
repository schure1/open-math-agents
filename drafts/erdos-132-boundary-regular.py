"""Bound completions of regular shortest-edge polygons on the strict neighboring face."""

from fractions import Fraction
from importlib import import_module
from itertools import combinations, permutations


axial = import_module("erdos-132-axial-five-anchors")
I, Q = axial.I, axial.Q
one, zero, two = axial.one, axial.zero, axial.two
add, sub, mul = I["add"], I["sub"], I["mul"]


def first_turn_cosine(n):
    # For odd n use U_m+U_(m-1); for even n use U_(m-1).
    m = n//2

    def polynomial(x):
        prev, curr = Fraction(1), 2*x
        for _ in range(2, m+1):
            prev, curr = curr, 2*x*curr-prev
        return curr+prev if n % 2 else prev

    grid = [Fraction(-1), *(Fraction(j, 511) for j in range(-509, 510, 2)), Fraction(1)]
    vals = [polynomial(x) for x in grid]
    assert all(vals)
    isolating = [(a, b) for a, b, u, v in zip(grid, grid[1:], vals, vals[1:]) if u*v < 0]
    assert len(isolating) == (n-1)//2
    lo, hi = isolating[-1]
    sign = polynomial(lo) > 0
    while (hi-lo)*Q > Fraction(1, 8):
        mid = (lo+hi)/2
        val = polynomial(mid)
        assert val
        if (val > 0) == sign:
            lo = mid
        else:
            hi = mid
    return I["enclose"](lo)[0], I["enclose"](hi)[1]


def analyze(n):
    c = first_turn_cosine(n)
    w = (c, I["sqrt_interval"](sub(one, I["sq"](c))))
    radius = I["div"](one, I["sqrt_interval"](sub(two, mul(two, c))))
    roots = [(one, zero)]
    for _ in range(n-1):
        roots.append(I["cmul"](roots[-1], w))
    anchors = [I["vmul"](radius, z) for z in roots]
    known = [one, (3*Q, 3*Q)] + [I["square_dist"](anchors[0], anchors[j])
                                  for j in range(2, n//2+1)]
    assert all(not I["meets"](a, b) for a, b in combinations(known, 2))
    slots = 8-len(known)

    def unknown(chords):
        # Each chord in this list has a different actual value.
        missed = [d for d in chords if not any(I["meets"](d, a) for a in known)]
        if any(d[1] <= 4*Q for d in missed) or len(missed) > slots:
            return None
        return missed

    if n <= 8:
        assert n-slots >= 2
        for x, y in combinations(anchors, 2):
            for a, b in permutations(known, 2):
                for box in I["circles"](x, y, a, b):
                    assert unknown([I["square_dist"](p, box) for p in anchors]) is None
    else:
        assert n > 8  # An off-axis site has n different chord values.

    # At the center all chords coincide. Everywhere else on an axis the j=0,...,m
    # representatives have distinct values, since the cosines are strictly decreasing.
    center = int(unknown([I["sq"](radius)]) is not None)
    def radial_groups(reps):
        def needs(r):
            return unknown([I["square_dist"]((r, zero), p) for p in reps])
        candidates = []
        for x, y in reps:
            for d in known:
                disc = sub(d, I["sq"](y))
                if disc[1] < 0:
                    continue
                root = I["sqrt_interval"](disc)
                for r in (add(x, root), sub(x, root)):
                    if needs(r) is not None:
                        candidates.append(r)
        return I["groups"](candidates), needs

    reps = anchors[:n//2+1]
    groups, needs = radial_groups(reps)
    if n % 2 == 0:
        half = (I["sqrt_interval"](I["div"](add(one, c), two)),
                I["sqrt_interval"](I["div"](sub(one, c), two)))
        edge_reps = [I["cmul"](p, half) for p in anchors[:n//2]]
        assert len(edge_reps) > slots
        edge_groups, edge_needs = radial_groups(edge_reps)
        if n == 12:
            assert center == 1
            assert all(max(abs(r[0]), abs(r[1])) < Q//2 for r in [*groups, *edge_groups])
            return 1, 0, 0  # All possibilities together have diameter < 1.
        if n == 8:
            # Opposite rays of the even polygon permit using only positive radii.
            assert center == 0 and len(reps) > slots
            radial = [(r, needs(r)) for r in groups if r[1] > 0]
            radial.extend((r, edge_needs(r)) for r in edge_groups if r[1] > 0)
            assert len(radial) == 5
            for (_, s), (_, t) in combinations(radial, 2):
                assert len(I["groups"]([*s, *t])) > slots
            capacity = 0
            for r, req in radial:
                assert r[0] > 0 and r[1]-r[0] < Q
                assert len(I["groups"](req)) == slots
                allowed = set()
                for j in range(1, n//2+1):
                    distance = I["square_dist"]((r, zero), I["vmul"](r, roots[j]))
                    if any(I["meets"](distance, b) for b in [*known, *req]):
                        allowed.add(j)
                for size in range(1, n+1):
                    if any(all(min(j-i,n-j+i) in allowed for i,j in combinations(ids,2))
                           for ids in combinations(range(n), size)):
                        capacity = max(capacity, size)
            return 0, capacity, 0
        assert not edge_groups
    if n != 7:
        assert len(reps) > slots and not groups, (n, "vertex", groups)
        return center, 0, 0

    assert len(reps) == slots == 4 and center == 0 and len(groups) == 6
    requests = [needs(r) for r in groups]
    for req in requests:
        assert req is not None and len(req) == 3
        assert all(not I["meets"](a, b) for a, b in combinations(req, 2))
    for s, t in combinations(requests, 2):
        assert len(I["groups"]([*s, *t])) > 4
    # In one radial group, one site per ray and only one available new pair distance.
    for r, req in zip(groups, requests):
        assert r[1]-r[0] < Q and not I["meets"](r, zero)
        pairs = [I["square_dist"]((r, zero), I["vmul"](r, z)) for z in roots[1:4]]
        assert all(not I["meets"](a, b) for a, b in combinations(pairs, 2))
        assert all(not I["meets"](a, b) for a in pairs for b in [*known, *req])
    for i, j, k in combinations(range(7), 3):
        gaps = [min(v-u, 7-(v-u)) for u, v in ((i,j), (i,k), (j,k))]
        assert len(set(gaps)) >= 2
    return center, 2, 7


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    for n, expected in ((7,9), (8,3), (9,0), (10,0), (11,0), (12,1),
                        (13,1), (14,0), (15,0)):
        counts = analyze(n)
        assert sum(counts) == expected and n+expected < 17
        print(n, "polygon vertices; exterior bound", expected, "(central region, known axis, other axis)", counts)
