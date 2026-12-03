"""Check shortest-edge components on the lower mixed curve and its boundary faces."""

import argparse
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from math import comb


def trim(poly):
    result = list(poly)
    while result and result[-1] == 0:
        result.pop()
    return tuple(result)


def add(*polys):
    result = [0] * max(map(len, polys))
    for poly in polys:
        for degree, coeff in enumerate(poly):
            result[degree] += coeff
    return trim(result)


def scale(factor, poly):
    return trim(factor * coeff for coeff in poly)


def mul(left, right):
    if not left or not right:
        return ()
    result = [0] * (len(left) + len(right) - 1)
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            result[i + j] += a * b
    return trim(result)


def evaluate(poly, at):
    value = 0
    for coeff in reversed(poly):
        value = value * at + coeff
    return value


def divide(poly, divisor):
    if len(poly) < len(divisor):
        return (), poly
    remainder = list(poly)
    quotient = [0] * (len(poly) - len(divisor) + 1)
    for i in reversed(range(len(quotient))):
        coeff = Fraction(remainder[i + len(divisor) - 1]) / divisor[-1]
        quotient[i] = coeff
        for j, term in enumerate(divisor):
            remainder[i + j] -= coeff * term
    return trim(quotient), trim(remainder)


@cache
def gcd(left, right):
    while right:
        left, right = right, divide(left, right)[1]
    return scale(1 / Fraction(left[-1]), left) if left else ()


def variations(polys, at):
    values = [evaluate(poly, at) for poly in polys]
    signs = [value > 0 for value in values if value != 0]
    return sum(a != b for a, b in zip(signs, signs[1:]))


@cache
def has_interior_root(poly):
    """The zero polynomial imposes no restriction. Otherwise count via Sturm."""
    if not poly:
        return True
    low, high = Fraction(1, 3), Fraction(1)
    for endpoint in (low, high):
        while evaluate(poly, endpoint) == 0:
            poly, remainder = divide(poly, (-endpoint, 1))
            assert poly and not remainder
    if len(poly) < 2:
        return False
    derivative = trim(i * c for i, c in enumerate(poly) if i)
    sequence = [poly, derivative]
    while True:
        remainder = divide(sequence[-2], sequence[-1])[1]
        if not remainder:
            return variations(sequence, low) > variations(sequence, high)
        sequence.append(scale(-1, remainder))


DENOMINATOR = (1, 0, 3)
LABELS = (DENOMINATOR, (0, 0, 12), (1, 6, 9))
SPECIAL = (-1, 0, 3)


def squared_coordinate_numerator(horizontal, vertical):
    return add(scale(3, mul(horizontal, horizontal)), mul(vertical, vertical))


def anchor_data(triple):
    a, b, c = (LABELS[index] for index in triple)
    horizontal = add(DENOMINATOR, a, scale(-1, b))
    vertical = add(DENOMINATOR, a, b, scale(-2, c))
    norm = squared_coordinate_numerator(horizontal, vertical)
    anchor_equation = add(norm, scale(-12, mul(a, DENOMINATOR)))
    return horizontal, vertical, anchor_equation


def pair_equations(left, right):
    delta_horizontal = add(left[0], scale(-1, right[0]))
    delta_vertical = add(left[1], scale(-1, right[1]))
    norm = squared_coordinate_numerator(delta_horizontal, delta_vertical)
    return tuple(add(norm, scale(-12, mul(label, DENOMINATOR))) for label in LABELS)


def check_components():
    candidates = {}
    for triple in product(range(3), repeat=3):
        data = anchor_data(triple)
        if has_interior_root(data[2]):
            candidates[triple] = data
    pair_data = {
        (left, right): pair_equations(candidates[left], candidates[right])
        for left, right in combinations(candidates, 2)
    }
    counts = Counter()
    survivors = []
    for extra_count in range(1, 4):
        for extra in combinations(candidates, extra_count):
            anchor_units = sum(triple.count(0) for triple in extra)
            if anchor_units + comb(extra_count, 2) <= extra_count:
                continue
            common = ()
            for triple in extra:
                common = gcd(common, candidates[triple][2])
            if not has_interior_root(common):
                continue
            pairs = list(combinations(extra, 2))
            for labels in product(range(3), repeat=len(pairs)):
                if anchor_units + labels.count(0) <= extra_count:
                    continue
                possible = common
                for pair, label in zip(pairs, labels):
                    possible = gcd(possible, pair_data[pair][label])
                counts[extra_count] += 1
                if has_interior_root(possible):
                    survivors.append((extra, labels, possible))
    return candidates, counts, survivors


def confined_to_special(poly):
    if not poly:
        return False
    while True:
        quotient, remainder = divide(poly, SPECIAL)
        if remainder:
            return not has_interior_root(poly)
        poly = quotient


def second_radius_equation(triple):
    a, b, c = (LABELS[index] for index in triple)
    heron = add(scale(2, add(mul(a, b), mul(a, c), mul(b, c))),
                scale(-1, add(mul(a, a), mul(b, b), mul(c, c))))
    return add(mul(mul(a, b), c), scale(-1, mul(LABELS[1], heron)))


