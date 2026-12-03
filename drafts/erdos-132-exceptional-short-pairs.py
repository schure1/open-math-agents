"""Certify short cross-distances between components at the exceptional ratio 2+sqrt(3)."""
from collections import Counter
from fractions import Fraction
from importlib import import_module
from itertools import combinations, combinations_with_replacement, permutations, product

interval = import_module("erdos-132-n17-one-free-label")
shared_cap = import_module("erdos-132-axial-five-anchors").shared_cap
Q = interval.Q
sqrt3 = interval.sqrt_interval((3 * Q, 3 * Q))
half = interval.enclose(Fraction(1, 2))
height = interval.mul(half, sqrt3)
three = (3 * Q, 3 * Q)
short = (three, interval.add((2 * Q, 2 * Q), sqrt3))
long_start = 4 * Q

triangle = [(interval.zero, height), (interval.neg(half), interval.zero), (half, interval.zero)]
top_leaf = (interval.zero, interval.add(height, interval.one))
slant = interval.add(half, height)
triangle_leaves = [top_leaf, (interval.neg(slant), interval.neg(half)), (slant, interval.neg(half))]
rhombus = triangle + [(interval.zero, interval.neg(height))]
rhombus_leaves = [top_leaf, (interval.zero, interval.neg(top_leaf[1]))]
shapes = {f"T{k}": triangle + triangle_leaves[:k] for k in range(4)}
shapes.update({f"R{k}": rhombus + rhombus_leaves[:k] for k in range(3)})


def could_be_short(squared_distance):
    return any(interval.meets(squared_distance, value) for value in short)


def allowed(squared_distance):
    return squared_distance[1] > long_start or could_be_short(squared_distance)


def motion(vertices, i, j, origin, image):
    """Enclose the direct isometry taking vertices i,j to origin,image."""
    delta = interval.vsub(vertices[j], vertices[i])
    target = interval.vsub(image, origin)
    norm = interval.dot(delta, delta)
    rotation = (
        interval.div(interval.dot(delta, target), norm),
        interval.div(interval.wedge(delta, target), norm),
    )
    return [
        interval.vadd(origin, interval.cmul(rotation, interval.vsub(v, vertices[i])))
        for v in vertices
    ]


def wedges(anchors):
    """Find boxes for a pivot with at least two short chords to the anchors."""
    candidates = []
    for a, b in combinations(anchors, 2):
        for r, s in product(short, repeat=2):
            for point in interval.circles(a, b, r, s):
                if all(allowed(interval.square_dist(point, c)) for c in anchors):
                    candidates.append(point)
    return interval.merge_sites(candidates)


def census(first, second):
    """Place two marked vertices of the second component and bound every cross chord."""
    anchors, moving = shapes[first], shapes[second]
    known = [interval.one, *short]
    known.extend(
        interval.square_dist(x, y)
        for component in (anchors, moving) for x, y in combinations(component, 2)
    )
    histogram = Counter()
    star_cap = 0
    poses = []
    for pivot in wedges(anchors):
        pivot_distances = [interval.square_dist(pivot, c) for c in anchors]
        star_cap = max(star_cap, sum(map(could_be_short, pivot_distances)))
        if len(interval.groups(known + pivot_distances)) > 8:
            continue
        for i, j in permutations(range(len(moving)), 2):
            separation = interval.square_dist(moving[i], moving[j])
            for anchor, value in product(anchors, short):
                for image in interval.circles(pivot, anchor, separation, value):
                    image_distances = [interval.square_dist(image, x) for x in anchors]
                    if not all(map(allowed, image_distances)):
                        continue
                    if len(interval.groups(known + pivot_distances + image_distances)) > 8:
                        continue
                    moved = motion(moving, i, j, pivot, image)
                    cross_distances = [
                        interval.square_dist(v, x) for v in moved for x in anchors
                    ]
                    if not all(map(allowed, cross_distances)):
                        continue
                    count = sum(map(could_be_short, cross_distances))
                    if count <= min(len(anchors), len(moving)):
                        continue
                    labels = interval.groups(known + cross_distances)
                    if len(labels) <= 8:
                        histogram[len(labels)] += 1
                        poses.append((anchors + moved, labels, count))
    return star_cap, histogram, poses


def completion_cap(points, labels):
    slots = 8 - len(labels)
    assert slots in (0, 1)
    # With one free long label, an exterior point has at least two prescribed
    # chords. Otherwise all vertices of one of the disjoint unit triangles
    # would lie on its free circle, forcing the squared radius to be 1/3.
    pairs = list(combinations(points, 2)) if slots else [(points[0], points[1])]
    candidates = [
        point for a, b in pairs for r, s in product(labels, repeat=2)
        for point in interval.circles(a, b, r, s)
    ]
    # Each candidate box has diameter strictly below the minimum distance.
    assert all(sum((hi - lo)**2 for lo, hi in box) < Q**2 for box in candidates)
    return shared_cap(points, labels, candidates, 17 - len(points), slots)


def shape_profiles():
    """One rhombus component and two, three or four triangle components on 17 sites."""
    for triangle_count in (2, 3, 4):
        for rhombus_leaves in range(3):
            for triangle_leaves in combinations_with_replacement(range(4), triangle_count):
                profile = (f"R{rhombus_leaves}",) + tuple(f"T{k}" for k in triangle_leaves)
                if sum(len(shapes[s]) for s in profile) == 17:
                    yield profile


def verify():
    profiles = list(shape_profiles())
    assert len(shapes) == 7 and len(profiles) == 12
    ordered_pairs = {
        ordered for row in profiles for a, b in combinations(row, 2)
        for ordered in ((a, b), (b, a))
    }
    star_caps = {}
    total_bounds = Counter()
    for a, b in sorted(ordered_pairs):
        stars, _, poses = census(a, b)
        star_caps[a, b] = stars
        for points, labels, _ in poses:
            total = len(points) + completion_cap(points, labels)[1]
            assert total <= 11
            total_bounds[total] += 1

    by_triangles = {}
    for row in profiles:
        triangle_count = len(row) - 1
        capacity = sum(
            max(min(len(shapes[a]), len(shapes[b])), star_caps[a, b], star_caps[b, a])
            for a, b in combinations(row, 2)
        )
        # Distances 3 and 2+sqrt(3) together occur at least 36 times. The
        # components supply one long diagonal and two pairs per attached leaf.
        leaves = 13 - 3 * triangle_count
        required = 36 - 1 - 2 * leaves
        assert capacity < required
        by_triangles.setdefault(triangle_count, []).append(capacity)
        print(row, "short cross pairs required / available:", required, capacity)
    assert {m: max(row) for m, row in by_triangles.items()} == {2: 16, 3: 24, 4: 31}
    print("Finite placement enclosures by total-site upper bound:", sorted(total_bounds.items()))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    verify()
