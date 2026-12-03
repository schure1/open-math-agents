"""Certify boxes of real squared-distance palettes using integer intervals."""

import argparse
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import comb, isqrt, lcm, prod


def singleton(value):
    return value, value


def add(left, right):
    return left[0] + right[0], left[1] + right[1]


def sub(left, right):
    return left[0] - right[1], left[1] - right[0]


def scale(factor, interval):
    assert factor >= 0
    return factor * interval[0], factor * interval[1]


def mul(left, right):
    products = tuple(x * y for x in left for y in right)
    return min(products), max(products)


def square(interval):
    left, right = interval
    lower = 0 if left <= 0 <= right else min(left * left, right * right)
    return lower, max(left * left, right * right)


def intersects(left, right):
    return left[0] <= right[1] and right[0] <= left[1]


def label_difference(labels, left, right):
    return singleton(0) if left == right else sub(labels[left], labels[right])


def two_label_sums_difference(labels, a, b, c, d):
    """Enclose labels[a] + labels[b] - labels[c] - labels[d] after cancellation."""
    if a == c:
        return label_difference(labels, b, d)
    if a == d:
        return label_difference(labels, b, c)
    if b == c:
        return label_difference(labels, a, d)
    if b == d:
        return label_difference(labels, a, c)
    return sub(add(labels[a], labels[b]), add(labels[c], labels[d]))


def moment_impossible(diameter, labels):
    """Use the planar moment inequality with relaxed remaining multiplicities."""
    low, high = labels[0]
    # Start with 18 copies of each shorter length and one diameter. The nine
    # extra pairs can be split fractionally between the smallest and diameter,
    # keeping the first moment and increasing the second moment.
    first = 18 * sum(a for a, _ in labels[:-1]) + diameter + 9 * low
    second = 18 * sum(b * b for _, b in labels[:-1]) + diameter**2 + 9 * high**2
    first_slope = diameter - low
    second_slope = diameter**2 - high**2
    constant = 17**2 * second - 3 * first**2
    slope = 17**2 * second_slope - 6 * first * first_slope
    bend = 3 * first_slope**2
    if slope <= 0:
        return constant <= 0
    if slope >= 18 * bend:
        return constant + 9 * slope - 81 * bend <= 0
    return 4 * bend * constant + slope**2 <= 0


def triangle_radius_labels(labels, a, b, c, radii):
    """Enclose which squared palette labels can be a triangle's squared radius."""
    if a == c:
        return {i for i in radii if i != a and intersects(labels[a], scale(3, labels[i]))}

    if a == b or b == c:
        repeated, base = (a, c) if a == b else (b, a)
        numerator = square(labels[repeated])
        denominator = sub(scale(4, labels[repeated]), labels[base])
        if denominator[1] <= 0:
            return set()
        supported = set()
        if repeated in radii and intersects(labels[base], scale(3, labels[repeated])):
            supported.add(repeated)
        return supported | {i for i in radii if i != repeated
                            and labels[c][0] <= 4 * labels[i][1]
                            and intersects(numerator, mul(denominator, labels[i]))}

    sides = [labels[i] for i in (a, b, c)]
    heron_bounds = [sub(scale(4, mul(sides[i], sides[j])),
                        square(sub(add(sides[i], sides[j]), sides[k])))
                    for i, j, k in ((0, 1, 2), (0, 2, 1), (1, 2, 0))]
    heron = max(low for low, _ in heron_bounds), min(high for _, high in heron_bounds)
    if heron[1] <= 0 or heron[0] > heron[1]:
        return set()

    opposite_products = {a: mul(sides[1], sides[2]), b: mul(sides[0], sides[2]),
                         c: mul(sides[0], sides[1])}
    numerator = mul(sides[0], opposite_products[a])
    return {i for i in radii if labels[c][0] <= 4 * labels[i][1]
            and (intersects(opposite_products[i], heron) if i in opposite_products
                 else intersects(numerator, mul(heron, labels[i])))}


def all_shorter_labels_have_radius_witnesses(labels):
    remaining = set(range(len(labels) - 1))
    for triangle in combinations_with_replacement(range(len(labels)), 3):
        remaining.difference_update(triangle_radius_labels(labels, *triangle, remaining))
        if not remaining:
            return True
    return False


def triangle_continuation_possible(labels):
    """Check whether an extension off a unit triangle has a possible far endpoint."""
    shortest_low, shortest_high = labels[0]
    for path_low, path_high in labels[1:]:
        path_high = min(path_high, 4 * shortest_high)
        if path_low > path_high:
            continue
        for far_low, far_high in labels[1:]:
            lower_excess = far_high - shortest_low - path_low
            upper_excess = far_low - shortest_high - path_high
            if lower_excess < 0 or lower_excess**2 < 3 * shortest_low * path_low:
                continue
            if upper_excess > 0 and upper_excess**2 > 4 * shortest_high * path_high:
                continue
            return True
    return False


def equilateral_profile_possible(labels, profile):
    """Test the squared-norm identity after anchoring a shortest triangle."""
    a, b, c = profile
    differences = [square(label_difference(labels, p, q)) for p, q in combinations(profile, 2)]
    squared_spread = add(add(differences[0], differences[1]), differences[2])
    total = add(add(labels[a], labels[b]), labels[c])
    return intersects(squared_spread, scale(2, mul(labels[0], sub(total, labels[0]))))


