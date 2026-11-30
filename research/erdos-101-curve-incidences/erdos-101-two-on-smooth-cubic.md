# A power saving for secants of a smooth real cubic through an exterior point set

Research draft. This argument uses published incidence theorems and has yet to undergo external review or Lean verification.

## Statement

**Proposition.** There is an absolute constant $K$ with the following property. Let $E\subset\mathbb P^2_{\mathbb R}$ be a smooth plane cubic, let $A\subset E(\mathbb R)$, and let $B\subset\mathbb P^2(\mathbb R)\setminus E(\mathbb R)$, with $|A|,|B|\le n$ for an integer $n\ge1$. At most $Kn^{2-1/2306}$ distinct real lines contain two different points of $A$ and a point of $B$.

For Erdős problem 101, take $A=P\cap E(\mathbb R)$ and $B=P\setminus A$. Bézout implies that a four-point line with at least two points on $E$ has an exterior point. Thus the proposition bounds all such four-point lines, for a fixed smooth cubic. Lines with at most one point on that cubic remain in the general problem. [Erdős problem 101](https://www.erdosproblems.com/101)

The proof passes from a line to a pair of points on $E$ in the same projection fiber, and then composes two such correspondences at a shared point. The ramification of the composed correspondence identifies each of the two projection centers up to a bounded number of choices.

## Projection and its double cover

Work over $\mathbb C$ in this section and the next two sections. Write $E$ also for the complexification. Choose a flex as the elliptic-curve origin, so that the three intersections of any line with $E$, counted with multiplicity, sum to zero. Put $\mu(a)=-2a$, a degree-four finite morphism of $E$.

For a center $q\notin E$, let $\pi_q:E\to\mathbb P^1$ be projection to the pencil of lines through $q$. It has degree three by Bézout. Call $q$ **admissible** if it also avoids the nine flex tangents. Every ramification point of $\pi_q$ is a tangency point of a line through $q$. For admissible $q$, each ramification index is two. Each branch fiber has just one ramification point, as two would have combined multiplicity at least four. Riemann–Hurwitz gives six such fibers. Write $\mathcal B_q\subset E$ for the set of their six unramified points. In a fiber $2a+b$, one has $b=\mu(a)$ and the corresponding pencil line is the tangent $T_aE$. In particular, distinct elements of $\mathcal B_q$ correspond to distinct pencil lines.

Define $D_q\subset E\times E$ as the reduced closure of the off-diagonal part of

$$
\{(x,y):\pi_q(x)=\pi_q(y)\}.
$$

Both coordinate projections $D_q\to E$ are degree-two covers, each simply branched exactly at $\mathcal B_q$. To see this for the first projection, away from the six branch fibers all three sheets of $\pi_q$ are locally unramified. In a branch fiber $2a+b$, projection at $b$ is a local coordinate and projection at $a$ is a square of a local coordinate. At $(b,a)$ the residual relation therefore has the form $u=v^2$, with first coordinate $u$. At $(a,b)$ it has the form $u^2=v$. At $(a,a)$ the local fiber product is $u^2=v^2$, and its off-diagonal closure is the smooth branch $u=-v$. These local equations also show that $D_q$ is smooth. A degree-two cover with ramification is connected in this situation: if it split into components, both components would be degree one and unramified. Hence $D_q$ is irreducible. Swapping coordinates gives the assertion for the second projection.

The set $\mathcal B_q$ determines $q$ up to at most sixteen possibilities. For any $b\in\mathcal B_q$, the possible associated tangent lines are $T_aE$ for the at most four points with $\mu(a)=b$. Fix two distinct $b$ in the set. Their associated tangents for a valid center must be distinct and intersect in $q$.

## Good ordered pairs and their composition

For admissible centers $q,r$, say the ordered pair $(q,r)$ is **good** if all of the following hold.

1. $q\ne r$ and $\mathcal B_q\cap\mathcal B_r=\varnothing$.
2. Among the points $(x,y)\in D_q$ with $y\in\mathcal B_r$, the twelve first coordinates are all distinct and avoid $\mathcal B_q$.
3. Among the points $(y,z)\in D_r$ with $y\in\mathcal B_q$, the twelve second coordinates are all distinct and avoid $\mathcal B_r$.

The cardinalities twelve in conditions 2 and 3 use condition 1 and the degree-two covers just established. For a good pair, form the fiber product over the displayed middle coordinate,

$$
W_{q,r}=\{(x,y,z)\in E^3:(x,y)\in D_q,\ (y,z)\in D_r\}.
$$

The two degree-two extensions of $\mathbb C(E)$ at the middle coordinate have disjoint nonempty branch sets. They are distinct, hence linearly disjoint, so the fiber product is irreducible. The two covers never ramify simultaneously over the middle coordinate, which also makes the fiber product smooth. Its projections to $x$ and $z$ each have degree four. Let $C_{q,r}\subset E\times E$ be its image in coordinates $(x,z)$.

The map to $C_{q,r}$ is birational. In fact, any two different possible middle points $y$ for fixed $(x,z)$ would belong to both lines $qx$ and $rz$. Those lines would coincide with the line $qr$. This can happen for only finitely many endpoint pairs since $qr$ meets $E$ in at most three points. Thus $W_{q,r}$ is the normalization of $C_{q,r}$.

Consider the degree-four projection from this normalization to $E_x$. For $x\in\mathcal B_q$, the first degree-two cover has one ramification point over $x$. Its lifts to $W_{q,r}$ are two distinct unramified lifts in the second cover by condition 2. Hence the resulting fiber has two points, each of ramification index two. Outside $\mathcal B_q$, the first cover is unramified. Additional ramification occurs at precisely the first-coordinate images of the twelve points of $D_q$ above $\mathcal B_r$. At each such point the second cover is simply ramified by condition 1, since the projection of $D_q$ to the middle coordinate is unramified there. Condition 2 says all these first-coordinate images are distinct. Each such fiber therefore has exactly one point of index two and two points of index one. The branch values with two points of index two are exactly $\mathcal B_q$. Condition 3 gives the same conclusion for $\mathcal B_r$ using the projection to $E_z$.

Consequently, an irreducible curve $C_{q,r}$ determines both branch sets intrinsically, and can arise from at most $16^2$ good ordered pairs. Also, each $C_{q,r}$ has degree $24$ in the Segre embedding $E\times E\subset\mathbb P^8$. Indeed the two factor hyperplane classes each pull back to degree $3\cdot 4$ on its normalization.

## The non-good partners of a fixed center

There is an absolute integer $d_0$ such that for every admissible real $q$, all real $r$ for which $(q,r)$ is not good lie on a real algebraic plane curve of degree at most $d_0$. It suffices to establish a bounded-degree complex plane curve containing the excluded $r$, as one can take the union with its complex conjugate to obtain a real equation. All loci below are taken with closure.

The nonadmissible $r$ lie in $E$ or the nine flex tangents. A line through $q$ covers the additional case $r=q$. For a fixed $b\in E$, the condition $b\in\mathcal B_r$ for admissible $r$ confines $r$ to the at most four tangents at the points of $\mu^{-1}(b)$. This handles $\mathcal B_q\cap\mathcal B_r\ne\varnothing$.

Assume now the branch sets are disjoint. A first coordinate in condition 2 can hit $\mathcal B_q$ only if $\mathcal B_r$ contains one of the finitely many second coordinates above $\mathcal B_q$ in $D_q$. There are at most twelve of these, so again we obtain finitely many tangent lines. A repeated first coordinate in condition 2 requires distinct $y,y'\in\mathcal B_r$ with $\pi_q(y)=\pi_q(y')$, since each point on an unramified degree-two fiber has a different first coordinate. Write $y=\mu(a)$ and $y'=\mu(a')$ using the corresponding simple tangencies for $\pi_r$. Then

