# Two rare distances for seventeen or eighteen Eisenstein-rational sites

Let \(K=\mathbb Q(\sqrt{-3})\subset\mathbb C\). Among **any seventeen distinct planar sites that lie in \(K\) after a similarity**, at least two positive Euclidean distances each occur on at most seventeen unordered pairs. In particular, the entire rational normalized squared-distance part of the face \(1,3,t,4\), \(3<t<4\), satisfies the two-rare-distances assertion, for every choice of its four larger rational labels.

Suppose a set \(P\) of \(n=17\) sites has only one such rare distance. That distance must be the diameter \(D\), by the planar diameter bound. Each other realized distance occurs at least 18 times. Since there are 136 unordered pairs and at least one diameter pair, there are at most eight realized distances. We use valuations of **squared** distances. Scaling by an element of \(K^\times\) shifts all these valuations by the same constant at each prime. The use of valuation levels was motivated by ashikul's Gaussian-integer argument in Left to Solve note 1091733. [Board note](https://lefttosolve.com/api/desk/board?problem=erdos-132&since=1091732) · [Planar diameter bound and problem statement](https://www.erdosproblems.com/132)

## Two forced rhombi at the top two ternary levels

Clear denominators in the Eisenstein integers. With \(\pi=1-\omega\), \(\omega=(-1+\sqrt{-3})/2\), the splitting level \(v_\pi(x-y)\) of a pair is \(v_3(|x-y|^2)\). Indeed \(N(\pi)=3\) and \(N(a+b\omega)\equiv(a+b)^2\pmod3\), which is nonzero modulo 3 on units modulo \(\pi\). Call a residue class at a splitting level a parent and its classes one digit further its children. Skipping levels with no splits preserves the groups of sites. Each parent at the deepest occupied level has at most three sites. Together they give at most \(n\) pairs, so every pair at that level has the unique rare length \(D\).

Here is why no deepest parent contains a diameter triangle \(T\). Disjoint planar diameter segments cross properly. Their endpoints are exposed vertices (use the supporting tangent to the disk centered at the opposite endpoint), and two opposite sides of length \(D\) in a convex quadrilateral would have greater total length than allowed by its diagonals. Thus a diameter segment disjoint from \(T\) would have to cross all three sides. The triangle would be the only nonsingleton parent at the deepest level. At the preceding occupied level, each parent of singletons contributes at most its own size in pairs. The parent containing \(T\) adds at most two singletons as siblings. With at most one singleton it contributes at most three pairs. With two singletons it contributes at most five of any one length unless one singleton is the circumcenter \(O\). To exceed five in that event the other singleton \(w\) must be at distance \(r=D/\sqrt3\) from \(O\) and two vertices \(A,B\). In coordinates centered at \(O\), those conditions give \(w\cdot A=w\cdot B=r^2/2\), so \(w=A+B=-C\) for the third vertex \(C\). But \(|w-C|=2D/\sqrt3>D\). Thus every length at the preceding occupied level is rare as well. Such a level exists since \(n>3\), and its lengths differ from \(D\). This rules out the triangle.

At the second deepest occupied level, each parent has at most three children, each a singleton or a diameter pair. Every site has at most four neighbors in the other children. In total at most \(2n\) unordered pairs split at this level. Their lengths are different from \(D\), so two distinct lengths would each require more than \(n\) pairs. Thus **all pairs splitting here have one length \(r\)**.

A parent cannot have two diameter-pair children. If it did, all four cross-chords would have the same length \(r\). The two endpoints of either pair lie on the perpendicular bisector of the other. Their midpoints coincide, and the two pairs of length \(D\) form the diagonals of a square. This gives \(D^2=2r^2\), incompatible with different 3-adic valuations. The remaining parents have at most four sites. Only a parent with child sizes \((2,1,1)\) has more \(r\)-pairs than sites, with five pairs on four sites. Every other parent has fewer \(r\)-pairs than sites except for three singletons, whose three cross-pairs form an equilateral triangle.

In a \((2,1,1)\) parent, the singletons lie on opposite sides of the diameter segment, equally far from its two endpoints, and are themselves distance \(r\) apart. Therefore \(r^2=D^2/4+r^2/4\). This gives \(D^2=3r^2\), and the four sites form two equilateral triangles sharing a side of length \(r\). There must be at least two such rhombi. A single one contributes 5 pairs, so the remaining 13 sites need at least 13 pairs. Equality outside the sole rhombus would require all 13 sites to partition into equilateral triples, which is impossible.

## The dyadic level and the cross-distance test

In \(\mathbb Z[\omega]\), reduction modulo 2 is the field with four elements since \(X^2+X+1\) is irreducible modulo 2. For \(z\ne0\), \(v_2(Nz)=2v_{(2)}(z)\), by conjugation and reduction of the norm. At the deepest dyadic level each parent contains at most four sites and contributes at most \(3/2\) times its size in pairs. Therefore at most one length there is frequent. If \(D\) were absent, all the pairs would have this one length. Every parent would be equidistant and hence have at most three sites, giving at most \(n\) occurrences in total, a contradiction. Since \(v_2(D^2)=v_2(r^2)\), the deepest dyadic level has exactly the two lengths \(D,r\).

Normalize \(r=1\) by mapping an oriented side of a forced rhombus to the segment from 0 to 1. This similarity preserves \(K\), and \(D^2=3\). Each forced rhombus fills its entire dyadic parent (four sites); it also fills its second-deepest ternary parent. For any site outside the rhombus, its four squared chords to the rhombus have a **common pair** \((v_2,v_3)\), both entries strictly negative. Indeed it separates from the entire parent at an earlier split in each tree. For two forced rhombi, all sixteen cross-chords consequently have the same pair of valuations, by applying this observation to rows and columns.