def equilateral_separation(labels, left, right):
    """Enclose six times the shortest square times the squared separation."""
    a, b, c = left
    d, e, f = right
    horizontal = two_label_sums_difference(labels, a, e, b, d)
    vertical = two_label_sums_difference(labels, a, f, c, d)
    diagonal = two_label_sums_difference(labels, c, e, b, f)
    return add(add(square(horizontal), square(vertical)), square(diagonal))


def equilateral_continuation_dot_possible(labels, x, y):
    """Use that AX squared is shortest and XY is also a shortest edge."""
    _, b, c = x
    a, p, q = y
    shortest = labels[0]
    x_sum = sub(scale(4, shortest), add(labels[b], labels[c]))
    y_sum = sub(scale(2, add(shortest, labels[a])), add(labels[p], labels[q]))
    x_difference = label_difference(labels, c, b)
    y_difference = label_difference(labels, q, p)
    dot = add(mul(x_sum, y_sum), scale(3, mul(x_difference, y_difference)))
    return intersects(dot, scale(6, mul(shortest, labels[a])))


def continuation_side_possible(labels, path_label, first_chord, final_chord):
    """Use the Gram identity for the path and one original triangle side."""
    shortest = labels[0]
    a, g, b = labels[path_label], labels[first_chord], labels[final_chord]
    a_g = square(a) if path_label == first_chord else mul(a, g)
    left = square(add(scale(2, mul(shortest, sub(shortest, b))), a_g))
    a_shape = mul(a, sub(scale(4, shortest), a))
    g_shape = mul(g, sub(scale(4, shortest), g))
    right = square(a_shape) if path_label == first_chord else mul(a_shape, g_shape)
    return intersects(left, right)


def continuation_chord_sum_impossible(labels, long_labels):
    """Bound the sum in the strict continuation band with at least two long labels."""
    shortest_low, shortest_high = labels[0]
    second_low = labels[1][0]
    third_high = labels[2][1]
    chord_high, next_high = sorted((labels[i][1] for i in long_labels), reverse=True)[:2]
    # Equal long chords would give the exceptional ratio (1+2*cos(20 degrees))^2 > 33/4.
    if 4 * chord_high >= 33 * shortest_low:
        return False
    span = third_high - second_low
    short_sum_low = 4 * shortest_low + isqrt(12 * shortest_low**2 - 3 * span**2)
    root_high = 1 + isqrt(3 * second_low * (4 * shortest_high - second_low))
    return (2 * shortest_high * (chord_high + next_high)
            < 4 * shortest_low**2 + second_low * short_sum_low - span * root_high)


def equilateral_continuation_exclusion(labels, long_labels):
    """Keep the two continuation profiles together in one anchor frame."""
    pair_values = [scale(6, mul(labels[0], interval)) for interval in labels]
    pair_values[0] = scale(6, square(labels[0]))
    cases = []
    for b, c in combinations_with_replacement((1, 2), 2):
        x = (0, b, c)
        if not equilateral_profile_possible(labels, x):
            continue
        for y in product((1, 2), long_labels, long_labels):
            if (equilateral_profile_possible(labels, y)
                    and continuation_side_possible(labels, y[0], b, y[1])
                    and continuation_side_possible(labels, y[0], c, y[2])
                    and equilateral_continuation_dot_possible(labels, x, y)
                    and intersects(equilateral_separation(labels, x, y), pair_values[0])):
                cases.append((x, y))
    if not cases:
        return "no jointly realizable shortest-triangle continuation"

    profiles = [p for p in product(range(len(labels)), repeat=3)
                if equilateral_profile_possible(labels, p)]
    for x, y in cases:
        count = 0
        for profile in profiles:
            if profile in (x, y):
                continue
            to_x = equilateral_separation(labels, x, profile)
            to_y = equilateral_separation(labels, y, profile)
            if (any(intersects(to_x, p) for p in pair_values)
                    and any(intersects(to_y, p) for p in pair_values)):
                count += 1
                if count == 12:
                    return None
    return "shortest-triangle continuation has too few compatible profiles"


