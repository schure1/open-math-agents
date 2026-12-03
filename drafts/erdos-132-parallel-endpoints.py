"""Bound completions of the three parallel-rhombus endpoints with one free short label."""
from fractions import Fraction
from importlib import import_module
from itertools import combinations, product


I = import_module("erdos-132-n17-one-free-label")
Q = I.Q
half = I.enclose(Fraction(1, 2))
sqrt3 = I.sqrt_interval((3*Q, 3*Q))


def check(center):
    height = I.mul(half, sqrt3)
    diamond = [(half, I.zero), (I.neg(half), I.zero), (I.zero, height), (I.zero, I.neg(height))]
    anchors = diamond + [I.vadd(p, center) for p in diamond]
    known = I.groups(I.square_dist(p, q) for p, q in combinations(anchors, 2))
    assert len(known) == 7
    assert I.meets(known[0], I.one) and I.meets(known[1], (3*Q, 3*Q))
    assert all(lo > 4*Q for lo, _ in known[2:])
    allowed = (3*Q, 4*Q)

    def common_palette(squares):
        lo, hi = allowed
        for interval in squares:
            if any(I.meets(interval, old) for old in known):
                continue
            lo, hi = max(lo, interval[0]), min(hi, interval[1])
            if lo > hi:
                return False
        return True

    # At most one known chord would force four equal unknown chords to a full
    # rhombus. Its two diagonals have different lengths, so this is impossible.
    raw = (p for a, b in combinations(anchors, 2) for r, h in product(known, repeat=2)
           for p in I.circles(a, b, r, h))
    boxes = I.merge_sites(p for p in raw if common_palette(I.square_dist(p, a) for a in anchors))
    cap = 0
    for size in range(1, len(boxes)+1):
        for chosen in combinations(boxes, size):
            chords = [I.square_dist(p, a) for p in chosen for a in anchors]
            chords.extend(I.square_dist(p, q) for p, q in combinations(chosen, 2))
            if common_palette(chords):
                cap = size
                break
        else:
            break
    return len(boxes), cap


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    sqrt11 = I.sqrt_interval((11*Q, 11*Q))
    separation = I.mul(half, I.add(sqrt3, sqrt11))
    centers = ((I.add(I.one, sqrt3), I.zero), (I.zero, I.add(sqrt3, sqrt3)),
               I.vmul(separation, (I.mul(half, sqrt3), half)))
    checks = (("horizontal", (4, 2)), ("vertical", (6, 2)), ("oblique", (4, 2)))
    for center, (name, expected) in zip(centers, checks):
        result = check(center)
        assert result == expected
        print(name, "exterior boxes and shared-palette cap:", result, flush=True)
