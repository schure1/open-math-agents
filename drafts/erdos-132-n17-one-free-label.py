"""Outward real-interval tests for the next mixed continuation band of #132."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import combinations, product
from math import isqrt
from pathlib import Path
import argparse
import runpy

mixed = runpy.run_path(str(Path(__file__).with_name("erdos-132-n17-mixed-sheet.py")))
unit, zeta = mixed["ONE"], mixed["ZETA"]
Q = 10**12
one = Q, Q
zero = 0, 0


def enclose(v):
    return (v * Q).__floor__(), (v * Q).__ceil__()


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def neg(a):
    return -a[1], -a[0]


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    ends = [x*y for x in a for y in b]
    return min(ends)//Q, -(-max(ends)//Q)


def div(a, b):
    if b[1] < 0:
        return div(neg(a), neg(b))
    if b[0] <= 0:
        raise ArithmeticError("denominator may vanish on this interval")
    return mul(a, (Q**2//b[1], -(-Q**2//b[0])))


def sq(a):
    return max(0, mul(a, a)[0]), mul(a, a)[1]


def dot(p, q):
    return add(mul(p[0], q[0]), mul(p[1], q[1]))


def square_dist(p, q):
    return add(sq(sub(p[0], q[0])), sq(sub(p[1], q[1])))


def sqrt_interval(a):
    assert a[1] >= 0
    return isqrt(max(0, a[0])*Q), 1 + isqrt(a[1]*Q)


def meets(a, b):
    return a[0] <= b[1] and b[0] <= a[1]


def vmul(a, p):
    return mul(a, p[0]), mul(a, p[1])


def vadd(p, q):
    return add(p[0], q[0]), add(p[1], q[1])


def vsub(p, q):
    return sub(p[0], q[0]), sub(p[1], q[1])


def wedge(p, q):
    return sub(mul(p[0], q[1]), mul(p[1], q[0]))


def cmul(p, q):
    return sub(mul(p[0], q[0]), mul(p[1], q[1])), add(mul(p[0], q[1]), mul(p[1], q[0]))


def circles(p, q, a, b):
    delta = vsub(q, p)
    d = square_dist(p, q)
    s = div(add(d, sub(a, b)), add(d, d))
    rad = sub(div(a, d), sq(s))
    if rad[1] < 0:
        return
    root = sqrt_interval(rad)
    base = vadd(p, vmul(s, delta))
    perpendicular = neg(delta[1]), delta[0]
    for move in (root, neg(root)):
        yield vadd(base, vmul(move, perpendicular))


def conjugate(word):
    return tuple((-k, a+b, -b) for k, a, b in reversed(word))


def centers(points, words):
    for i, j, k in combinations(range(len(words)), 3):
        a, b = (mixed["sub"](words[v], words[i]) for v in (j, k))
        expr = mixed["multiply"](a, conjugate(b))
        if expr == conjugate(expr):
            continue  # identically collinear, so cannot have a common center
        p, q, r = (points[v] for v in (i, j, k))
        u, v = vsub(q, p), vsub(r, p)
        twice = wedge(u, v)
        denominator = add(twice, twice)
        h, g = square_dist(q, p), square_dist(r, p)
        yield vadd(p, (div(sub(mul(h, v[1]), mul(g, u[1])), denominator),
                       div(sub(mul(g, u[0]), mul(h, v[0])), denominator)))


def groups(intervals):
    result = []
    for a, b in sorted(intervals):
        if result and a <= result[-1][1]:
            result[-1] = result[-1][0], max(result[-1][1], b)
        else:
            result.append((a,b))
    return result


def merge_sites(sites):
    # Each cluster box of diameter <1 can contain at most one actual point.
    boxes = []
    for site in sites:
        i = 0
        while i < len(boxes):
            prior = boxes[i]
            if all(meets(x,y) for x,y in zip(site,prior)):
                site = tuple((min(x[0],y[0]), max(x[1],y[1])) for x,y in zip(site,prior))
                boxes.pop(i)
                i = 0
            else:
                i += 1
        boxes.append(site)
    if any(sum((b-a)**2 for a,b in box) >= Q**2 for box in boxes):
        raise ArithmeticError("candidate cluster may hold two points")
    return boxes


def certify(low, high, family):
    parameter = enclose(low)[0], enclose(high)[1]
    three = enclose(F(3))
    sqrt3 = sqrt_interval(three)
    half = enclose(F(1,2))
    phase = half, mul(half,sqrt3)
    square = mul(three,sq(parameter))
    den = add(one,square)
    z = div(sub(one,square),den), div(mul(add(sqrt3,sqrt3),parameter),den)

    @cache
    def power(k):
        if k < 0:
            a,b = power(-k)
            return a,neg(b)
        return cmul(power(k-1), z) if k else (one,zero)

    @cache
    def coords(word):
        point = zero,zero
        for k,a,b in word:
            coeff = vadd((enclose(F(a)),zero),vmul(enclose(F(b)),phase))
            point = vadd(point, cmul(coeff,power(k)))
        return point

    caps = Counter()

    def exterior(words, distances, labels):
        # Canonicalize under permutations of the anchored equilateral triangle.
        orbit = []
        rotate = ((0,-1,1),)
        for _ in range(3):
            orbit.append(tuple(sorted(words)))
            orbit.append(tuple(sorted(mixed["sub"](unit,conjugate(w)) for w in words)))
            words = tuple(mixed["add"](unit,mixed["multiply"](rotate,w)) for w in words)
        words = min(orbit)
        raw = frozenset(labels) | frozenset(distances)
        # Raw distance words are invariant under all six Euclidean isometries.
        return exterior_core(words,raw)

    @cache
    def exterior_core(words, raw):
        known = groups(coords(w)[0] for w in raw)
        slots = 8 - len(known)
        if slots < 0:
            return True
        if len(words) < 2*slots+2:
            return False
        points = tuple(map(coords,words))
        candidates = [s for p,q in combinations(points,2) for a,b in product(known,repeat=2)
                      for s in circles(p,q,a,b)]
        candidates.extend(centers(points,words))
        possible = []
        for site in candidates:
            dists = [square_dist(site,p) for p in points]
            if any(d[1]<Q for d in dists):
                continue
            requests = [d for d in dists if not any(meets(d,k) for k in known)]
            if len(groups(requests)) > slots or any(d[1]<4*Q for d in requests):
                continue
            possible.append(site)
        boxes = merge_sites(possible)
        needs = []
        for site in boxes:
            distances = [square_dist(site, anchor) for anchor in points]
            needs.append([d for d in distances if not any(meets(d,k) for k in known)])
        pool = groups(d for row in needs for d in row)
        request_sets = [{i for d in row for i,p in enumerate(pool) if meets(d,p)} for row in needs]
        max_count = 0
        for chosen in combinations(range(len(pool)), min(slots,len(pool))):
            indices = [i for i,r in enumerate(request_sets) if r.issubset(chosen)]
            max_count = max(max_count,len(indices))
        caps[len(words),max_count] += 1
        return len(words) + max_count < 17

    try:
        ok,widths,cuts,_ = mixed["check_interval"](low,high,family=family,free_sixth=True,surplus_test=exterior)
    except ArithmeticError as err:
        return False, str(err), caps
    return ok, widths, caps


def cover(low, high, family, depth):
    todo = [(low,high,0)]
    certified, unresolved = [], []
    costs = Counter()
    while todo:
        lo,hi,level = todo.pop()
        passed, _, caps = certify(lo,hi,family)
        if passed:
            certified.append((lo,hi))
            costs.update(caps)
        elif level == depth or lo == hi:
            unresolved.append((lo,hi))
        else:
            mid = (lo+hi)/2
            todo.extend(((lo,mid,level+1),(mid,hi,level+1)))
    assert sum(b-a for a,b in certified+unresolved) == high-low
    return certified,unresolved,costs


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--family", type=int, choices=range(1,5))
    parser.add_argument("--low", type=F)
    parser.add_argument("--high", type=F)
    parser.add_argument("--depth", type=int, default=8)
    args = parser.parse_args()
    if (args.low is None) != (args.high is None):
        parser.error("supply both interval endpoints")
    for family in ([args.family] if args.family else range(1,5)):
        low, high = ((F(19,100), F(21,100)) if family <= 2
                     else (F(199,1000), F(201,1000)))
        if args.low is not None:
            low, high = args.low, args.high
        if not (0 < low <= high <= F(1,3)) or args.depth < 0:
            parser.error("invalid subdivision interval or depth")
        good, bad, caps = cover(low, high, family, args.depth)
        print(f"Family {family} on [{low},{high}]: {len(good)} certified leaves, "
              f"{len(bad)} unresolved; exterior caps {dict(caps)}", flush=True)
        assert not bad