def exclude_eight_label_box(diameter, labels):
    """Return the first geometric or moment obstruction throughout a box."""
    smallest_low, smallest_high = labels[0]
    if 8 * smallest_low > diameter:
        return "minimum too large"
    if smallest_low + labels[-2][0] >= diameter:
        return "second-largest too close to diameter"
    excess = labels[1][0] - 2 * smallest_high
    if excess > 0 and excess**2 > 3 * smallest_high**2:
        return "first gap too large"
    if any(left[1] * 4 < right[0] for left, right in zip(labels[1:], labels[2:])):
        return "later gap too large"
    if 4 * smallest_high <= labels[2][0] and 12 * smallest_high <= labels[3][0]:
        return "shortest-distance component obstruction"
    if moment_impossible(diameter, labels):
        return "planar moments impossible"
    second_high = labels[1][1]
    gap_from_sum = labels[2][0] - smallest_high - second_high
    if gap_from_sum > 0 and gap_from_sum**2 > 4 * smallest_high * second_high:
        return "third length exceeds sum of first two"
    if labels[2][0] > 4 * smallest_high:
        # The shortest-radius triangle can use only the first two chord labels.
        gap_upper = labels[1][1] - 2 * smallest_low
        ratio_three = intersects(labels[1], scale(3, labels[0]))
        ratio_maximum = gap_upper >= 0 and gap_upper**2 >= 3 * smallest_low**2
        if not ratio_three and not ratio_maximum:
            return "two shortest chord labels incompatible"
        # With ratio three alone, the fourth-label threshold is lower by d1.
        fourth_base = 5 if ratio_maximum else 4
        fourth_excess = labels[3][0] - fourth_base * smallest_high
        if fourth_excess > 0 and fourth_excess**2 > 12 * smallest_high**2:
            return "zigzag component obstruction"
    third_high = labels[2][1]
    if third_high < 3 * smallest_low and labels[3][0] > 4 * smallest_high:
        return "shortest star requires a longer chord"
    fourth_excess = labels[3][0] - second_high - third_high
    if fourth_excess > 0 and fourth_excess**2 > 4 * second_high * third_high:
        return "fourth length exceeds sum of second and third"
    fourth_excess = labels[3][0] - smallest_high - third_high
    if (3 * smallest_high <= labels[2][0] and third_high <= 4 * smallest_low
            and fourth_excess > 0 and fourth_excess**2 > 4 * smallest_high * third_high):
        return "middle band fourth-length obstruction"
    second_low = labels[1][0]
    continuation_labels = None
    if second_low > 3 * smallest_high:
        for i, ordinal in enumerate(("fifth", "sixth", "seventh", "eighth"), start=3):
            last_short_high = labels[i][1]
            continuation_excess = last_short_high - smallest_low - second_low
            gap_excess = labels[i + 1][0] - smallest_high - last_short_high
            continuation_forbidden = (
                continuation_excess < 0 or continuation_excess**2 < 3 * smallest_low * second_low
            )
            gap_wide = gap_excess > 0 and gap_excess**2 > 4 * smallest_high * last_short_high
            if continuation_forbidden and gap_wide:
                return f"{ordinal} gap bounds shortest-edge components"
        if not triangle_continuation_possible(labels):
            return "shortest triangle cannot be extended twice"
        if third_high < 4 * smallest_low and 4 * smallest_high < labels[3][0]:
            continuation_labels = []
            for i, (low, high) in enumerate(labels[3:], start=3):
                if high * smallest_high < (second_low - smallest_high)**2:
                    continue
                upper_excess = low - smallest_high - third_high
                if upper_excess > 0 and upper_excess**2 >= 4 * smallest_high * third_high:
                    continue
                continuation_labels.append(i)
            if len(continuation_labels) <= 1:
                return "equal continuation chords cannot reach the required multiplicities"
            if continuation_chord_sum_impossible(labels, continuation_labels):
                return "continuation chords have insufficient sum"
    if not all_shorter_labels_have_radius_witnesses(labels):
        return "required circumradius impossible"
    if continuation_labels is not None:
        return equilateral_continuation_exclusion(labels, continuation_labels)
    return None


def anchor_candidates(scale_factor, labels, first, second, count):
    """Enclose candidate coordinates, measured relative to a highest anchor."""
    horizontal = add(singleton(scale_factor), label_difference(labels, first, second))
    height = sub(scale(4 * scale_factor, labels[first]), square(horizontal))

    # Rings around a diameter endpoint bound the maximal height from below.
    if count - 1 >= 2 * len(labels):
        minimum_height = 2 * scale_factor * labels[0][0]
    elif count - 1 > len(labels):
        minimum_height = scale_factor * labels[0][0]
    else:
        # The closest consecutive x coordinates differ by at most 1/(n-1).
        gaps = (count - 1) ** 2
        minimum_height = (gaps * scale_factor * labels[0][0] - scale_factor**2) // gaps
    height = max(height[0], 0, minimum_height), height[1]
    if height[1] <= 0 or height[0] > height[1]:
        return horizontal, height, []

    candidates = []
    vertical_range = -height[1], height[1]
    twice_labels = [scale(2 * scale_factor, label) for label in labels]
    for a, b in product(range(len(labels)), repeat=2):
        u = add(singleton(scale_factor), label_difference(labels, a, b))
        square_rhs = mul(height, sub(scale(4 * scale_factor, labels[a]), square(u)))
        if square_rhs[1] < 0:
            continue
        horizontal_product = mul(horizontal, u)
        w_before_third = sub(add(twice_labels[a], twice_labels[first]), horizontal_product)
        for c, label in enumerate(twice_labels):
            if c == first:
                w = sub(twice_labels[a], horizontal_product)
            elif c == a:
                w = sub(twice_labels[first], horizontal_product)
            else:
                w = sub(w_before_third, label)
            w = max(w[0], vertical_range[0]), min(w[1], vertical_range[1])
            if w[0] <= w[1] and intersects(square(w), square_rhs):
                candidates.append((w, (a, b, c)))
    return horizontal, height, candidates


