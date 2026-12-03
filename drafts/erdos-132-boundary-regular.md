# Regular shortest-edge polygons on the \(d_2=3d_1\) boundary

Suppose a planar set has exactly eight distinct positive squared distances with
\[
d_2=3d_1<d_3<4d_1<d_4.
\]
If it contains a regular polygon of shortest edges of one of the orders below, its total size is bounded as follows. These conclusions use the palette and require no lower bound on pair multiplicities.

| Polygon order | Maximum allowed by the proof for sites outside it | Total size at most |
| ---: | ---: | ---: |
| 7 | 9 | 16 |
| 8 | 3 | 11 |
| 9 | 0 | 9 |
| 10 | 0 | 10 |
| 11 | 0 | 11 |
| 12 | 1 | 13 |
| 13 | 1 | 14 |
| 14 | 0 | 14 |
| 15 | 0 | 15 |

In particular none occurs in a 17-point set on this face. The public rigidity note independently puts these configurations in its two-rare-distances theorem: for \(n=9,11,13,15\), use the six vertex indices \(0,1,2,3,4,m\) with \(m=(n+1)/2\). Equal directed angular differences force their angular velocities to satisfy \(v_j=jv_1\) for \(0\le j\le4\), fixing \(v_0=0\). Since \(m-4\in\{1,2,3,4\}\), they also force \(v_m=mv_1\). The equality of the differences \(m-0\) and \(1-m\) modulo \(n\) gives \(2v_m=v_1\), so all velocities vanish. For \(n=7\) take six consecutive vertices and apply the same last equation at \(m=4\). The bounds in the table have a separate proof from the eight-distance hypothesis below. [Board note 1033022](https://lefttosolve.com/api/desk/board?problem=erdos-132&since=1033021) · [Local exact checker](erdos-132-boundary-regular.py)

Normalize the side length to one. Write \(\rho\) for the circumradius and \(m=\lfloor n/2\rfloor\) in the rest of this argument. The \(m\) different polygon chords and the prescribed square 3 are distinct known values. There are \(s=8-(m+1)\) free labels, all above four, since the second polygon chord square \(2+2\cos(2\pi/n)\) lies strictly between 3 and 4 and must be \(d_3\). A point outside all axes of reflection sees \(n\) distinct chord lengths to the polygon. Indeed the perpendicular bisector of any pair of vertices is a reflection axis through the center. This rules out off-axis sites when \(n>8\). For orders seven and eight an off-axis site must have at least two distinct known chords. Enumerating intersections of two circles of **distinct** known squares about distinct vertices rules out all such sites.

For odd order, every other noncentral site lies at \(r\zeta^i\) for some nonzero real signed \(r\), with \(\zeta=\exp(2\pi i/n)\). The sign records the choice of ray on its axis. Its \(m+1\) distinct anchor squares are
\[
\rho^2+r^2-2\rho r\cos(2\pi j/n),\qquad 0\le j\le m .
\]
When any of these is a known square \(a\), intersecting the real axis with the circle of square \(a\) about vertex \(j\) enumerates its possible signed radii. Choose coordinates \(x_j,y_j\) for that vertex. Both possible values \(r=x_j\pm\sqrt{a-y_j^2}\) are tested. Discard an enclosure if a chord is forced outside the known values and at most four, or if more than \(s\) distinct chords must be unknown. For \(n=9,11,13,15\) every noncentral site would need at least one known chord, and this enumeration eliminates every candidate. The center's one distance is compatible only at \(n=13\).

For even order there are two types of axes, through opposite vertices and through opposite edge midpoints. On a vertex axis take the same \(m+1\) cosine representatives as above. On an edge axis use the \(m\) distinct angles \((2j+1)\pi/n\), \(0\le j<m\). Both cases require a known chord, since each count exceeds \(s\). The radial-circle enumeration covers both using the positive half-angle rotation on the anchors for the edge-axis case. At orders ten and fourteen no exterior site survives. At order twelve all candidates have distance strictly less than one half from the center. Any two of them would violate the unit minimum separation.

At order eight, a positive radius suffices on either type of ray since the polygon has antipodal vertices. The computations leave one vertex-axis radius interval and four edge-axis intervals. Each forces all three unknown values and any two intervals are incompatible. Within one interval of width below one, there is at most one site per ray. For two rays \(j\) steps apart the checker encloses the squared distance for independent radii in the interval and tests it against the five known and three required values. Among the eight possible rays at most three can be selected, by direct enumeration of subsets. The center itself is incompatible.

For the heptagon there are six disjoint short intervals of remaining signed radii after the known-chord test. Each forces three pairwise distinct unknown values. Combining any two different intervals forces at least five, so the sites with a known chord all lie in one radial group. Each ray holds at most one such site since the diameter of the interval is below one. The three circular separations of distinct ray indices modulo seven give three disjoint possible ranges of squared distances between these sites. Each range misses the known labels and all three forced unknowns. Only one additional value is available. Among any three distinct indices in \(\mathbb Z/7\mathbb Z\), at least two distinct circular separations occur: edges of one separation alone form a seven-cycle. Thus at most two sites can have a known chord.

Finally, if a noncentral site on a heptagon axis has no known chord, its four distinct squares equal the *entire* set of four unknown labels. Let \(u<v\) be the least and greatest of these common values. The difference \(v-u=2\rho|r|(1+\cos(\pi/7))\) fixes \(|r|\). For this positive radius, the least square is \(\rho^2+r^2-2\rho|r|\) on a vertex ray and \(\rho^2+r^2-2\rho|r|\cos(\pi/7)\) on the opposite ray. These are different, so the value \(u\) fixes the sign as well. All such sites lie in a single seven-element orbit. Together the two classes contribute at most nine exterior sites.

All circle and chord checks use integer outward interval arithmetic. To enclose \(\cos(2\pi/n)\), the checker isolates the roots of \(U_m(x)+U_{m-1}(x)\) for odd order or \(U_{m-1}(x)\) for even order, where \(U_j(\cos\theta)=\sin((j+1)\theta)/\sin\theta\). These are the distinct cosines of the cyclic separations strictly between zero and a half turn. Sign changes on as many disjoint rational intervals as the degree certify complete isolation. Bisect its largest root and generate the normalized regular polygon using \(\rho=1/\sqrt{2-2\cos(2\pi/n)}\). Candidate intervals may overlap actual known values throughout a test; such an overlap is always admitted. Run the complete certificate with assertions enabled.

    python -B drafts/erdos-132-boundary-regular.py
