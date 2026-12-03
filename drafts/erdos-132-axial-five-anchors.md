# Axial five-anchor calculation

## Enumerating points from five actual anchors

Use the perpendicular-bisector and common-distance method for the following five anchors. The anchors in the axial coordinates are \(A=0,\ B=1,\ C=\eta^2,\ X=-\eta,\ Y=X(1+w)\) with \(\eta=e^{i\pi/6}\). In the fixed turn \(w=\eta\). In the variable turn \(w=(1-s^2+2is)/(1+s^2)\). Reflection exchanges the two signs of the turn.

At each feasible parameter the five known squares \(1,k,p,|Y-B|^2,|Y-C|^2\) are distinct. For \(a=|AY|^2\in\{k,p\}\), the latter two in increasing order are \(1+ka/2\pm\sqrt{a(4-a)}/2\). The gap is positive, and the smaller exceeds four since \(ka>9\) and \(\sqrt{a(4-a)}<2\). The strict slice gives \(k\ne p\). This proves there are exactly three other values, all above four, even if \(p\) is realized elsewhere. On a cell straddling \(p=k\), or touching an endpoint of the strict domain, the argument applies at each feasible point. Interval overlap with any known value always relaxes the numerical test.

* Two known chords place the point at an intersection of two known-radius circles.
* Three equal unknown chords place it at a circumcenter. When a denominator interval meets zero, count at most one unrestricted site for that triple. A triangle of distinct anchors has at most one circumcenter.
* One known chord and four unknown chords, with no triple equality, force a pair of equal unknown chords. Intersect the known-radius circle with the perpendicular bisector of that pair.
* Five unknown chords with no triple equality have multiplicities \(2,2,1\). Intersect the two perpendicular bisectors of the repeated pairs. When their determinant interval meets zero but one of the two Cramer numerator intervals omits zero, they cannot coincide and there is at most one unrestricted site. Otherwise, there are at most two sites for that pair of pairs and one fixed global palette. Indeed, if the bisectors coincide, the three squared distances to representatives of the pairs and to the singleton sum to the three fixed unknown values. The sum-of-squared-distances identity confines the site to a circle about the centroid of the three representatives. That circle meets the bisector line at most twice. Distinct bisectors give at most one site.

Each nonsingular solution branch contributes one point at each fixed \(s\). Merge intersecting candidate boxes only when their collective diameter is strictly below the unit minimum separation. For any proposed subset of boxes use both its anchor-distance and mutual-distance intervals. Each interval missing all known values must contain at least one of the same three additional labels. For intervals on the line, choosing the smallest right endpoint and discarding intervals containing it computes the minimum number of points meeting them all. Reject a subset that needs four points, or two selected sites whose maximum possible separation is below one. The resulting search upper-bounds the number of compatible boxes, to which the unrestricted contributions are added.

On the original interval \(19/100\le s\le21/100\), the fixed turn passes in one cell and the variable turn in eight. Every calculation uses exact integers with outward-rounded bounds or exact rational endpoints. The geometric counting applies within any accepted cell at a single common parameter and palette.

    python -B drafts/erdos-132-axial-five-anchors.py

## Full parameter coverage

The checker uses 26 consecutive closed rational intervals whose union is \([0,578/1000]\). Since \(3(578/1000)^2>1\), this covers the strict physical domain. On each of the 26 intervals the fixed-turn bound is eleven in a single cell. The table records the variable-turn replay. Within each row, successive entries in the first column give the endpoints of one interval.

| Consecutive endpoints \(1000s\) | Accepted cells per interval | Variable-turn exterior maximum per interval |
| --- | --- | --- |
| 0, 20, 94, 106 | 4, 16, 4 | 8, 11, 7 |
| 106, 127, 148, 169, 190, 210 | 8, 8, 8, 8, 8 | 8, 8, 8, 8, 7 |
| 210, 231, 252, 273, 294 | 8, 8, 10, 8 | 9, 9, 11, 10 |
| 294, 306, 328, 350, 372, 394 | 4, 8, 8, 8, 8 | 10, 7, 8, 8, 9 |
| 394, 406, 428, 450, 472, 494 | 4, 8, 8, 8, 8 | 10, 9, 8, 9, 8 |
| 494, 506, 560, 577, 578 | 4, 16, 8, 1 | 9, 10, 9, 8 |

There are 199 accepted variable-turn cells. This command checks that the intervals cover the target with no gaps, then replays every cell count and exterior bound. The mixed-family census and its earlier two-core exclusion are independent prerequisites for the theorem.

    python -B drafts/erdos-132-axial-five-anchors.py --connected
