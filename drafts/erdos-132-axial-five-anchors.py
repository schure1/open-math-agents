"""Test the five actual axial anchors with three free long squared distances."""
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
import runpy
from functools import cache
import argparse


I = runpy.run_path(str(Path(__file__).with_name("erdos-132-n17-one-free-label.py")))
Q = I["Q"]
add, sub, mul, div = (I[k] for k in ("add", "sub", "mul", "div"))
vadd, vsub, vmul, dot = (I[k] for k in ("vadd", "vsub", "vmul", "dot"))
two = (2 * Q, 2 * Q)
one = (Q, Q)
zero = (0, 0)
origin = (zero, zero)


def shared_cap(sites, known, candidates, target, slots=3):
    """Bound families whose mandatory intervals share a transversal of the given size."""

    def required(d):
        if any(I["meets"](d, h) for h in known):
            return ()
        return ((max(d[0], 4 * Q), d[1]),)

    def possible(requests):
        # Greedy interval stabbing at the smallest right endpoint.
        count = 0
        last = None
        for left, right in sorted(requests, key=lambda v: v[1]):
            if left > right:
                return False
            if last is None or left > last:
                last = right
                count += 1
                if count > slots:
                    return False
        return True

    def needs(point):
        ds = [I["square_dist"](point, p) for p in sites]
        if any(d[1] < Q for d in ds):
            return None
        requests = tuple(h for d in ds for h in required(d))
        return requests if possible(requests) else None

    boxes = []
    for point in candidates:
        if needs(point) is None:
            continue
        for i, other in enumerate(boxes):
            hull = tuple((min(a, c), max(b, d)) for (a, b), (c, d) in zip(point, other))
            if (
                all(I["meets"](x, y) for x, y in zip(point, other))
                and sum((b - a) ** 2 for a, b in hull) < Q**2
            ):
                boxes[i] = hull
                break
        else:
            boxes.append(point)
    requests = [needs(p) for p in boxes]
    assert all(v is not None for v in requests)

    @cache
    def pair(i, j):
        d = I["square_dist"](boxes[i], boxes[j])
        if d[1] < Q:
            return None
        return required(d)

    def largest(selected, options, constraints):
        best = len(selected)
        for offset, j in enumerate(options):
            if best >= target or len(selected) + len(options) - offset <= best:
                break
            edges = [pair(i, j) for i in selected]
            if all(v is not None for v in edges):
                merged = constraints + requests[j] + tuple(d for row in edges for d in row)
                if possible(merged):
                    best = max(best, largest(selected + (j,), options[offset + 1 :], merged))
        return best

    return len(boxes), largest((), list(range(len(boxes))), ())


def certify(low, high, variable):
    s = I["enclose"](low)[0], I["enclose"](high)[1]
    root3 = I["sqrt_interval"]((3 * Q, 3 * Q))
    eta = (div(root3, two), div(one, two))
    zeta = (eta[1], eta[0])
    den = add(one, I["sq"](s))
    z = (div(sub(one, I["sq"](s)), den), div(mul(two, s), den))
    x = vsub(origin, eta)
    y = vadd(x, I["cmul"](x, z if variable else eta))
    sites = (origin, (one, zero), zeta, x, y)
    k = add(two, root3)
    known = (
        one,
        k,
        div((4 * Q, 4 * Q), den),
        I["square_dist"](y, (one, zero)),
        I["square_dist"](y, zeta),
    )
    # On the strict slice, 1, k and p are distinct. At a feasible point the
    # two long labels have gap sqrt(a*(4-a)) > 0 and lesser value > 4, for
    # a=k or p in (3,4). Their enclosures may overlap on a parameter cell.
    return certify_five(sites, known)


