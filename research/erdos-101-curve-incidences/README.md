# Four-point lines with three points on a prescribed curve

Research draft awaiting external mathematical review. The Lean file checks the finite graph estimates used in §1.

**Theorem.** Fix $d\ge1$. There is a constant $C_d<\infty$ such that the following holds. Let $P$ be a set of $n$ points in the real plane, with at most four on any line. Let $Z$ be the zero set of a nonzero polynomial of degree at most $d$. The number of distinct lines containing four points of $P$, at least three of them in $Z$, is at most $C_dn^{2-1/155}$. The curve and its coefficients may vary with $P$ and $n$.

For a geometrically irreducible cubic the constant is absolute. The fourth point can be chosen from any set of at most $n$ exterior points. This cubic case needs no bound on how many of the exterior points lie on one line.

This is a partial result for Erdős #101. The full problem asks for $o(n^2)$ for an arbitrary set of points with no five collinear. Elekes and Szabó proved a power saving when all four points lie on one bounded-degree algebraic curve. Their triple-line theorem also lets us pass from cubics to a general prescribed curve at the end of this note. [Erdős #101](https://www.erdosproblems.com/101) · [Elekes–Szabó, Theorems 4.1 and 4.3](https://doi.org/10.1007/s00454-023-00556-3)

## 1. Keeping many edges while extracting small difference sets

Let $A$ be a set of at most $n$ elements of an abelian group. Suppose a bipartite graph on two copies of $A$ has $\delta n^2$ edges, and the sums on its edges belong to a set of size at most $n$. Throughout, absolute constants in inequalities are independent of the group.

Consider more generally any such graph with $\beta n^2$ edges and choose one side to trim. Retain its vertices $L$ with degree at least $\beta n/2$. At least $\beta n^2/2$ edges remain. Write $B$ for the opposite side and $E(L,B)$ for the usual additive energy. Cauchy–Schwarz on the restricted sums gives $E(L,B)\ge\beta^2 n^3/4$. Writing the same energy as an inner product of difference multiplicities gives $E(L,B)^2\le E(L)E(B)$. Since $E(B)\le n^3$, we have $E(L)\ge\beta^4n^3/16$.

