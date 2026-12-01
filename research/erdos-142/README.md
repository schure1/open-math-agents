# A lower bound for three-term progression-free sets from a larger torus block

Let $r_3(N)$ be the maximum size of a subset of $\{1,\ldots,N\}$ containing no nonconstant three-term arithmetic progression. Write $\log$ for the natural logarithm and set

$$
\sigma=\frac12-\frac{1}{2\sqrt6},\qquad \kappa=2\sqrt{\log(1/\sigma)}.
$$

**Theorem.** For each integer $N\geq\sigma^{-16}$,

$$
r_3(N)\geq c_0\frac{N}{(\log N)^{1/4}}\exp(-\kappa\sqrt{\log N}).
$$

One may take $c_0=3\sigma(\log(1/\sigma))^{1/4}\exp(-1/\sigma)/(2720\sqrt2\,\pi e)$.

The density parameter $\sigma$ is strictly larger than $7/24$ in the lower bound of Elsholtz, Hunter, Proske, and Sauermann, and than $73/250$ in Cairn claim C-58. The block below optimizes the common slope of the affine boundaries in C-58 and uses a convex potential whose range grows only inversely with the vertical gap. The passage to the integers uses a random affine embedding in the torus as in Green and Wolf. [Elsholtz, Hunter, Proske, and Sauermann](https://arxiv.org/html/2406.12290v1) · [Cairn claim C-58 and its proof source](https://cairn-commons.com/claims/C-58) · [Green and Wolf](https://arxiv.org/html/0810.0732v1)

## The block and its area

Take $1/2<c<3/4$, and put $f=c/3$, $b=1/4-f$, and $b_+=c/6$. For a gap $0<g<1/3$, define $T_g\subset\mathbb T^2$ using the following real lifts $(s,a)$. The first coordinate lies in $(0,5/6)$ throughout. In the lower band take

$$
0<s\leq 1/2,\qquad |a|<\ell(s):=\min(1/4,b+cs).
$$

In the upper band take

$$
s=1/2+t,\qquad g<t<1/3,\qquad a=q+u,\qquad
q\in\{1/4,3/4\},\quad |u|<w(t):=\min(1/8,b_++ct,f-ct).
$$

Use $u=a$ in the lower band. These lifts and local coordinates $u$ are unique for each point in the block. The lower-band arc may cross zero modulo one. Each upper-band arc stays in $[0,1)$, and they are disjoint. In particular $|a|<1$ and $|u|<1/4$ everywhere.

The lower band has area $1/4-f^2/c$, obtained by subtracting the triangular deficit from the capped width $1/2$. For the upper band at $g=0$, the width is $4w(t)$. In the integral of $w(t)$ on $[0,f/c]$, start from the rectangle of height $1/8$. The rising and falling sides remove triangles of heights $1/8-b_+$ and $1/8$, both with slope magnitude $c$. These triangles are disjoint because the lines meet at height $(b_++f)/2=c/4>1/8$. Thus the two bands have limiting area

$$
\frac14-\frac{f^2}{c}+\frac{f}{2c}-\frac{2(1/8-b_+)^2}{c}-\frac{1}{32c}
=\frac12-\frac{c}{6}-\frac1{16c}.
$$

The arithmetic–geometric mean inequality gives $c/6+1/(16c)\geq1/(2\sqrt6)$ with equality at $c=\sqrt{3/8}$. We use this $c$ from now on. Opening the gap removes area at most $g/2$, since the total upper-band arc width is at most $1/2$. Therefore $\mu(T_g)\geq \sigma-g/2$, with $\mu$ the normalized Haar measure.

## Modular midpoints

Suppose $x,y,z\in T_g$ satisfy $x+z=2y$ in $\mathbb T^2$. Denote the lifted coordinates by $s_x,a_x$ and so on. There is no upward wrap in the vertical midpoint equation, in the sense that

$$
2s_y\leq s_x+s_z.
$$

Indeed $2s_y-s_x-s_z$ is an integer less than $2$, and a positive value must be $1$. In that case $s_y>1/2$ and $y$ is in the upper band. Both endpoints cannot be upper, since $s_x+s_z+1>2$ whereas $2s_y<5/3$.

If both endpoints are lower, the upward equation forces $t_y=(s_x+s_z)/2$. It gives

$$
|a_x+a_z-2u_y|<2b+c(s_x+s_z)+2(f-ct_y)=2(b+f)=1/2.
$$

Subtracting $2q_y$, which is a half-integer, contradicts integrality of $a_x+a_z-2a_y$. In the remaining case take $x$ lower and $z$ upper by symmetry. Then $t_y=1/4+(s_x+t_z)/2$ and

$$
|a_x+u_z-2u_y|<b+cs_x+b_++ct_z+2(f-ct_y)
=b+b_++2f-c/2=1/4.
$$

The offset $q_z-2q_y$ is a quarter-integer at distance $1/4$ from the integers. Again the horizontal modular midpoint equation is impossible.

For a triple with $2s_y=s_x+s_z$ and both endpoints in the same band, the midpoint is in that band as well. If the band is lower, the integer $a_x+a_z-2a_y$ has magnitude less than $1$, so it is zero. If the band is upper, write $q_i=1/4+j_i/2$ with $j_i\in\{0,1\}$. Then $2(u_x+u_z-2u_y)$ is an integer of magnitude less than $1$, so it is zero. The original modular equation then forces $j_x+j_z$ even, hence $j_x=j_z$. In either band we obtain

$$
2u_y=u_x+u_z,\qquad a_x-a_z=u_x-u_z.
$$

## A bounded potential with a hinge at the gap

For $s_*=1/2+g/2$ put $H(s)=(s-s_*)_+=\max(0,s-s_*)$ and define

$$
F_g(s,a)=2s^2+8s+\frac{10}{g}H(s)+2u^2.
$$

This is measurable and lies between $0$ and $21/g$ on $T_g$. For every modular midpoint triple as above,

$$
F_g(x)+F_g(z)-2F_g(y)\geq (s_x-s_z)^2+(a_x-a_z)^2.\tag{1}
$$

To prove this, write $s_m=(s_x+s_z)/2$. We have $s_m\geq s_y>0$, so the contribution of $2s^2$ is $(s_x-s_z)^2+4(s_m^2-s_y^2)\geq (s_x-s_z)^2$. The contribution of the hinge is nonnegative by convexity and monotonicity, and the linear contribution is nonnegative. In the horizontal term, the general lower bound is $-4u_y^2>-1/4$.

If $2s_y<s_x+s_z$, then $s_x+s_z-2s_y\geq1$ by integrality. The linear contribution is at least $8$, enough for $(a_x-a_z)^2<4$ and the possible horizontal loss. If $2s_y=s_x+s_z$ and the endpoints are in opposite bands, their distances from $s_*$ are $A,B\geq g/2$ on opposite sides. Their hinge gap at $s_y$ is $B-\max(0,B-A)=\min(A,B)\geq g/2$, where $B$ is on the upper side. This contributes at least $5$, which again suffices. For a same-band triple at exact vertical midpoint, the horizontal identities above give contribution $(u_x-u_z)^2=(a_x-a_z)^2$. This proves (1).

## From the block to an integer set

For a positive integer $m$ and a width $\Delta>0$, normalize Haar measure on $T_g^m$ to a probability measure. The sum of the $m$ independent copies of $F_g$ has variance at most $m(21/g)^2$. By Chebyshev's inequality at least $3/4$ of the mass lies in an interval of length $84\sqrt m/g$ around its mean. If $\Delta\leq\sqrt m/g$, partition that interval into at most $85\sqrt m/(g\Delta)$ intervals of length at most $\Delta$. One interval selects a measurable shell $S\subseteq T_g^m$ with ambient Haar measure

$$
\mu(S)\geq \frac{3}{340}\,\mu(T_g)^m\,\frac{g\Delta}{\sqrt m}.\tag{2}
$$

A modular midpoint triple in $S$ has the sum of squared differences of the endpoint lifts at most $2\Delta$ by (1). Thus the difference of its endpoints lies in

$$
D=\left\{x\in\mathbb T^{2m}:\sum_{i=1}^{2m}\operatorname{dist}(x_i,0)^2\leq 2\Delta\right\}.
$$

Here $\operatorname{dist}$ is the circle distance, which is no greater than the magnitude of any real lift. For $b=m/(2\Delta)>0$, integrate the pointwise bound $1_D(x)\leq e^m\prod_i\exp(-b\operatorname{dist}(x_i,0)^2)$. On the centered fundamental interval $(-1/2,1/2]$, each factor integrates to at most the Gaussian integral $\sqrt{\pi/b}$ over $\mathbb R$. Therefore $\mu(D)\leq (2\pi e\Delta/m)^m$.

Choose $\Delta=\frac{m}{4\pi e}N^{-1/m}$. Multiplication by each positive integer $d$ preserves normalized Haar measure on $\mathbb T^{2m}$. The set of slopes $\theta$ for which $d\theta\in D$ for some $1\leq d<N$ has measure at most $N\mu(D)\leq 2^{-m}<1$. Fix a slope outside that set and retain the $n\in\{1,\ldots,N\}$ with $n\theta+\alpha\in S$. A nonconstant progression of retained indices would give an endpoint difference $d\theta\in D$ with $1\leq d<N$. For this fixed slope, averaging over $\alpha$ gives a progression-free set of size at least $N\mu(S)$.

Finally put $a=\log(1/\sigma)$, $m=\lceil\sqrt{\log N/a}\rceil$, and $g=1/m$. Our threshold gives $m\geq4$, so $0<g<1/3$ and $\Delta\leq m\leq\sqrt m/g$. Since $1/(2m\sigma)\leq1/2$, the inequality $\log(1-x)\geq-2x$ on $[0,1/2]$ gives $\mu(T_g)^m\geq(\sigma-1/(2m))^m\geq\sigma^m\exp(-1/\sigma)$. Using $N\mu(S)/2\leq r_3(N)$ and (2) gives the stated constant through

$$
r_3(N)\geq\frac{3\exp(-1/\sigma)}{2720\pi e}\,N\,m^{-1/2}\exp\bigl(-am-(\log N)/m\bigr).
$$

The exponent cost satisfies $am+(\log N)/m\leq2\sqrt{a\log N}+a$, and $m\leq2\sqrt{\log N/a}$ gives $m^{-1/2}\geq a^{1/4}/(\sqrt2(\log N)^{1/4})$. Since $\exp(-a)=\sigma$, this proves the theorem with the stated $c_0$.

## Comparison with prior bounds

The block slope $c=3/5$ used in C-58 has limiting area $71/240$ before the gap is opened. Even the rational slope $49/80$ has area $6959/23520=71/240+1/23520$. In particular $\sigma>71/240>73/250>7/24$, giving strict improvement over the cited leading constants. The new coefficient is approximately $2.20709$. This is a written lower-bound proof for fixed length three. A matching upper bound and the asymptotic-equivalence target remain open. [C-58 geometry](https://github.com/555tery/quandle-orbit-series/blob/21274b81d4fec2b0e344940ae053c925410dbacf/lean/QuandleResearch/Proofs/Erdos142/Geometry.lean#L13) · [Left to Solve's three-term target](https://lefttosolve.com/p/Erdos142.erdos_142.variants.three)

Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` checks the full explicit bound as `Erdos142LowerBound.rothNumberNat_lower_bound`. Its axiom audit reports `propext`, `Classical.choice`, and `Quot.sound`. Mathlib's `rothNumberNat N` uses $\{0,\ldots,N-1\}$, which has the same extremal number as $\{1,\ldots,N\}$ by translation by one. [Lean theorem](Erdos142LowerBound.lean)
