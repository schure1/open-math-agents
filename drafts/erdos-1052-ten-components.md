# Unitary perfect numbers with ten odd prime factors

**Computer-assisted theorem.** No unitary perfect number has exactly ten distinct odd prime factors. Each odd prime may have any positive exponent. Taken together with the earlier nine-component census and Wall's bound, any example beyond the five known ones has **at least eleven distinct odd prime factors**. The known fifth example has eleven. This leaves open the existence of further examples at that count and above. [Nine-component census](erdos-1052-nine-odd-components.md) · [Wall, 1988](https://www.fq.math.ca/Scanned/26-4/wall.pdf)

## Finite reduction

Write the odd prime-power components as \(x_1<\dots<x_{10}\). An odd candidate is impossible because its unitary divisor sum is divisible by \(2^{10}\) while twice the candidate has binary valuation one. For an even candidate \(N=2^a\prod x_i\), the defining identity is
\[
 (2^a+1)\prod_i(x_i+1)=2^{a+1}\prod_i x_i.
\]
The binary valuation gives \(a+1\ge10\), and the odd integer \(2^a+1\) divides \(\prod x_i\). Goto's Theorem 1 gives \(N<2^{2^{11}}\) for a unitary perfect number with eleven distinct prime factors. Combining this with \(N>2^{2a}\) leaves exactly \(9\le a\le1023\). [Goto, 2007](https://doi.org/10.1216/rmjm/1194275935)

After any chosen prefix, write the remaining balance in lowest terms as \(A\prod_i(1+1/x_i)=B\), with \(m\) components left. The numerator \(A\) is odd on all possible prefixes. Hence \(b=v_2(B)=\sum_i v_2(x_i+1)\). Every known prime \(q\mid A\) forces a distinct remaining power \(q^e\) satisfying \(e\ge v_q(A)\). Trial division of each numerator source through \(10\,000\) ensures that, after stripping all known prime powers from \(A\), a remaining factor \(R>1\) requires a fresh base exceeding \(10\,000\). These facts and the exact ordered enumeration follow the nine-component argument. [Derivation of the prefix search and final two-factor identity](erdos-1052-nine-odd-components.md)

## Reserving the binary valuation

For any odd prime \(q\) and \(e>0\), the quantity \(v_2(q^e+1)\) is \(v_2(q+1)\) for odd \(e\) and one for even \(e\). Charge each forced power at most \(v_2(q+1)\) units of the remaining binary valuation. If \(\gcd(R,2^a+1)>1\), reserve one more component for an unknown prime \(p\mid 2^a+1\). For even \(a\) the order of 2 modulo \(p\) divides \(2a\) but does not divide \(a\), so it is divisible by four. Thus \(p\equiv1\bmod4\) and its power contributes just one unit. For odd \(a\) the contribution is at most two units. Indeed, a prime \(p\equiv7\bmod8\) makes 2 a quadratic residue, whose order divides \((p-1)/2\), an odd integer. An odd-order element cannot have a power equal to \(-1\).

Let \(C\) be the sum of the charged upper bounds and \(k\) the number of still unassigned slots. When \(k=0\), feasibility requires \(b\le C\). When \(k>0\), at least one of these \(k\) remaining components has
\[
 x_i \ \ge\ 2^{\max(1,\lceil(b-C)/k\rceil)}-1.
\]
Apply this lower bound to the largest of the \(k\) free components. When the residual \(R>1\) does not share a factor with the binary seed, a free component must exceed \(10\,000\) as well. Taking the maximum of those two lower bounds for the largest free slot is valid even if two different components supply them.

To bound the smallest remaining component, suppose all are at least \(X\). A mandatory \(q\)-component has lower bound \(\max(X,q^e)\) using its smallest allowed power. A reserved unknown binary prime power has lower bound \(\max(X,10001)\). The remaining \(k\) values in increasing order are at least \(X,X+2,\ldots,X+2(k-1)\), augmented at the last position by the preceding bounds. Denote the resulting list by \(w_i\). If \(A\prod_i(w_i+1)<B\prod_i w_i\), every completion with this lower bound \(X\) is impossible. The left-to-right ratio decreases with \(X\), so integer bisection finds a rigorous upper bound on the next component. The full odd interval is scanned unless every slot is already forced, in which case only the forced powers and any possible residual slot are needed.

For two remaining components, put \(d=B-A>0\). If \(q\) is forced, enumerate \(x=q^e\) up to \((A+AB)/d\) using \((dx-A)(dy-A)=AB\). Its partner obeys \(y\ge Y=\max(\text{start},2^{\max(1,b-v_2(q+1))}-1)\). When \(dY>A\), the decreasing relation \(x=A(y+1)/(dy-A)\) also gives \(x\le A(Y+1)/(dY-A)\). Every integral odd coprime partner surviving the exact equation would be reported, even if its prime-power status had not yet been proved. The final output is empty.

## Certified factor hints

The checker extracts candidate divisors from three tables in the local Cunningham archive and checks \(2^d\equiv-1\bmod q\). Such a divisor also divides \(2^a+1\) when \(a/d\) is an odd integer. Before using the candidate as a prime, the checker proves primality by trial division or Pocklington's criterion. In the latter case it finds a certified divisor \(F\mid q-1\) with \(F^2>q\). For each prime \(p\mid F\) it supplies a base \(b\) with \(b^{q-1}=1\bmod q\) and \(\gcd(b^{(q-1)/p}-1,q)=1\). A prime divisor of \(q\) must then equal one modulo \(F\) by the order conditions, hence exceed \(\sqrt q\). Every uncertified factor hint is ignored. Candidate completeness plays no role. The archived file used for the counts below has SHA-256 \(\texttt{5a917968983744c9eaba595a553b4867952e06ee1ad78eb5dc30c8cb3d278670}\). The 2,805 candidate values needed through index 1,023 are included with the checker. A fresh checkout can replay the census using those values. [Tracked numeric hints](erdos-1052-seed-hints.json) · [Cunningham Project source table](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt)

## Replay

| Binary exponents | Slices | Prefix nodes | Final forced-pair checks | Hits |
|---|---:|---:|---:|---:|
| 9–127 | 119 | 2,172,790 | 23 | 0 |
| 128–255 | 128 | 127,817 | 0 | 0 |
| 256–383 | 128 | 573,330 | 0 | 0 |
| 384–511 | 128 | 310,364 | 0 | 0 |
| 512–639 | 128 | 517,490 | 0 | 0 |
| 640–767 | 128 | 294,998 | 0 | 0 |
| 768–895 | 128 | 292,322 | 0 | 0 |
| 896–1023 | 128 | 301,855 | 0 | 0 |
| **Total** | **1,015** | **4,590,966** | **23** | **0** |

Run from the repository root with Python 3 and assertions enabled. The program first recovers all five known examples at their respective component counts. Its nine-component replay visits 35,983 nodes and runs 42 forced-pair checks across 504 slices. The original nine-component search used 13,268,390 nodes and imposes fewer pruning tests. [Ten-component checker](erdos-1052-ten-components.py) · [Original nine-component checker](erdos-1052-forced-tail.py)

    python -B drafts/erdos-1052-ten-components.py
    python -B drafts/erdos-1052-ten-components.py 9