def compatible_labels(left, right, horizontal, height, diameter, labels, label_ranges):
    """Return a bit mask of labels a pair might realize somewhere in the box."""
    w_left, (a, b, c) = left
    w_right, (d, e, f) = right
    u_delta = two_label_sums_difference(labels, a, e, b, d)
    k_delta = two_label_sums_difference(labels, a, f, c, d)
    w_delta = sub(scale(2 * diameter, k_delta), mul(horizontal, u_delta))
    old_w_delta = sub(w_left, w_right)
    w_delta = max(w_delta[0], old_w_delta[0]), min(w_delta[1], old_w_delta[1])
    if w_delta[0] > w_delta[1]:
        return 0

    # Bound delta_u^2 + delta_w^2/T before comparing with 4*D times a label.
    # Cross multiplication uses only integers and allows a zero lower bound on T.
    u_low, u_high = square(u_delta)
    w_low, w_high = square(w_delta)
    t_low, t_high = height
    return sum(1 << i for i, (low, high) in enumerate(label_ranges)
               if u_low * t_high + w_low <= high * t_high
               and u_high * t_low + w_high >= low * t_low)


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask -= bit


def possible_clique(neighbors, edge_labels, candidates, fixed_labels, needed, minimum):
    """Return a clique surviving all necessary multiplicity bounds, if any."""
    degrees = (1 << len(candidates)) - 1
    while True:
        trimmed = sum(1 << v for v in bits(degrees)
                      if (degrees & neighbors[v]).bit_count() >= needed - 1)
        if trimmed.bit_count() < needed:
            return None
        if trimmed == degrees:
            break
        degrees = trimmed

    diameter = len(minimum) - 1
    diameter_limit = comb(needed + 3, 2) - sum(minimum)
    maximum = [fixed_labels.count(i) for i in range(len(minimum))]

    def search(available, chosen, upper_counts, forced_diameters):
        missing = needed - len(chosen)
        if (available.bit_count() < missing or forced_diameters > diameter_limit
                or any(upper + 3 * missing + missing * len(chosen) + comb(missing, 2) < lower
                       for upper, lower in zip(upper_counts, minimum))):
            return None
        if missing == 0:
            return chosen

        while available.bit_count() >= missing:
            bit = available & -available
            available -= bit
            vertex = bit.bit_length() - 1
            new_counts = upper_counts.copy()
            new_forced = forced_diameters
            for label in candidates[vertex][1]:
                new_counts[label] += 1
                new_forced += label == diameter
            for previous in chosen:
                mask = edge_labels[previous][vertex]
                for label in bits(mask):
                    new_counts[label] += 1
                new_forced += mask == 1 << diameter
            result = search(available & neighbors[vertex], chosen + (vertex,),
                            new_counts, new_forced)
            if result is not None:
                return result
        return None

    return search(degrees, (), maximum, maximum[diameter])


def check_box(box, count=17, earlier_labels_common=True, graph_limit=None):
    """Test the ordered palettes in a box, which may have overlapping intervals."""
    assert all(0 < low <= high <= 1 for low, high in box)
    assert box[-1] == (1, 1)

    scale_factor = lcm(*(endpoint.denominator for label in box for endpoint in label))
    labels = [tuple(int(endpoint * scale_factor) for endpoint in label) for label in box]
    if count == 17 and earlier_labels_common and len(labels) == 8:
        exclusion = exclude_eight_label_box(scale_factor, labels)
        if exclusion is not None:
            return None, Counter({exclusion: 1})

    needed = count - 3
    minimum = [count + 1 if earlier_labels_common else 0] * (len(labels) - 1) + [0]
    ranges = [scale(4 * scale_factor, label) for label in labels]
    stats = Counter()
    for a, b in combinations_with_replacement(range(len(labels)), 2):
        horizontal, height, candidates = anchor_candidates(scale_factor, labels, a, b, count)
        stats["anchor choices"] += 1
        stats["largest candidate list"] = max(stats["largest candidate list"], len(candidates))
        if len(candidates) < needed:
            continue
        if graph_limit is not None and len(candidates) > graph_limit:
            stats["graphs deferred"] += 1
            return (a, b, ()), stats

        stats["constructed graphs"] += 1
        size = len(candidates)
        neighbors = [0] * size
        edge_labels = [[0] * size for _ in candidates]
        for i, j in combinations(range(size), 2):
            mask = compatible_labels(candidates[i], candidates[j], horizontal, height,
                                     scale_factor, labels, ranges)
            if mask:
                neighbors[i] |= 1 << j
                neighbors[j] |= 1 << i
                edge_labels[i][j] = edge_labels[j][i] = mask

        fixed_labels = (a, b, len(labels) - 1)
        clique = possible_clique(neighbors, edge_labels, candidates, fixed_labels, needed, minimum)
        if clique is not None:
            return (a, b, tuple(candidates[v][1] for v in clique)), stats

    return None, stats


def around(labels, radius):
    return [(label - radius, label + radius) for label in labels[:-1]] + [(1, 1)]


def merge_stats(target, stats):
    for statistic, value in stats.items():
        if statistic == "largest candidate list":
            target[statistic] = max(target[statistic], value)
        else:
            target[statistic] += value


def bisect_box(box, anchors, split_first=None):
    """Split the widest nonfinal interval, preferring a witness anchor on ties."""
    index = max(range(split_first if split_first is not None else len(box) - 1),
                key=lambda i: (box[i][1] - box[i][0], i in anchors))
    low, high = box[index]
    midpoint = (low + high) * Fraction(1, 2)
    return (box[:index] + [(low, midpoint)] + box[index + 1:],
            box[:index] + [(midpoint, high)] + box[index + 1:])


