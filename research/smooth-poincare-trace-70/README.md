# Trace bounds for two Cappell–Shaneson candidates

**Result.** For either $X_{104,141,70}$ or $X_{37,155,70}$, any sequence of integral similarities and Gompf trace shifts reaching a trace in Iwaki's Theorem 5.1 must pass through a trace $n$ with $|n|>1500$. This is a finite obstruction for these particular moves. The smooth type of either candidate and the general smooth four-dimensional Poincaré conjecture remain unresolved. [Iwaki, definitions 2.5 and 2.15, Table 2 and Theorem 5.1](https://arxiv.org/html/2404.05096v1) · [Published article](https://doi.org/10.1016/j.topol.2025.109293)

Iwaki lists 44 similarity classes at trace 70. The two above are the exceptions left by the reductions in §5.A. The targets in this computation are the whole interval $[-64,69]$ and the eight traces $-73,-69,-67,-66,71,72,74,78$. The conclusion concerns arrival at these traces. An individual sphere could still be recognized by a different criterion at another trace. The computation uses the two generators of Gompf equivalence in Definition 2.15. [Iwaki, §5.A](https://arxiv.org/html/2404.05096v1#S5.SS1)

## Reproduce the finite computation

From the directory containing this note, run the [Python verifier](poincare-cs-search.py) with Python 3.9 or later. Its default trace bound is 1500. It enumerates all relevant changes of basis, checks each resulting conjugation by exact integer arithmetic, and continues until the queue is exhausted.

    python poincare-cs-search.py --bound 1500

| Starting triple | Distinct normalized states reached after trace changes, including the initial state | Distinct traces | Trace in Theorem 5.1 reached |
|---|---:|---:|---|
| (104, 141, 70) | 255 | 191 | None |
| (37, 155, 70) | 228 | 173 | None |

These counts are counts of triples and can include multiple representatives of one similarity class. With bound 150 the verifier recovers routes from all four exceptional cases treated in Iwaki's §5.A to traces 14, 8, 22 and 36, respectively.

The two sets of reachable triples are disjoint. Consequently the two exceptional classes cannot reach each other by these moves within the window either. If a bounded path reached the second class from the first, it could end with the second representative and make its shift from 70 to −85. The resulting triple would occur in both searches.

## Completeness of the enumeration

Put $f(t)=t(t-1)(t-(n-1))-1$. The matrix $A=X_{c,d,n}$ has columns $(0,0,1),(a,c,0),(b,d,n-c)$, with $a=-f(c)/d,\ b=(c-1)(n-c-1)$. We normalize $d>0,\ 0\le c<d$. A trace shift replaces $n$ by $n+kd$ for integral $k$. A nonzero shift staying within $[-B,B]$ requires $d\le B+|n|$. Thus it suffices, at each reached triple, to list every normalized standard form similar to $A$ with modulus up to $L=B+|n|$. [Iwaki, §2](https://arxiv.org/html/2404.05096v1#S2)

**Recovering the standard form.** If $AP=P X_{C,D,n}$, the columns of $P$ have the form $v,w,Av$, and $D=|\det(Av,v,A^2v)|$ after normalizing its sign. A suitable $w$ exists precisely when $Av\times v$ is primitive. Bézout gives a choice with determinant $\pm1$, with the sign chosen to give positive $D$. Adding multiples of $Av$ to $w$ normalizes $C\bmod D$. Adding a multiple of $v$ makes the $Av$ coordinate of $Aw$ zero. All completions of the same oriented primitive pair differ by these additions. Changing the sign of the modulus or replacing $C$ by $C+kD$ preserves the similarity class at each trace, so normalization also works after a shift. We verify $AP=PX_{C,D,n}$ and $|\det P|=1$ before using a new form. If $\det P=-1$, then $-P$ has determinant $1$ and satisfies the same identity.

**Bounding the generators.** In the cubic field with $f(\theta)=0$, write $s=\theta(\theta-n+1)$ and $q=(f(\theta)-f(c))/(\theta-c)$. The vector $v=(v_0,v_1,v_2)$ represents the element

$$
\alpha=dv_0+qv_1+d\theta v_2=x+y\theta+zs.
$$

Here $z=v_1,\ y=(c-1)z+dv_2,\ x=(c(c-n)+n-1)z+dv_0$. Multiplication by $\theta$ in the basis $(d,q,d\theta)$ is $A$. Its basis determinant relative to $(1,\theta,\theta^2)$ is $-d^2$. The determinant for $(\alpha,\theta\alpha,\theta^2\alpha)$ consequently gives $|N(\alpha)|=d^2D$. We need only consider absolute norms up to $d^2L$. Irreducibility follows from the rational root test at $1,-1$ for the traces used.

For all reached traces the program verifies that the cubic has one real root within $1/8$ of each of $0,1,n-1$. Denote them by $r_0,r_1,r_F$. Both $\theta$ and $\theta-1$ are units of the order, since $f(0)=f(1)=-1$. Their logarithmic absolute-value vectors span the plane of coordinate sum zero. In the first two coordinates the corresponding two-by-two matrix has diagonal magnitudes greater than $\log 8$ and off-diagonal magnitudes at most $\log(8/7)$. Multiplying by a unit acts by an integral invertible matrix commuting with $A$, so it preserves the standard forms obtainable from a generator.

Translate the vector $(\log|\alpha(r_i)|)_i$ toward the constant vector $\tfrac13\log|N(\alpha)|$ by rounding its two coordinates in that logarithmic unit basis. The two remaining coefficients have magnitude at most $1/2$. Set $T=|n|+3,\ m=\lceil(d^2L)^{1/3}\rceil,\ U=2m\lceil\sqrt T\rceil,\ V=mT$. The unit-adjusted generator satisfies

$$
|\alpha(r_0)|,|\alpha(r_1)|\le U,\qquad |\alpha(r_F)|\le V.
$$

For example, $1/|r_0|=|r_0-1|\,|r_0-(n-1)|\le(9/8)T$, and $|r_0-1|$ and its inverse are at most $8/7$. The identity at $r_1$ similarly bounds $1/|r_1-1|$. At the far root both units and their inverses are at most $T$. Taking the square root of the two factors bounds the effect of rounding.

Put $h=T-6$. The two near roots are at least $3/4$ apart, and the far root is at least $h$ from either. Lagrange interpolation for the leading coefficient $z$ gives $|z|\le 8U/(3h)+V/h^2$. The divided difference at $r_F,r_0$ equals $y+z(1-r_1)$ by Vieta, giving $|y|\le(U+V)/h+|z|/8$. Evaluating at $r_0$ and using $s(r_0)=1/(r_0-1)$ gives $|x|\le U+|y|/8+8|z|/7$. The program rounds these bounds upward, imposes the two congruences for $x,y$, and uses sign symmetry. In particular, every possible standard-form modulus in the stated interval has a representative among the tested generators.

Finally, any sequence that changes trace can group all intervening similarities into a single basis change. The enumeration takes precisely such a change followed by a nonzero trace shift. Every newly reached triple enters the queue. Emptying that queue establishes the stated bound independently of path length.

## Two exact examples

The first candidate has a path $(104,141,70)\to(104,141,-71)\sim(119,211,-71)\to(119,211,140)$. The second has a path $(37,155,70)\sim(110,189,70)\to(110,189,-119)$. Arrows denote Gompf trace shifts and the middle relations are integral similarities. Lean 4.33.1 checked both matrix identities and their explicit determinant-one witnesses. The Python computation and the completeness argument above establish the finite search bound. [Lean certificates](trace-70-sl3z-certificates.lean)
