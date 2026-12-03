# Lean verification of the ten-component exclusion

The statement in [the final module](erdos-1052-ten-exclusion.lean) is

```lean
Erdos1052Ten.no_ten_odd_bases {n : ℕ}
    (hn : Erdos1052.IsUnitaryPerfect n) : (Erdos1052Nine.oddBases n).card ≠ 10
```

Here `oddBases n` is the set of prime divisors of `n` other than two. Each of these primes may have any positive exponent. The antecedent is the upstream formal-conjectures definition of a unitary perfect number.

Lean 4.33.1 kernel-checked this theorem on 3 December 2026 after all 1,015 binary exponents were covered. The final axiom report lists exactly `propext`, `Classical.choice` and `Quot.sound`. The 53 local Lean modules in its import closure use ordinary kernel reduction for the numerical certificates.

## Reduction to a finite interval

For the ordered odd prime powers \(x_i\) of an actual candidate, factorization of the unitary divisor sum gives

\[
(2^a+1)\prod_i(x_i+1)=2^{a+1}\prod_i x_i.
\]

The list has ten entries, which gives \(a\ge9\) by the valuation at two. A sorted-prefix bound gives \(a<2^{10}\). Both reductions are proved in Lean from the upstream hypothesis. [Finite reduction](erdos-1052-ten-bridge.lean) · [Sorted-prefix bound](erdos-1052-greedy-prefix.lean)

## Two cuts for a single unassigned component

At a reduced state with remaining balance \(A\prod(x_i+1)=B\prod x_i\), each known prime \(q\mid A\) must be the base of a remaining component. Write \(Q\) for a set of such primes. Suppose there is exactly one more component than there are primes in \(Q\). If the next component \(x\) is a power of a prime in \(Q\), the ordinary prime-power enumeration covers it. Otherwise it satisfies both of the following conditions.

* Each assigned component \(q^e\) contributes at most \(v_2(q+1)\) to the binary budget. Therefore \(2^{\max(0,v_2(B)-\sum_{q\in Q}v_2(q+1))}\) divides \(x+1\). The search can enumerate this one residue class directly. [Single-donor congruence](erdos-1052-ten-single-donor.lean)
* Every divisor of \(x+1\) coprime to \(\prod_{q\in Q}q\) divides \(B\). Indeed, it is coprime to \(x\) and to each of the remaining components, all of which are powers of primes in \(Q\). The search proposes such a divisor and checks all three divisibility or coprimality conditions before excluding a head. [Successor support](erdos-1052-ten-successor-support.lean)

These conditions can generate the possible successors directly. Take the required power of two \(d\mid x+1\), and write \(z=(x+1)/d\). Every prime dividing \(z\) belongs to \(Q\) or divides \(B\). For an outside prime power \(p^j\mid z\), the product \(dp^j\) must divide \(B\). Enumerating products under these restrictions and the upper bound on \(x\) avoids scanning a long progression of integers. In two of the hardest windows, the congruence gives 38,855 and 58,186 integers. The divisor test produces 14 and 38 candidate heads, respectively. [Divisor enumeration](erdos-1052-ten-smooth-donor.lean) · [Checked windows](erdos-1052-ten-smooth-donor-windows.lean)

Two remaining components admit a direct reconstruction. If one is \(x=q^e\), the partner must equal \(A(x+1)/(Bx-A(x+1))\) with positive denominator. At \(a=18\), the pair \((125,315)\) satisfies the residual equation at \((A,B)=(625,632)\), but the common divisor five excludes it. [Exact partner and coprimality test](erdos-1052-ten-pair.lean)

The successor argument also gives a possible cut for higher counts. Suppose \(k\) slots are unassigned, with \(x\) in one of them. Then \((x+1)/\gcd(x+1,B)\) divides the product of the remaining odd components, since \(x\) is coprime to its successor. Remove every factor supported on \(Q\) from this quotient. Its remainder divides the product of the other \(k-1\) unassigned prime powers, so it has at most \(k-1\) distinct prime divisors. For \(k=2\) the remainder is one or a single prime power. The Lean replay uses the \(k=1\) specialization above.

## Numerical cases

The final cover uses disjoint sets of binary exponents.

| Cases | Count | Certificate |
| --- | ---: | --- |
| Direct and shallow | 849 | [Direct](erdos-1052-ten-direct.lean), [shallow](erdos-1052-ten-shallow.lean) |
| Named-power floors and residual seed factors | 155 | [Group 1](erdos-1052-ten-regular-1.lean), [group 2](erdos-1052-ten-regular-2.lean), [group 3](erdos-1052-ten-regular-3.lean) |
| Additional certified prime factors | 7 | [Fermat slices](erdos-1052-ten-fermat-slices.lean), [five more exponents](erdos-1052-ten-extra-strong.lean) |
| Single-donor search | 4 | [16](erdos-1052-ten-hard-16.lean), [18](erdos-1052-ten-hard-18.lean), [20](erdos-1052-ten-hard-20.lean), [28](erdos-1052-ten-hard-28.lean) |

The two largest searches use independently checked subtrees. A subtree key records the number of remaining components, reduced numerator and denominator, lower bound, and product of the used components. Once Lean proves that no genuine tail fits this key, another run can skip exactly matching states. Both the trunk and the selected subtrees are checked. The exponent 16 uses 33 terminal prefixes and three internal cuts. Exponent 20 uses eight terminal prefixes and one internal cut. [Subtree rule](erdos-1052-ten-cut.lean)

## Reproduction

With the pinned Lean 4.33.1 toolchain and the existing Mathlib/formal-conjectures setup, the following command builds the complete import chain from source. Supply the local runtime directory and a new build directory.

```
python drafts/erdos-1052-nine-lean-replay.py --runtime RUNTIME --build BUILD --jobs 2 erdos-1052-ten-exclusion
```