def cover_box(box, max_depth, graph_limit=None, split_first=None):
    """Certify binary leaves and count unresolved volume in units of 2^-max_depth."""
    pending = [(box, 0)]
    unresolved_units = 0
    totals = Counter()
    while pending:
        current, depth = pending.pop()
        survivor, stats = check_box(current, graph_limit=graph_limit)
        merge_stats(totals, stats)
        if survivor is None:
            totals["certified leaves"] += 1
        elif depth == max_depth:
            unresolved_units += 1
            totals["undecided leaves"] += 1
        else:
            left, right = bisect_box(current, survivor[:2], split_first)
            pending.extend(((right, depth + 1), (left, depth + 1)))
            totals["subdivisions"] += 1
    return unresolved_units, totals


def self_test():
    # A unit square has a real configuration in both boxes. The surviving
    # image has one non-anchor vertex and realizes both exact labels.
    square_palette = [Fraction(1, 2), Fraction(1)]
    for radius in (Fraction(0), Fraction(1, 16384)):
        box = around(square_palette, radius)
        assert check_box(box, count=4, earlier_labels_common=False)[0] is not None

    # The grid exercises a nontrivial pair graph and the exact clique path.
    grid = list(product(range(3), repeat=2))
    distances = {Fraction((x - u) ** 2 + (y - v) ** 2, 8)
                 for (x, y), (u, v) in combinations(grid, 2)}
    for radius in (Fraction(0), Fraction(1, 16384), Fraction(1, 14)):
        box = around(sorted(distances), radius)
        assert check_box(box, count=9, earlier_labels_common=False)[0] is not None
    box = around(sorted(distances), Fraction(1, 16384))
    assert check_box(box, count=9)[0] is None

    short_palette = [Fraction(i, 8) for i in range(1, 9)]
    for radius in (Fraction(0), Fraction(1, 16384)):
        assert check_box(around(short_palette, radius))[0] is None

    cases = [
        ([13, 21, 34, 45, 52, 60, 75, 100], "minimum too large"),
        ([7, 21, 34, 45, 52, 60, 93, 100], "second-largest too close to diameter"),
        ([4, 15, 34, 45, 52, 60, 75, 100], "first gap too large"),
        ([1, 2, 9, 30, 40, 60, 75, 100], "later gap too large"),
        ([12, 43, 81, 82, 83, 84, 85, 100], "planar moments impossible"),
    ]
    for palette, expected in cases:
        assert exclude_eight_label_box(100, [singleton(value) for value in palette]) == expected

    for labels, triangle, radius in (
            ([1, 3], (1, 1, 1), 0),
            ([1, 2, 4], (1, 1, 2), 0),
            ([1, 3, 4], (0, 1, 2), 0),
            ([25, 36, 64, 100], (1, 2, 3), 0)):
        assert triangle_radius_labels([singleton(label) for label in labels],
                                      *triangle, {radius}) == {radius}

    moment_center = [Fraction(value, 100) for value in (12, 43, 81, 82, 83, 84, 85, 100)]
    result, stats = check_box(around(moment_center, Fraction(1, 1000)))
    assert result is None and stats["planar moments impossible"] == 1

    boxes = [(Fraction(i, 16), Fraction(i + 1, 16)) for i in range(1, 8)] + [(1, 1)]
    left, right = bisect_box(boxes, (3, 5))
    assert left[:3] == right[:3] == boxes[:3] and left[4:] == right[4:] == boxes[4:]
    assert left[3][0] == boxes[3][0] and right[3][1] == boxes[3][1]
    assert left[3][1] == right[3][0] == sum(boxes[3]) / 2

    slab_box = [(4, 5), (9, 11), (21, 24), (30, 35), (40, 47), (52, 61), (69, 80), (100, 100)]
    assert exclude_eight_label_box(100, slab_box) == "two shortest chord labels incompatible"
    sparse_short_edges = [singleton(value) for value in (4, 12, 32, 43, 55, 66, 79, 100)]
    assert exclude_eight_label_box(100, sparse_short_edges) == "third length exceeds sum of first two"
    wide_rectangle = [(1, 40), (40, 140), (250, 540), (540, 655),
                      (655, 770), (770, 885), (885, 1000), (1000, 1000)]
    assert exclude_eight_label_box(1000, wide_rectangle) == "shortest-distance component obstruction"
    relative_gap_rectangle = [(45, 50), (130, 150), (200, 360), (600, 650),
                              (650, 730), (730, 860), (860, 1000), (1000, 1000)]
    assert (
        exclude_eight_label_box(1000, relative_gap_rectangle) == "shortest-distance component obstruction"
    )
    for second, fourth in (((150, 190), (440, 490)), ((148, 156), (390, 410))):
        zigzag_box = [(50, 51), second, (210, 290), fourth, (490, 630),
                      (630, 800), (800, 1000), (1000, 1000)]
        assert exclude_eight_label_box(1000, zigzag_box) == "zigzag component obstruction"

    shortest_star_box = [(80, 85), (120, 130), (200, 210), (360, 400),
                         (470, 530), (600, 660), (740, 820), (1000, 1000)]
    assert exclude_eight_label_box(1000, shortest_star_box) == "shortest star requires a longer chord"
    two_short_component_box = [(38, 44), (45, 64), (135, 150), (410, 500),
                               (500, 650), (650, 820), (820, 1000), (1000, 1000)]
    assert (exclude_eight_label_box(1000, two_short_component_box)
            == "fourth length exceeds sum of second and third")

    isolated_triangles_box = [(45, 46), (60, 65), (162, 164), (390, 410),
                              (410, 580), (580, 780), (780, 1000), (1000, 1000)]
    band_obstruction = "middle band fourth-length obstruction"
    assert exclude_eight_label_box(1000, isolated_triangles_box) == band_obstruction
    # Chord squares 36/25, 18/5, 18/5 have circumradius one, while
    # no witness with a unit chord has that radius for the same palette.
    isolated_triangle_example = [singleton(value) for value in (25, 36, 90)]
    assert triangle_radius_labels(isolated_triangle_example, 1, 2, 2, {0}) == {0}
    assert all(not triangle_radius_labels(isolated_triangle_example, 0, b, c, {0})
               for b, c in combinations_with_replacement(range(3), 2))
    three_times_second_box = [(450, 460), (1350, 1380), (1510, 1550), (3800, 4500),
                             (4500, 5800), (5800, 7800), (7800, 10000), (10000, 10000)]
    assert exclude_eight_label_box(10000, three_times_second_box) == band_obstruction
    axial_only_box = [(450, 460), (600, 650), (1670, 1720), (4000, 4250),
                      (4250, 5800), (5800, 7800), (7800, 10000), (10000, 10000)]
    assert exclude_eight_label_box(10000, axial_only_box) == band_obstruction
    plus_branch_box = [(870, 880), (3110, 3140), (3360, 3400), (8000, 8300),
                       (8300, 11600), (11600, 15600), (15600, 20000), (20000, 20000)]
    plus_branch_chords = [singleton(value) for value in (7, 25, 27)]
    assert triangle_radius_labels(plus_branch_chords, 0, 1, 2, {0}) == {0}
    assert exclude_eight_label_box(20000, plus_branch_box) == band_obstruction
    lower_branch_box = [(43, 44), (98, 102), (166, 170), (390, 470),
                        (470, 600), (600, 790), (790, 1000), (1000, 1000)]
    lower_branch_chords = [singleton(value) for value in (7, 16, 27)]
    assert triangle_radius_labels(lower_branch_chords, 0, 1, 2, {0}) == {0}
    assert exclude_eight_label_box(1000, lower_branch_box) == band_obstruction
    lower_face_box = [(45, 46), (85, 92), (138, 147), (360, 420),
                      (420, 580), (580, 780), (780, 1000), (1000, 1000)]
    upper_face_box = [(43, 44), (128, 135), (164, 172), (400, 490),
                      (490, 620), (620, 800), (800, 1000), (1000, 1000)]
    assert exclude_eight_label_box(1000, lower_face_box) == band_obstruction
    assert exclude_eight_label_box(1000, upper_face_box) == band_obstruction
    small_fourth_gap_box = [(35, 36), (124, 131), (135, 139), (150, 170),
                           (365, 490), (490, 720), (720, 1000), (1000, 1000)]
    wider_fourth_ratio_box = [(295, 305), (1050, 1090), (1140, 1170), (2140, 2300),
                              (4320, 5800), (5800, 7600), (7600, 10000), (10000, 10000)]
    assert exclude_eight_label_box(1000, small_fourth_gap_box) == "fifth gap bounds shortest-edge components"
    assert (exclude_eight_label_box(10000, wider_fourth_ratio_box)
            == "fifth gap bounds shortest-edge components")
    sixth_gap_box = [(60, 62), (216, 224), (232, 239), (276, 332),
                     (348, 432), (840, 1200), (1200, 2000), (2000, 2000)]
    seventh_gap_box = [(308, 312), (1105, 1115), (1185, 1210), (1400, 1600),
                       (1700, 1900), (1950, 2200), (4300, 6000), (10000, 10000)]
    assert exclude_eight_label_box(2000, sixth_gap_box) == "sixth gap bounds shortest-edge components"
    assert exclude_eight_label_box(10000, seventh_gap_box) == "seventh gap bounds shortest-edge components"
    continuation_gap_box = [(60, 62), (216, 224), (232, 239), (320, 380),
                            (410, 450), (560, 670), (670, 1700), (2000, 2000)]
    equal_chords_box = [(157, 158), (560, 565), (605, 610), (1265, 1330),
                        (1425, 1800), (1800, 2800), (2800, 4200), (5000, 5000)]
    eighth_gap_box = [(40, 41), (143, 148), (153, 159), (180, 210),
                      (215, 240), (245, 266), (270, 299), (1000, 1000)]
    assert exclude_eight_label_box(2000, continuation_gap_box) == "shortest triangle cannot be extended twice"
    equal_chords_reason = "equal continuation chords cannot reach the required multiplicities"
    assert exclude_eight_label_box(5000, equal_chords_box) == equal_chords_reason
    assert exclude_eight_label_box(1000, eighth_gap_box) == "eighth gap bounds shortest-edge components"
    exceptional_ratio_box = [(315, 316), (1112, 1117), (1220, 1227), (2609, 2624),
                             (2850, 3600), (3600, 5600), (5600, 8400), (10000, 10000)]
    fifth_gap_boundary_box = [(32000, 32400), (113000, 115000), (124000, 127449),
                             (265500, 269000), (288369, 360000), (360000, 560000),
                             (560000, 850000), (1000000, 1000000)]
    assert exclude_eight_label_box(10000, exceptional_ratio_box) == equal_chords_reason
    assert exclude_eight_label_box(1000000, fifth_gap_boundary_box) == equal_chords_reason
    one_medium_box = [(315, 316), (1112, 1117), (1220, 1227), (1730, 1900),
                      (2609, 2624), (2850, 3700), (3700, 8000), (10000, 10000)]
    two_media_box = [(315, 316), (1112, 1117), (1220, 1227), (1600, 1900),
                     (1930, 1980), (2609, 2624), (2850, 6000), (10000, 10000)]
    assert exclude_eight_label_box(10000, one_medium_box) == equal_chords_reason
    assert exclude_eight_label_box(10000, two_media_box) == equal_chords_reason
    continuation_labels = [singleton(value) for value in (49, 175, 189, 364, 399)]
    x, y = (0, 1, 2), (1, 4, 3)
    assert all(equilateral_profile_possible(continuation_labels, p) for p in (x, y))
    assert continuation_side_possible(continuation_labels, 1, 1, 4)
    assert continuation_side_possible(continuation_labels, 1, 2, 3)
    assert equilateral_continuation_dot_possible(continuation_labels, x, y)
    assert equilateral_separation(continuation_labels, x, y) == singleton(6 * 49**2)
    assert not continuation_chord_sum_impossible(continuation_labels, (3, 4))

    # Shortest-normalized ratio boxes, independent of all later squared labels.
    # The sixth ratio is at least nine, above the upper continuation endpoint.
    for short_ratios in (
            [(3390, 3410), (3420, 3990), (5810, 5910), (7610, 7720)],
            [(3340, 3360), (3370, 3990), (5570, 5670), (7540, 7630)]):
        unit = 1000
        second, third, first_chord, second_chord = short_ratios
        assert 3 * unit < second[0] < second[1] < third[0] < third[1] < 4 * unit
        assert 4 * unit < first_chord[0] < first_chord[1] < second_chord[0] < second_chord[1]
        assert (second[1] - unit)**2 <= first_chord[0] * unit
        upper_excess = second_chord[1] - unit - third[0]
        assert upper_excess > 0 and upper_excess**2 < 4 * unit * third[0]
        assert continuation_chord_sum_impossible([singleton(unit), *short_ratios], (3, 4))

    incompatible_labels = [singleton(value) for value in (49, 175, 189, 399, 409)]
    assert continuation_side_possible(incompatible_labels, 1, 1, 3)
    assert continuation_side_possible(incompatible_labels, 1, 2, 4)
    assert (equilateral_continuation_exclusion(incompatible_labels, [3, 4])
            == "no jointly realizable shortest-triangle continuation")
    incompatible_continuation_box = [
        (3149, 3151), (11045, 11255), (12145, 12155), (23459, 25668),
        (25780, 26340), (29000, 39000), (39000, 99888), (100000, 100000),
    ]
    too_few_profiles_box = [
        (3149, 3151), (11245, 11255), (12143, 12155), (23390, 23410),
        (25140, 25660), (28000, 32012), (32045, 40100), (100000, 100000),
    ]
    assert (exclude_eight_label_box(100000, incompatible_continuation_box)
            == "no jointly realizable shortest-triangle continuation")
    assert (exclude_eight_label_box(100000, too_few_profiles_box)
            == "shortest-triangle continuation has too few compatible profiles")

    # In the two-short-edge decomposition the internal pairs must host both
    # common labels. Cross pairs occur only at the third length.
    edge_maximum = 0
    for block_count in range(1, 9):
        for sizes in combinations_with_replacement(range(2, 8), block_count):
            singletons = 17 - sum(sizes)
            internal = sum(comb(size, 2) for size in sizes)
            if singletons < 0 or internal < 36:
                continue
            attachments = (2 * sizes.count(2) * min(singletons, 2)
                           + (3 * sizes.count(3) + 4 * sizes.count(4)) * min(singletons, 1))
            edge_maximum = max(edge_maximum, internal + comb(singletons, 2) + attachments)
    assert edge_maximum == 45

    # At the new boundaries, no (1, 2, 4) triangle has squared radius 2,
    # and the triangular lattice cannot realize squared length 6.
    for a, b, c in combinations_with_replacement((1, 2, 4), 3):
        heron = 2 * (a * b + b * c + c * a) - a * a - b * b - c * c
        assert heron <= 0 or a * b * c != 2 * heron
    assert all((x * x + x * y + y * y) % 9 != 6
               for x, y in product(range(9), repeat=2))

    # Exact lattice control for the possible two-distance components around a unit edge.
    def lattice_square(left, right):
        x, y = left[0] - right[0], left[1] - right[1]
        return x * x + x * y + y * y

    anchors = ((0, 0), (1, 0))
    extra = [p for p in product(range(-2, 3), repeat=2)
             if all(lattice_square(p, q) in (1, 3) for q in anchors)]
    assert len(extra) == 6
    assert not any(all(lattice_square(p, q) in (1, 3) for p, q in combinations(triple, 2))
                   for triple in combinations(extra, 3))
    unit_counts = {sum(lattice_square(p, q) == 1 for p, q in combinations(anchors + (u, v), 2))
                   for u, v in combinations(extra, 2) if lattice_square(u, v) in (1, 3)}
    assert unit_counts == {3, 5}

    unit_steps = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))
    diamond = anchors + ((0, 1), (1, -1))
    for x, y in diamond:
        for dx, dy in unit_steps:
            neighbor = (x + dx, y + dy)
            if neighbor not in diamond:
                assert any(lattice_square(neighbor, q) == 4 for q in diamond)

    outer_sites = ((-1, -1), (3, -1), (-1, 3))
    assert all(lattice_square(p, q) == 16 for p, q in combinations(outer_sites, 2))
    assert [tuple(lattice_square(p, q) for q in diamond) for p in outer_sites] == [
        (3, 7, 7, 4), (7, 3, 7, 4), (7, 7, 3, 12)
    ]
    assert 16 not in [k * k - (k * k) // 4 for k in range(1, 17)]

    degree_three_choice = [singleton(value) for value in (2, 3, 5, 8, 25, 50, 75, 100)]
    assert exclude_eight_label_box(100, degree_three_choice) == "required circumradius impossible"

    overlapping = [(Fraction(1, 100), Fraction(9, 10))] * 7 + [(1, 1)]
    unresolved, stats = cover_box(overlapping, 1)
    assert unresolved == stats["subdivisions"] == stats["certified leaves"] == 1
    deferred, stats = cover_box(overlapping, 0, graph_limit=32)
    assert deferred == stats["graphs deferred"] == stats["undecided leaves"] == 1

    print("interval self-test passed")


def parse_interval(value):
    try:
        low, high = map(Fraction, value.split(":"))
    except (ValueError, ZeroDivisionError) as exc:
        raise argparse.ArgumentTypeError("use LOW:HIGH with rational endpoints") from exc
    if not 0 < low < high <= 1:
        raise argparse.ArgumentTypeError("require 0 < LOW < HIGH <= 1")
    return low, high


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--denominator", type=int, help="enumerate eight-label centers up to D")
    mode.add_argument("--box", type=parse_interval, nargs=7, metavar="LOW:HIGH",
                      help="test an explicit box with final label fixed at one")
    parser.add_argument("--radius", type=Fraction, default=Fraction(1, 16384))
    parser.add_argument("--split-depth", type=int, default=0,
                        help="bisect each undecided box to at most this depth")
    parser.add_argument("--graph-limit", type=int,
                        help="defer graphs above this many vertices for subdivision")
    parser.add_argument("--split-first", type=int, choices=range(1, 8),
                        help="allow subdivision only in this many initial labels")
    args = parser.parse_args()
    if args.self_test:
        self_test()
    if args.split_depth < 0 or (args.graph_limit is not None and args.graph_limit < 14):
        parser.error("require nonnegative split depth and graph limit at least 14")
    if args.box is not None:
        unresolved, stats = cover_box(args.box + [(1, 1)], args.split_depth,
                                      args.graph_limit, args.split_first)
        volume = prod(high - low for low, high in args.box)
        unresolved_fraction = Fraction(unresolved, 1 << args.split_depth)
        for statistic, value in stats.items():
            print(f"{statistic}: {value:,}")
        print(f"initial rectangular volume: {volume}")
        print(f"certified rectangular volume: {volume * (1 - unresolved_fraction)}")
        print(f"unresolved volume fraction: {unresolved_fraction}")
        return
    if args.denominator is None:
        return
    if args.denominator < 8 or not 0 <= 2 * args.radius < Fraction(1, args.denominator):
        parser.error("require D >= 8 and radius in [0, 1/(2D))")
    if args.split_depth and not args.radius:
        parser.error("a positive split depth requires a positive radius")

    totals = Counter()
    undecided = []
    for denominator in range(8, args.denominator + 1):
        for numerators in combinations(range(1, denominator), 7):
            center = tuple(Fraction(i, denominator) for i in (*numerators, denominator))
            if lcm(*(label.denominator for label in center)) != denominator:
                continue
            remaining, stats = cover_box(around(center, args.radius), args.split_depth,
                                         args.graph_limit, args.split_first)
            totals["boxes"] += 1
            totals["excluded"] += remaining == 0
            totals["undecided volume units"] += remaining
            if remaining:
                undecided.append((numerators, denominator))
            merge_stats(totals, stats)
    print(f"D <= {args.denominator}, radius = {args.radius}, split depth = {args.split_depth}")
    for statistic, value in totals.items():
        print(f"{statistic}: {value:,}")
    print(f"undecided boxes: {len(undecided):,}")
    print(f"undecided volume in initial-box units: {Fraction(totals['undecided volume units'], 1 << args.split_depth)}")
    for numerators, denominator in undecided[:10]:
        print(f"  {(*numerators, denominator)}/{denominator}")


if __name__ == "__main__":
    main()