**Exact two-rhombus lemma.** In this normalization, two congruent rhombi in \(K\) whose cross-chords all have negative \(v_2\) and negative \(v_3\) realize at least five distinct cross-distances.

To check the lemma, center the first rhombus with vertices \((\pm1/2,0),(0,\pm\sqrt3/2)\). By the reflections and half-turn symmetries the relative axis angle can be taken in \([0,\pi/2]\). The rotation belongs to \(K\) and has unit norm, so \(u=\tan(\theta/2)/\sqrt3=\sin\theta/(\sqrt3(1+\cos\theta))\) is rational. Form the sixteen vertex differences (offsets) before translating the second rhombus. They are distinct except at \(0^\circ,60^\circ\), because a coincidence gives a common nonzero within-rhombus difference. The six directed side-length differences have directions at multiples of \(60^\circ\), and the long diagonal has its own two directions. At the two exceptional angles there are respectively nine and ten distinct offsets.

If a translation gives four or fewer cross-distances, at least three distinct offsets lie on one circle around the translation center. They are noncollinear. For each of the 560 triples, the existing polynomial circle routine solves for the center as a rational function of \(u\) when its determinant is nonzero. Sixteen determinants vanish identically. In the remaining 544 formulas the sixteen squared-distance functions, after removing common offsets and denominators, have at least six distinct level polynomials. At any qualifying parameter, two of the first five distinct polynomials must agree. The checker tests all nonnegative rational roots in range of each of their ten differences by the rational-root theorem, discards vanishing determinants, and counts the cross-distances exactly.

Only 20 placements with at most four labels remain, before testing the two valuations. The following rows list the complete squared-distance sets. All are in the \(r=1\) normalization.

| Relative angle | Possible cross-distance squares | Number of centers |
| --- | --- | ---: |
| \(0^\circ\) | \(\{0,1,3\}\) | 1 |
| \(0^\circ\) | \(\{0,1,3,4\}\) | 2 |
| \(0^\circ\) | \(\{1,4,7,13\}/3\) | 4 |
| \(0^\circ\) | \(\{1,4,7,16\}/3\) | 2 |
| \(60^\circ\) | \(\{0,1,3,4\}\) | 4 |
| \(60^\circ\) | \(\{1,4,7,13\}/3\) | 4 |
| \(60^\circ\) | \(\{1,4,7\}/3\) | 2 |
| \(60^\circ\) | \(\{1,3,7,9\}/4\) | 1 |

Every row contains zero or a chord whose reduced denominator is not divisible by six. This proves the lemma. [Exact census](erdos-132-diameter-rhombi.py) · [Polynomial offset and circumcenter formulas](erdos-132-rotated-rhombi.py)

## The third ternary child

Take two forced rhombi \(A,B\). Their cross-distances consume at least five of the six possible labels outside \(D,r\). Write \((i,j)\) for their common valuation pair. Every point outside \(A\) has valuation pair \((i,j)\) to all of \(A\). Otherwise its four cross-chords would have to be drawn from the at most one remaining label outside \(D,r\). An equidistant point to all four vertices would be the center of both perpendicular diagonals, which have unequal lengths. The same argument holds for \(B\).

At ternary level \(j\), all sites therefore belong to the same parent. Two different children contain \(A\) and \(B\), and neither child contains any further site. The other nine sites occupy the third child. Their internal squared distances have \(v_3>j\). In particular none can be one of the five or more cross-labels of \(A,B\). Partition these nine sites into their parents at the second-deepest occupied ternary level. Each such group has at most four sites. A pair in different groups cannot have length \(D\) or \(r\); **all such pairs must therefore have the same remaining length** if any length is left. If any group contains at least two sites, the five or more sites outside it must each lie on two distinct circles of this radius around those two sites. At most two intersections exist. If all groups are singletons, nine planar sites would be equidistant. This contradiction proves the theorem.

**Eighteen sites.** The same conclusion holds for \(n=18\) sites in \(K\) up to similarity. The two-level arguments before the cross-distance count work for this \(n\) unchanged. A single rhombus would require the remaining fourteen sites to partition into triples, so again at least two rhombi occur. The diameter therefore occurs at least twice. Of the 153 unordered pairs, eight other labels of multiplicity at least 19 would already use 152, leaving too little room for the diameter. Thus there are still at most eight labels. The same cross-distance census applies, leaving ten points in the third child, and the two-circle contradiction follows.

## Application to the remaining palettes

Suppose the seventeen sites have rational normalized squared distances and \(d_2\ge3d_1\). Scale \(d_1=1\). A putative counterexample has at least eighteen shortest pairs, so some site has three or more unit neighbors. Either two of the neighbors are a unit apart (giving an equilateral triangle), or every angular gap between successive neighbors is at least \(120^\circ\). In the latter case there are exactly three, with gaps \(120^\circ\). Translate and rotate one unit edge to \((0,0),(1,0)\). In the two cases a third anchor is \((\pm1/2,\sqrt3/2)\) after reflection. Subtracting squared-distance equations to the three anchors puts each site at \((x,\sqrt3 y)\) with \(x,y\in\mathbb Q\). Thus the theorem applies.

This excludes the full rational squared-palette part of \(1,3,t,4\), including every rational \(t\) when the four larger labels are also rational. It also covers the adjacent \(3<d_2<d_3<4=d_4\) branch whenever its normalized labels are rational. Any remaining palette on either face must have an irrational normalized squared distance.

Run the census from the repository root with Python assertions enabled.

    python -B drafts/erdos-132-diameter-rhombi.py
