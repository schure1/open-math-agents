"""Count exterior sites around a 120-degree unit star with an extended arm."""
import argparse
from fractions import Fraction
from importlib import import_module


axial = import_module("erdos-132-axial-five-anchors")
I, Q = axial.I, axial.Q


def star_test(low, high):
    s = I["enclose"](low)[0], I["enclose"](high)[1]
    one, two, zero = axial.one, axial.two, axial.zero
    three = (3 * Q, 3 * Q)
    root = I["sqrt_interval"](three)
    half = axial.div(one, two)
    height = axial.div(root, two)
    top = (I["neg"](half), height)
    bottom = (I["neg"](half), I["neg"](height))
    den = axial.add(one, I["sq"](s))
    y = (axial.div(two, den), axial.div(axial.mul(two, s), den))
    sites = (axial.origin, (one, zero), top, bottom, y)
    known = (one, three, axial.div((4 * Q, 4 * Q), den),
             I["square_dist"](y, top), I["square_dist"](y, bottom))
    stable = {((0, 1), (2, 4)): (half, axial.div(axial.add(axial.mul(root, s), one),
                                                 axial.mul(two, axial.sub(s, root))))}
    extra = dict(distinct_bisectors=True, stable_meets=stable)
    result = axial.certify_five(sites, known, **extra)
    if sum(result[1:]) < 12:
        return result
    bounded = axial.certify_five(sites, known, radius=10, **extra)
    def possible_if_distant(point):
        ds = [I["square_dist"](point, p) for p in sites]
        return (all(any(I["meets"](d, h) for h in known) for d in ds)
                or all(d[1] >= 81 * Q for d in ds))
    distant = axial.certify_five(sites, known, keep=possible_if_distant, **extra)
    return max((bounded, distant), key=lambda row: sum(row[1:]))


def cover(low, high, depth):
    pending = [(low, high, 0)]
    caps, unresolved = [], []
    while pending:
        lo, hi, level = pending.pop()
        try:
            _, cap, loose = star_test(lo, hi)
            count = cap + loose
        except ArithmeticError:
            count = 12
        if count < 12:
            caps.append(count)
        elif level == depth:
            unresolved.append((lo, hi))
        else:
            mid = (lo + hi) / 2
            pending.extend(((mid, hi, level + 1), (lo, mid, level + 1)))
    return caps, unresolved


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--shard", type=int, choices=range(1, 7))
    args = parser.parse_args()
    rows = ((0, 100, 20, 11), (100, 200, 20, 7), (200, 300, 20, 10),
            (300, 400, 20, 10), (400, 500, 31, 11), (500, 578, 38, 11))
    assert rows[0][0] == 0 and 3 * Fraction(rows[-1][1], 1000)**2 > 1
    assert all(left[1] == right[0] for left, right in zip(rows, rows[1:]))
    for index, (lo, hi, count, maximum) in enumerate(rows, 1):
        if args.shard is not None and args.shard != index:
            continue
        caps = []
        for start in range(lo, hi, 5):
            accepted, left = cover(Fraction(start, 1000), Fraction(min(start+5, hi), 1000), 4)
            assert not left
            caps.extend(accepted)
        assert (len(caps), max(caps)) == (count, maximum)
        print("endpoints / 1000, accepted cells, maximum exterior size:", lo, hi, count, maximum, flush=True)