def certify_five(sites, known, *, distinct_bisectors=False, radius=None, keep=None, stable_meets=None):
    """Cap exterior sites for five actual anchors and five distinct known labels."""
    raw = [
        t
        for u, v in combinations(sites, 2)
        for r, h in product(known, repeat=2)
        for t in I["circles"](u, v, r, h)
    ]
    pairs = list(combinations(range(5), 2))

    def line(i, j):
        return vsub(sites[j], sites[i]), div(sub(dot(sites[j], sites[j]), dot(sites[i], sites[i])), two)

    def meet(first, second):
        (a, b), d = first
        (e, f), g = second
        det = sub(mul(a, f), mul(b, e))
        nx, ny = sub(mul(d, f), mul(b, g)), sub(mul(a, g), mul(d, e))
        if det[0] <= 0 <= det[1]:
            if radius is not None:
                bound = radius * max(-det[0], det[1])
                if any(lo > bound or hi < -bound for lo, hi in (nx, ny)):
                    return None, -1
            return (None, 2 if nx[0] <= 0 <= nx[1] and ny[0] <= 0 <= ny[1] else 1)
        return (div(nx, det), div(ny, det)), 0

    unboxed = 0
    for i, j, l in combinations(range(5), 3):
        p, loose = meet(line(i, j), line(i, l))
        if loose > 0:
            # Even a collinear triple of distinct anchors has at most one center.
            unboxed += 1
        elif p is not None:
            raw.append(p)
    for i, center in enumerate(sites):
        for j, l in pairs:
            if i in (j, l):
                continue
            normal, rhs = line(j, l)
            d = dot(normal, normal)
            offset = div(sub(rhs, dot(normal, center)), d)
            foot = vadd(center, vmul(offset, normal))
            tangent = (I["neg"](normal[1]), normal[0])
            for r in known:
                rad = sub(div(r, d), I["sq"](offset))
                if rad[1] >= 0:
                    root = I["sqrt_interval"](rad)
                    raw.extend(vadd(foot, vmul(t, tangent)) for t in (root, I["neg"](root)))
    for (i, j), (l, h) in combinations(pairs, 2):
        if len({i, j, l, h}) != 4:
            continue
        key = ((i, j), (l, h))
        if stable_meets is not None and key in stable_meets:
            raw.append(stable_meets[key])
            continue
        p, loose = meet(line(i, j), line(l, h))
        if loose > 0:
            unboxed += 1 if distinct_bisectors else loose
        elif p is not None:
            raw.append(p)
    if radius is not None:
        raw = [p for p in raw if I["square_dist"](p, origin)[0] <= radius**2 * Q]
    if keep is not None:
        raw = [p for p in raw if keep(p)]
    count, cap = shared_cap(sites, known, raw, 12 - unboxed)
    return count, cap, unboxed


def cover(low, high, variable, depth):
    pending = [(low, high, 0)]
    accepted = []
    unresolved = []
    while pending:
        a, b, level = pending.pop()
        try:
            _, cap, unboxed = certify(a, b, variable)
            bound = cap + unboxed
        except ArithmeticError:
            bound = 12
        if bound < 12:
            accepted.append(bound)
        elif level == depth:
            unresolved.append((a, b))
        else:
            mid = (a + b) / 2
            pending.extend(((a, mid, level + 1), (mid, b, level + 1)))
    return accepted, unresolved


def replay(low, high, depth, expected):
    print("Closed interval", low, high, flush=True)
    for variable in (False, True):
        accepted, left = cover(low, high, variable, depth)
        result = len(accepted), max(accepted, default=None)
        print("Variable turn", variable, "cells and max exterior", result, "unresolved", left, flush=True)
        if expected is not None:
            assert not left and result == expected[int(variable)]


def certified_bands():
    bands = {
        (F(0), F(1, 50), 7): ((1, 11), (4, 8)),
        (F(1, 50), F(94, 1000), 6): ((1, 11), (16, 11)),
        (F(19, 100), F(21, 100), 4): ((1, 11), (8, 7)),
        (F(94, 1000), F(106, 1000), 2): ((1, 11), (4, 7)),
        (F(252, 1000), F(273, 1000), 5): ((1, 11), (10, 11)),
        (F(294, 1000), F(306, 1000), 2): ((1, 11), (4, 10)),
        (F(394, 1000), F(406, 1000), 2): ((1, 11), (4, 10)),
        (F(494, 1000), F(506, 1000), 2): ((1, 11), (4, 9)),
        (F(506, 1000), F(560, 1000), 6): ((1, 11), (16, 10)),
        (F(560, 1000), F(577, 1000), 5): ((1, 11), (8, 9)),
        (F(577, 1000), F(578, 1000), 3): ((1, 11), (1, 8)),
    }
    for a, b, cap in (
        (106, 127, 8), (127, 148, 8), (148, 169, 8), (169, 190, 8),
        (210, 231, 9), (231, 252, 9), (273, 294, 10),
        (306, 328, 7), (328, 350, 8), (350, 372, 8), (372, 394, 9),
        (406, 428, 9), (428, 450, 8), (450, 472, 9), (472, 494, 8),
    ):
        bands[F(a, 1000), F(b, 1000), 5] = ((1, 11), (8, cap))
    rows = sorted(bands)
    assert rows[0][0] == 0 and rows[-1][1] == F(578, 1000)
    assert 3 * rows[-1][1] ** 2 > 1
    assert all(a < b for a, b, _ in rows)
    assert all(b == c for (_, b, _), (c, _, _) in zip(rows, rows[1:]))
    return bands


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--low", type=F, default=F(19, 100))
    parser.add_argument("--high", type=F, default=F(21, 100))
    parser.add_argument("--depth", type=int, default=4)
    parser.add_argument("--connected", action="store_true", help="replay the full parameter interval for the strict slice")
    args = parser.parse_args()
    bands = certified_bands()
    if args.connected:
        for (a, b, depth), expected in sorted(bands.items()):
            replay(a, b, depth, expected)
    else:
        key = args.low, args.high, args.depth
        replay(*key, bands.get(key))