$$
(a,a')\in(\mu\times\mu)^{-1}(D_q),\qquad
r=T_aE\cap T_{a'}E.
$$

The preimage is an algebraic curve because $\mu\times\mu$ is finite. Its Segre degree is bounded uniformly: each coordinate projection has total generic degree at most eight, by first specifying the other companion coordinate and then taking a fiber of $\mu$. It follows that the total Segre degree is at most $48$. Distinct points of $E$ have distinct tangent lines, since a line tangent at two points would meet a cubic with multiplicity at least four. The displayed intersection is a rational map on the indicated nondegenerate locus. Its three coordinates are products and differences of tangent coefficients, of bidegree $(2,2)$ in the coordinates of $a,a'$, since the tangent coefficients are partial derivatives of the cubic. The closure of its image is thus of dimension at most one and bounded degree. For example, pull back a general target line and use Bézout on the source curve, or its normalization, with the Segre class twice. If a component maps to one point, cover that image by a line. Components where the rational map is everywhere undefined do not contribute.

For condition 3, a collision from distinct $y,y'\in\mathcal B_q$ requires $r$ on the line $yy'$, again a finite list. To handle a second coordinate $z\in\mathcal B_r$ among the points of condition 3, fix the corresponding $y\in\mathcal B_q$ and write $z=\mu(a)$ using the tangency for $\pi_r$. Then $r\in T_aE$ and $\pi_r(z)=\pi_r(y)$. When $z\ne y$ and the lines differ, $r$ is the image of $a$ under the rational map

$$
a\longmapsto T_aE\cap\overline{\mu(a)y}.
$$

The image has dimension at most one and bounded degree. The tangent coefficients are sections of a degree-six line bundle on $E$, while the coefficients of $\overline{\mu(a)y}$ are sections of a degree-twelve line bundle, by the degree of $\mu$. Thus the image curve has degree at most eighteen, by pulling back a general target line. If the image is a point, cover it by a line. If $z=y$ there are at most four choices of $a$ by finiteness of $\mu$. If $z\ne y$ and the two lines coincide then $y\in T_aE$. There are at most six such $a$, by intersecting $E$ with the polar conic of $y$. That conic is not the zero polynomial: in coordinates with $y=[1:0:0]$, a zero directional derivative would make the cubic a binary form, which factors over $\mathbb C$ and contradicts smoothness. The finitely many excluded $a$ contribute their tangent lines. Taking the unions of these loci proves the claim.

## The incidence bound for good pairs

Let $A$ and any finite set of admissible centers $B'$ have size at most $n$ each. There are at most $n^2$ points in $A\times A$ and at most $n^2$ distinct curves $C_{q,r}$ of good ordered pairs in $(B')^2$. Their point-curve incidence count is $O(n^{3-\rho})$ for an absolute $\rho>0$.

To apply a planar incidence theorem, make a generic real linear projection $\mathbb P^8\dashrightarrow\mathbb P^2$ of this finite collection. It may be chosen injective on the finite point set, defined everywhere on every curve, and with distinct images for all distinct curves. For the last assertion, for each pair of curves take one point $p$ on the first outside the second and avoid the join of $p$ with the second curve when choosing the projection center. The join has dimension at most two, so a generic codimension-three center misses it. The finitely many avoidance conditions are nonempty complex algebraic open conditions and have a real choice by Zariski density of the real parameter space. Projection does not increase degrees and preserves all original incidences. Pass to an affine chart containing the image of the finite point set.

The resulting distinct irreducible plane curves have degree at most $d_1=24$. Two of them share at most $d_1^2$ points by Bézout. Thus any $k=d_1^2+1$ distinct points lie on at most one curve. Pach–Sharir bounds the incidences between $m$ points and $N$ such curves by

$$
O_{d_1}\!\left(m^{k/(2k-1)} N^{(2k-2)/(2k-1)}+m+N\right).
$$

To use simple arcs, cut each real curve over the finite set of projected singular points, critical points and points at infinity. For a generic vertical direction, Bézout bounds this set in terms of the degree, and each intervening interval supports at most $d_1$ continuous graph arcs. Each vertical cutting line contains at most $d_1$ points of the curve, so the discarded incidences contribute $O_{d_1}(N)$. The split arcs retain bounded pairwise intersection and bounded multiplicity through $k$ points. Substituting $m,N\le n^2$ gives the claimed bound with $\rho=1/(2k-1)$. [Pach and Sharir, *On the Number of Incidences Between Points and Curves*](https://doi.org/10.1017/S0963548397003192)

## Pruning and counting

We use Elekes–Szabó's Theorem 4.1 in the following form. For any fixed $d\ge3$, there is $0<\eta=\eta(d)\le1$ such that for any plane curve $\Gamma$ of degree at most $d$, the number of lines with two different points of $A$ and a center in $(B\cap\Gamma)\setminus E$ is $O_d(n^{2-\eta})$. Indeed, apply their theorem with its parameter $c=1$ and its first two curves both equal to $E$. Decompose $\Gamma$ into at most $d$ real irreducible components and apply the theorem to each absolutely irreducible component other than $E$. Repeating $E$ is allowed, as their restriction concerns repeating a straight line. The union of $E$ with any other curve component cannot be a cubic. A component irreducible over $\mathbb R$ that splits over $\mathbb C$ has only $O_d(1)$ real points by Bézout applied to its conjugate factors. Each such point outside $E$ lies on at most $n$ secants of $A$, since projection from that point partitions $A$ by its pencil lines. A projective change of coordinates can give an affine chart containing the finite point sets and taking the line at infinity off all curve components. [Elekes and Szabó, *On Triple Lines and Cubic Curves*, Theorem 4.1](https://link.springer.com/article/10.1007/s00454-023-00556-3)

Quantitatively one can take $\eta=1/6$ here. Theorem 6.1 of Raz, Sharir and de Zeeuw bounds proper collinear triples in $E,E,\Gamma_i$ by $O_d(n^{11/6})$ for each complex irreducible component $\Gamma_i\ne E$, since the union has degree greater than three. Each counted secant gives such a triple. [Raz, Sharir and de Zeeuw, Theorem 6.1](https://arxiv.org/pdf/1504.05012#page=27)

Fix $0<t\le 1$. First remove the nonadmissible centers from $B$. They are outside $E$ by assumption, so they lie on the union of the flex tangents and account for $O(n^{2-\eta})$ lines. Repeatedly remove the remaining centers on any real plane curve of degree at most $d_0$ that contains at least $tn$ of the remaining centers. At most $1/t$ curves are removed. Let $B'$ be the centers left over. With $\eta$ chosen for $d=\max(d_0,9,3)$, the number of lines lost in the entire pruning step is $O(t^{-1}n^{2-\eta})$. For each $q\in B'$, the preceding bounded-degree claim shows that at most $tn$ centers $r\in B'$ give a pair $(q,r)$ that is not good. There are at most $tn^2$ such ordered pairs, including the diagonal.

Let $L'$ be the number of surviving lines. From each choose one ordered pair $(x,y)$ of different points of $A$ on it, and one center $q\in B'$ on it. Write $\mathcal T$ for the resulting set of $L'$ triples $(x,y,q)$. If $d_y$ is the number of chosen triples with second coordinate $y$, then the number $W$ of ordered pairs of triples sharing this coordinate satisfies

$$
W=\sum_{y\in A}d_y^2\ \ge\ (L')^2/n.
$$

Such a pair $(x,y,q),(z,y,r)$ yields $(x,y,z)\in W_{q,r}$ whenever $(q,r)$ is good, using symmetry of $D_r$. For a fixed ordered pair of centers and a fixed $y$, at most two $x$ and at most two $z$ are possible by Bézout on the lines $qy$ and $ry$. Hence the pairs of centers that are not good account for at most $4tn^3$ of the counted ordered pairs of triples.

For each good ordered center pair and fixed endpoint pair $(x,z)$, at most two choices of $y$ can contribute, again by Bézout on $qx$. Each of the resulting recorded incidences is counted at most $2\cdot16^2$ times after identifying equal curves, by the branch recovery. Thus the pairs of triples with good centers number $O(n^{3-\rho})$.

Combining these bounds gives

$$
(L')^2/n\ \ll\ tn^3+n^{3-\rho},
\qquad
L'\ \ll\ \sqrt t\,n^2+n^{2-\rho/2}.
$$

Adding the lines lost in pruning yields

$$
L\ \ll\ t^{-1}n^{2-\eta}+\sqrt t\,n^2+n^{2-\rho/2}.
$$

Taking $t=n^{-1/9}$ and using $k=577$ gives $\rho=1/1153$. The saving is $\min(1/18,1/2306)=1/2306$. All constants are absolute, including the degree bound governing the pruning curves and the thresholds of the cited incidence results.
