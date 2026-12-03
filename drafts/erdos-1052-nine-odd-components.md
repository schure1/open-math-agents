# Excluding exactly nine odd components

**Computer-assisted result.** No unitary perfect number has exactly nine distinct odd prime divisors. Each odd component here is a full prime power \(q^{v_q(N)}\), with arbitrary positive exponent. Together with Wall's exclusion through eight odd components for any further example, this raises that necessary count to **at least ten**. The finiteness question in Erdős #1052 remains open. [Wall's 1988 paper](https://www.fq.math.ca/Scanned/26-4/wall.pdf) · [Erdős #1052](https://www.erdosproblems.com/1052)

## Why 504 binary exponents suffice

Write \(N=2^a\prod_{i=1}^r x_i\), where \(x_1<\cdots<x_r\) are powers of distinct odd primes. An odd number with nine odd prime factors cannot be unitary perfect because its unitary divisor sum is divisible by \(2^9\), while \(2N\) is not. For even \(N\), the exact balance gives
\[
(2^a+1)\prod_i(x_i+1)=2^{a+1}\prod_i x_i .
\]
Thus \(a+1=\sum_i v_2(x_i+1)\ge r\), and \(2^a+1\mid\prod_i x_i\). Goto's bound \(N<2^{2^k}\) for a unitary perfect number with \(k\) distinct prime divisors applies with \(k=r+1\). Because \(N\ge2^a(2^a+1)>2^{2a}\), it gives \(a<2^r\). For \(r=9\) one must check precisely \(8\le a\le511\). No upper size cutoff on an individual odd component is assumed. [Goto's Theorem 1](https://doi.org/10.1216/rmjm/1194275935)

## Forced primes at each prefix

For a fixed \(a\) begin with \(A/B=(2^a+1)/2^{a+1}\). After selecting an increasing prefix of components multiply by their factors \((x+1)/x\) and reduce to lowest terms. With \(m\) components left the necessary identity is
\[
                 A\prod_{\rm remaining}(1+1/x)=B .
\]
It implies \(A<B\) and \(v_2(B)\ge m\). A prime dividing \(A\) must occur in the denominator of the remaining product. If it was already used as a base in the fixed prefix, the node is impossible. Otherwise each known \(q\mid A\) needs a separate remaining prime power \(q^e\), with \(e\ge v_q(A)\).

The replay trial-divides \(2^a+1\) and each new \(x+1\) through the primes up to 10,000, or until the remainder is certified prime. At the root all small odd prime factors of \(A\) are known. At the next node every such factor was either a factor of the preceding numerator or newly supplied by \(x+1\). Cancellation can only remove factors. Therefore, after removing every known factor of \(A\) to its full multiplicity, a residual integer greater than 1 requires **at least one more distinct odd base above 10,000**. This uses no primality assertion for the residual. The program reserves one slot even if that residual needs several.

Let \(s\) be the smallest admissible next odd component (3 at the root and two greater than the preceding one thereafter). For each known mandatory \(q\), let \(t_q\) be the least power of \(q\) at least \(s\) and divisible by \(q^{v_q(A)}\). If all remaining components are at least \(X\ge s\), the mandatory component for \(q\) is at least \(\max(X,t_q)\). A reserved residual component is at least \(\max(X,10001)\). After reserving those slots, the remaining \(\ell\) components, in their own increasing order, are at least \(X,X+2,\ldots,X+2(\ell-1)\). These bounds may overlap across groups, which only enlarges the resulting upper bound on their abundancy product.

Multiply \(1+1/u\) over this list of minima \(u\). Feasibility requires the result to be at least \(B/A\). The bound decreases as \(X\) increases, so exponential search and integer bisection bound the smallest unchosen component from above. With \(m\ge2\), its lower bound is also strictly greater than \(A/(B-A)\), since the other factors are greater than one. If every slot is forced, it suffices to enumerate powers of the known bases and, when a residual slot is reserved, odd candidates at least 10001. Otherwise the program scans the full odd interval. Before recursing it checks coprimality with the prefix, primality of the base by trial division, and the remaining binary valuation budget. An uncertified prefix would raise an error rather than discard a branch. All 504 slices completed.

## Closing the final factors

With one slot left, its numeric value must equal \(A/(B-A)\). With two slots \(x,y\) left, put \(d=B-A\). Then
\[
                 (dx-A)(dy-A)=AB .
\]
Both factors on the left are positive integers, so both components are at most \((A+AB)/d\). If a known prime \(q\mid A\) is present, one of the two components must be a power of \(q\). Enumerate all its powers \(x\) from the mandatory lower bound to this upper bound; their number grows only logarithmically. The partner is uniquely \(y=A(x+1)/(dx-A)\). Either ordering of the two is allowed. If no forced prime has been identified, the ordinary ordered interval search runs through the last-but-one component. At the terminal test an odd integral partner coprime to the prefix is retained even if its prime-power status is unknown. Empty output therefore excludes actual completions.

## Exact replay

| Binary exponent \(a\) | Slices | Prefix nodes visited | Two-slot forced-prime closures | Surviving tails |
| --- | ---: | ---: | ---: | ---: |
| 8–127 | 120 | 2,348,152 | 658 | 0 |
| 128–255 | 128 | 2,692,982 | 760 | 0 |
| 256–383 | 128 | 4,262,697 | 1,062 | 0 |
| 384–511 | 128 | 3,964,559 | 1,041 | 0 |
| **Total** | **504** | **13,268,390** | **3,521** | **0** |

The same entry point first checks five positive controls. At their own component counts and binary exponents it recovers the odd parts of \(6,60,90,87360\), and \(146361946186458562560000\). The last control, with eleven odd components, recovers \(3,7,11,13,19,37,79,109,157,313,625\). It verifies the balance and the prime-power status of every control component. [Standard-library checker](erdos-1052-forced-tail.py)

    python -B drafts/erdos-1052-forced-tail.py