Use the Reiher–Schoen energy form of Balog–Szemerédi–Gowers with $K=|L|^3/E(L)$ and their parameter $\varepsilon=1/4$. We obtain $U\subset L$ with
$$
|U|\ge \tfrac12\sqrt{E(L)/|L|}\gg\beta^2n,
\qquad |U-U|\ll K^4|U|\ll\beta^{-16}|U|.
$$
Each member of $U$ still has at least $\beta n/2$ neighbors in the opposite class. [Reiher–Schoen, Theorem 1.2](https://arxiv.org/html/2308.10245#Thmtheorem1.2)

Apply this extraction first on the left with $\beta=\delta$. Restrict to the resulting left class $U$. The remaining edge density relative to $n^2$ is $\gg\delta^3$. Apply the same extraction on the right, now measuring degrees into $U$, to obtain $V$. Writing $T=|U||V|$ and $W=(U-U)\times(V-V)$, we have
$$
|W|\ll\delta^{-64}T,\qquad
\#\{\text{original edges in }U\times V\}\gg\delta^9n^2 .
$$
The exponents on the two difference-set bounds are $16$ and $48$. Trimming before each extraction ensures the second estimate concerns original edges.

## 2. Counting translates of a curve

Pass to the projective closure. Let $G$ be the group of smooth points of a geometrically irreducible real plane cubic, with a real flex as identity. We use additive notation for its group law. Over $\mathbb C$, it is an elliptic curve, the multiplicative group in the nodal case, or the additive group in the cuspidal case. The chord law gives $a+b+c=0$ for three distinct collinear smooth points. These descriptions include the real nodal form with conjugate branches. [Green–Tao, §2, cubics and their group laws](https://arxiv.org/abs/1208.4714)

Let $D\subset G_{\mathbb C}^2$ be an irreducible curve of bounded degree that is not a translate of a one-dimensional algebraic subgroup. We will use only curves from the bounded-degree projection correspondences in §3. There is an absolute $b$ for those correspondences such that two distinct translates of a component have at most $b$ common points. For an elliptic curve this follows by Bézout in the product embedding. The two projection degrees bound the degree in the Segre embedding, and these degrees are unchanged by translations. For the rational groups, compactify in $\mathbb P^1\times\mathbb P^1$. Translations extend to automorphisms of each factor, so the same argument applies.

The stabilizer $H=\{h:D+h=D\}$ is finite because a positive-dimensional stabilizer would make the irreducible curve a coset. Moreover $|H|\le b$. Choose $x,y\in D$ with $x-y\notin H$. Then $x+H$ lies in $D\cap(D+x-y)$, an intersection of distinct translates. It follows that no $b+1$ distinct translation parameters and $b+1$ distinct points can all be incident. Indeed among those translations at least two give distinct curves.

Let $M=|D\cap(U\times V)|$, counting real points. Translate by all parameters in $(-U)\times(-V)$. Each parameter contributes at least $M$ incidences with points of $W$, giving at least $TM$ incidences in total. The planar semialgebraic incidence bound for a $K_{k,k}$-free bipartite graph gives
$$
TM\ll (|W|T)^{2/3}+|W|+T,\qquad
M\ll\delta^{-128/3}n^{2/3}+\delta^{-64}.
$$
Here the bound uses a fixed $k$ and fixed description complexity. To see that the planar hypotheses apply, partition $G(\mathbb R)$ into a bounded number of semialgebraic charts of real dimension at most one. Projection of a bounded-degree plane curve to a coordinate and separation of the real branches gives such charts, including its finitely many cut points. Their products give coordinate charts in $\mathbb R^2$ for each vertex class. The relation $p-t\in D$ has uniformly bounded semialgebraic description in each chart pair. The group law on a plane cubic is given by chord and tangent equations of bounded degree with separate exceptional cases. Component degrees are bounded, and elimination of a bounded number of variables of bounded degrees preserves bounded description complexity. Real and imaginary parts can be used for a nonreal component. The bounds are uniform in coefficients, and summing over the bounded number of charts changes only the constant. [Fox–Pach–Sheffer–Suk–Zahl, Theorem 1.1](https://arxiv.org/abs/1407.5705)

## 3. Which pairs can lie on a line through an exterior point?

Fix an irreducible plane cubic $E$ and an exterior real point $q$. Projection from $q$ gives a finite morphism $f:\widetilde E\to\mathbb P^1$ of degree three on the smooth projective normalization. Consider the closure of the off-diagonal pairs with $f(x)=f(y)$. The complete fiber product is a divisor in the product of the smooth normalizations, with both projections finite. Thus each distinct pair belongs to a curve component of the off-diagonal closure. Each projection of this residual correspondence has total degree two because generically a point has two other points in its fiber. Each component dominates both factors, and its two projection degrees agree since their compositions with $f$ agree. These properties also give the uniform component and degree bounds used in §2. No line contains three distinct points of an irreducible cubic with one of them singular, by Bézout's theorem.

We check the exceptional possibility that a component is a group coset. A component distinct from its complex conjugate has only boundedly many real points, by Bézout. It therefore suffices to rule out real coset components off the diagonal.

- **Smooth cubic.** A coset is a translate of an elliptic subgroup of $E^2$. The two projections restrict to translates of isogenies of the same degree $e\le2$. Their kernels have trivial intersection because the subgroup embeds in $E^2$. The common map to $\mathbb P^1$ is invariant under both kernels, so it factors through their sum, of order $e^2$. Its degree is $3e$, hence $e\mid3$ and $e=1$. The coset is the graph of a nonidentity deck automorphism $\sigma$ of $f$. A nontrivial deck group of a degree-three cover in characteristic zero has order three. If this graph is real, so is $\sigma$. The origin-fixing part of an order-three real elliptic automorphism is the identity since it acts on the real tangent line by a real cube root of unity, and the derivative representation of origin-fixing elliptic automorphisms is faithful (equivalently use complex uniformization). Thus $\sigma$ is a translation. The quotient by its order-three subgroup is elliptic, whereas the remaining map to $\mathbb P^1$ would have degree one. This is impossible.
- **Nodal cubic.** In a multiplicative coordinate on the complex normalization, a coset with both projections nonconstant has the form $(\lambda t^r,\mu t^s)$ with coprime nonzero integers $r,s$. Equal projection degrees force $|r|=|s|=1$. A graph $t\mapsto\kappa/t$ has order two, so cannot be a deck transformation. A nonidentity scaling deck transformation must have order three; its quotient is $t\mapsto t^3$ and the remaining map has degree one. This would make $f(0)$ and $f(\infty)$ distinct. In fact $0,\infty$ normalize the same node and consequently have the same projection from $q$.
- **Cuspidal cubic.** In the real additive coordinate, a coset with both projections nonconstant is an affine graph. Such a graph defined over $\mathbb R$ would give a nonidentity real affine deck transformation of order three. There is no such transformation. The diagonal is excluded throughout.

Thus the number of pairs in $U\times V$ on any one exterior pencil, with distinct endpoints, obeys the bound on $M$ from §2. There are only boundedly many components per pencil.

## 4. Finishing the count

Let $\delta n^2$ four-point lines each contain three points of $A=P\cap E_{\rm sm}(\mathbb R)$. Each line has exactly three distinct cubic points. Choose an ordered pair $(a,b)$ of them and an exterior point on the line. Two distinct lines cannot give the same pair. The third cubic point belongs to $A$, so the sums on the selected edges belong to $-A$. Section 1 retains $\gg\delta^9 n^2$ original edges in $U\times V$. Each retained edge is counted in the exterior pencil selected for its line. Summing the estimate from §§2–3 over at most $n$ exterior centers gives
$$
\delta^9 n^2\ll \delta^{-128/3}n^{5/3}+\delta^{-64}n.
$$
For $\delta>0$ one of these two terms is at least half of the left side up to an absolute factor. They give respectively $\delta\ll n^{-1/155}$ and $\delta\ll n^{-1/73}$. This proves the cubic bound.

Finally split $Z$ into irreducible real components. There are at most $d$ line components, containing at most $4d$ points of $P$. Lines through these points contribute $O_d(n)$. Components which split over $\mathbb C$ into conjugate factors have only $O_d(1)$ real points by Bézout and may be treated the same way. Assign three on-curve points of each remaining line to an ordered triple of nonlinear components. There are at most $d^3$ assignments of component types. Work in an affine chart containing the finite point set and with no component at infinity. For each assignment, the quantitative collinear-triples theorem of Raz, Sharir and de Zeeuw bounds the number of proper collinear triples by $O_d(n^{11/6})$ unless the union is a line or a cubic. Here all three points on a counted line are distinct, and $11/6<2-1/155$. With nonlinear components only, that exception requires one and the same irreducible cubic three times. Apply the cubic result to that class and sum. [Raz, Sharir and de Zeeuw, Theorem 6.1](https://arxiv.org/pdf/1504.05012#page=27)

A dense counterexample to unrestricted Erdős #101 would therefore have to disperse its triples. Every prescribed fixed-degree curve would capture three of the four points on only a vanishing fraction of its four-point lines. Forcing the opposite conclusion from density alone is an unresolved structural step. [Ben Green, Problems 69 and 71](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf)

**Verification status.** The proof above is a mathematical argument using the cited theorems. The [Lean counting lemma](erdos-101-bipartite-trim.lean) checks the finite graph trimming estimates used in the two extractions. The geometric argument and the full incidence theorem have not been formalized here.

The [companion draft](erdos-101-two-on-smooth-cubic.md) treats lines with just two points prescribed on a smooth cubic.