def main():
    assert has_interior_root(())
    assert has_interior_root((-1, 2))
    assert has_interior_root((1, -4, 4))
    assert not has_interior_root((1, -4, 3))
    assert not has_interior_root((1, 0, 1))
    assert has_interior_root(SPECIAL)
    assert confined_to_special(mul((0, 0, 1), SPECIAL))
    assert not confined_to_special(mul((-1, 2), SPECIAL))
    candidates, counts, survivors = check_components()
    assert set(candidates) == {
        triple for triple in product(range(3), repeat=3)
        if sorted(triple) in ([0, 1, 2], [0, 2, 2])
    }
    assert len(survivors) == 15
    assert all(confined_to_special(poly) for _, _, poly in survivors)
    radius_triples = list(combinations_with_replacement(range(3), 3))
    assert all(not has_interior_root(gcd(second_radius_equation(triple), SPECIAL))
               for triple in radius_triples)
    print(f"{len(candidates)} anchor triples survive")
    print("Assignments tested by number of added vertices:", dict(sorted(counts.items())))
    print(f"{len(survivors)} dense assignments, all at 3 z^2 = 1")
    print(f"{len(radius_triples)} chord triples checked, none with squared radius 2 there")


BOUNDARY_LABELS = ((1,), (0, 3), (3,))


def wedge_norm(horizontal, vertical, weight):
    return add(mul(weight, mul(horizontal, horizontal)), mul(vertical, vertical))


def wedge_data(triple, base, weight):
    a, b, c = (BOUNDARY_LABELS[index] for index in triple)
    horizontal = add((1,), a, scale(-1, b))
    vertical = add(scale(2, add((1,), a, scale(-1, c))),
                   scale(-1, mul(add((2,), scale(-1, base)), horizontal)))
    norm = wedge_norm(horizontal, vertical, weight)
    return horizontal, vertical, add(norm, scale(-4, mul(weight, a)))


def wedge_pair(left, right, weight):
    horizontal = add(left[0], scale(-1, right[0]))
    vertical = add(left[1], scale(-1, right[1]))
    norm = wedge_norm(horizontal, vertical, weight)
    return tuple(add(norm, scale(-4, mul(weight, label))) for label in BOUNDARY_LABELS)


def lower_face_cycles(base_label, count):
    """Find induced cycles in {1,u,3}, where u=3z and 1/3<z<1."""
    base = BOUNDARY_LABELS[base_label]
    weight = mul(base, add((4,), scale(-1, base)))
    # Anchor the consecutive vertices B,A,C.
    candidates = {}
    for triple in product((1, 2), range(3), range(3)):
        data = wedge_data(triple, base, weight)
        if has_interior_root(data[2]):
            candidates[triple] = data
    survivors = []
    for extra in product(candidates, repeat=count - 3):
        if len(set(extra)) != len(extra):
            continue
        # Read the extras in order along the other path from B to C.
        if any((b == 0) != (i == 0) or (c == 0) != (i == len(extra) - 1)
               for i, (_, b, c) in enumerate(extra)):
            continue
        common = ()
        for triple in extra:
            common = gcd(common, candidates[triple][2])
        if not has_interior_root(common):
            continue
        pair_choices = []
        for i, j in combinations(range(len(extra)), 2):
            equations = wedge_pair(candidates[extra[i]], candidates[extra[j]], weight)
            pair_choices.append(equations[:1] if j == i + 1 else equations[1:])
        for equations in product(*pair_choices):
            possible = common
            for equation in equations:
                possible = gcd(possible, equation)
            if has_interior_root(possible):
                survivors.append((extra, possible))
    return survivors


def upper_face_wedge(base):
    candidates = []
    weight = base * (4 - base)
    for a, b, c in product((3, 4), repeat=3):
        horizontal = 1 + a - b
        vertical = 2 * (1 + a - c) - (2 - base) * horizontal
        if weight * horizontal**2 + vertical**2 == 4 * weight * a:
            candidates.append((a, b, c, horizontal, vertical))
    return candidates


def check_equality_faces():
    assert lower_face_cycles(1, 4) == [(((1, 0, 0),), (0, 0, Fraction(-2, 3), 1))]
    assert lower_face_cycles(1, 5) == [(((1, 0, 1), (1, 1, 0)), (Fraction(1, 9), -1, 1))]
    assert not lower_face_cycles(1, 6)
    assert all(not lower_face_cycles(2, count) for count in range(4, 7))
    print("Lower face cycles are square at u=2 and pentagon at u^2-3u+1=0.")

    assert not upper_face_wedge(1)
    assert upper_face_wedge(3) == [(4, 3, 3, 2, 6)]
    directions = ((1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1))
    feasible_turns = []
    for first, second in product((-1, 0, 1), repeat=2):
        shifts = (directions[0], directions[first % 6], directions[(first + second) % 6])
        x, y = map(sum, zip(*shifts))
        if x**2 + x * y + y**2 <= 4:
            feasible_turns.append((first, second))
    assert feasible_turns == [(-1, -1), (1, 1)]
    assert max(33 - 3 * s + comb(s, 2) for s in range(8)) == 33
    print("Upper face wedge, three-step path, and final pair-count checks passed.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--equality-faces", action="store_true")
    if parser.parse_args().equality_faces:
        check_equality_faces()
    else:
        main()
