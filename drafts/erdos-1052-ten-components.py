"""Exact ten-odd-component search, reserving large binary-valuation donors."""

from collections import Counter
from functools import cache
from importlib import import_module
from math import gcd, prod
from pathlib import Path
import json
import re

prior = import_module("erdos-1052-forced-tail")
v2 = prior.two_adic


@cache
def certified(n):
    return prior.certified_factors(n)


def next_power(q, minimum, start):
    while minimum < start:
        minimum *= q
    return minimum


@cache
def proven_prime(n):
    """Pocklington certificate from a partially factored n - 1, or trial division."""
    if n < 2 or n % 2 == 0:
        return n == 2
    if n < 10**8:
        return certified(n) == (n,)
    if pow(2, n - 1, n) != 1:
        return False
    rest = n - 1
    known = set(certified(rest))
    for p in known:
        while rest % p == 0:
            rest //= p
    if rest > 1 and proven_prime(rest):
        known.add(rest)
        rest = 1
    if ((n - 1) // rest) ** 2 <= n:
        return False
    for p in known:
        if not any(
            pow(b, n - 1, n) == 1 and gcd(pow(b, (n - 1) // p, n) - 1, n) == 1
            for b in range(2, 50)
        ):
            return False
    return True


def read_cunningham_table(file):
    """Extract potential divisors from the three relevant Cunningham tables."""
    rows = {}
    active = False
    index = None
    for line in file.read_text(encoding="ascii").splitlines():
        if line.lstrip().startswith("Table "):
            active = any(("Table " + s + " ") in line for s in ("2+(odd)", "2LM", "2+(4k)"))
            index = None
            continue
        if not active:
            continue
        head = re.fullmatch(r"\s*(\d+)[LM]?\s*", line[:6])
        if head:
            index = int(head[1])
        if index is not None:
            for word in re.findall(r"(?<![A-Za-z0-9])(\d{4,})(?![A-Za-z0-9])", line[6:]):
                y = int(word)
                if y > 10000 and pow(2, index, y) == y - 1:
                    rows.setdefault(index, set()).add(y)
    return rows


@cache
def seed_hints(extend=False):
    file = Path(__file__).with_name("erdos-1052-seed-hints.json")
    rows = dict(json.loads(file.read_text(encoding="ascii")))
    assert all(pow(2, d, q) == q-1 for d, values in rows.items() for q in values)
    if extend:
        source = file.resolve().parents[1] / "research/left-to-solve/snapshot/cunningham-main.txt"
        if source.is_file():
            rows.update({d: v for d, v in read_cunningham_table(source).items() if d > 1023})
    return rows


@cache
def binary_factors(a):
    n = (1 << a) + 1
    hints = set(certified(n))
    for d, values in seed_hints(a > 1023).items():
        if a % d == 0 and (a // d) % 2:
            hints.update(x for x in values if proven_prime(x))
    cofactor = n
    for q in hints:
        assert proven_prime(q) and cofactor % q == 0
        while cofactor % q == 0:
            cofactor //= q
    if cofactor > 1 and proven_prime(cofactor):
        hints.add(cofactor)
    return tuple(sorted(hints))


def search(a, count=10, on_interval=None, base_only=False, on_pair=None):
    stats, hits = Counter(), set()
    binary = (1 << a) + 1

    def visit(A, B, path, start, used, available, m):
        stats["nodes"] += 1
        budget = v2(B)
        if A >= B or budget < m or gcd(A, used) != 1:
            return
        remaining = A
        forced = {}
        for q in available:
            if remaining % q:
                continue
            minimum = 1
            while remaining % q == 0:
                minimum *= q
                remaining //= q
            forced[q] = q if base_only else next_power(q, minimum, start)

        residual = int(remaining > 1 and not base_only)
        if len(forced) + residual > m:
            return
        dyadic_caps = sum(v2(q+1) for q in forced)
        has_binary_residual = residual and gcd(remaining,binary)>1
        slots = m-len(forced)-int(bool(has_binary_residual))
        if has_binary_residual:
            dyadic_caps += 1 if a % 2 == 0 else 2
        if slots == 0 and dyadic_caps < budget:
            return
        donor = ((1 << max(1,(budget-dyadic_caps+slots-1)//slots))-1) if slots else 1
        gap = B-A
        if m == 1:
            x, rem = divmod(A,gap)
            if not rem and x>=start and x%2 and gcd(x,used)==1:
                hits.add(tuple(sorted((*path,x))))
            return
        if m == 2 and forced:
            stats["pair closures"] += 1
            q = max(forced,key=forced.get)
            upper = (A+A*B)//gap
            other = max(start, (1 << max(1,budget-v2(q+1))) - 1)
            if other*gap>A:
                upper = min(upper,A*(other+1)//(other*gap-A))
            if on_pair is not None:
                on_pair(path, A, B, q, start)
            x = next_power(q, forced[q], start)
            while x<=upper:
                dx = gap*x-A
                if dx>0:
                    y,rem = divmod(A*(x+1),dx)
                    if not rem and y>=start and y%2 and gcd(x,y)==1 and gcd(x*y,used)==1:
                        hits.add(tuple(sorted((*path,x,y))))
                x *= q
            return

        def reachable(x):
            minima = [max(x,y) for y in forced.values()]
            if has_binary_residual:
                minima.append(max(x,10001))
            free = [x] * slots if base_only else [x+2*i for i in range(slots)]
            if free:
                if residual and not has_binary_residual:
                    free[-1] = max(free[-1],10001)
                free[-1] = max(free[-1],donor)
            minima.extend(free)
            return A*prod(y+1 for y in minima)>=B*prod(minima)

        low = max(start,A//gap+1)
        low += low%2==0
        if not reachable(low):
            return
        high = low*2
        while reachable(high):
            high *= 2
        left = low
        while high-left>1:
            mid = (high+left)//2
            if reachable(mid):
                left=mid
            else:
                high=mid
        if on_interval is not None:
            on_interval(path, low, left)
        if len(forced)+residual == m:
            choices = set()
            for q,y in forced.items():
                y = next_power(q, y, start)
                while y<=left:
                    if y>=low:
                        choices.add(y)
                    y *= q
            if residual:
                choices.update(range(max(10001,low),left+1,2))
        else:
            choices = range(low,left+1,2)
        for x in choices:
            if gcd(x,used)>1 or v2(x+1)>budget-m+1:
                continue
            q = prior.prefix_base(x)
            if not q:
                continue
            num,den = A*(x+1), B*x
            g = gcd(num,den)
            incoming = set(forced).union(p for p in certified(x+1) if p!=2)
            visit(num//g,den//g,path+(x,),x+2,used*q,incoming,m-1)

    visit(binary,1<<(a+1),(),3,1,binary_factors(a),count)
    return stats,hits


def verify_known_controls():
    controls = [
        (1, 1, (3,)), (1, 2, (5, 9)), (2, 2, (3, 5)),
        (6, 4, (3, 5, 7, 13)),
        (18, 11, (3, 7, 11, 13, 19, 37, 79, 109, 157, 313, 625)),
    ]
    for a, r, expected in controls:
        _, hits = search(a, r)
        assert hits == {expected}, (a, r, hits)
        assert (2**a + 1) * prod(x + 1 for x in expected) == 2**(a+1) * prod(expected)
        assert all(prior.prefix_base(x) for x in expected)


def census(count=10):
    bands = {
        9: [(8, 128, 22257, 42), (128, 256, 932, 0),
            (256, 384, 7625, 0), (384, 512, 5169, 0)],
        10: [(9, 128, 2172790, 23), (128, 256, 127817, 0),
             (256, 384, 573330, 0), (384, 512, 310364, 0),
             (512, 640, 517490, 0), (640, 768, 294998, 0),
             (768, 896, 292322, 0), (896, 1024, 301855, 0)],
    }
    verify_known_controls()
    total = Counter()
    for low, stop, nodes, closures in bands[count]:
        stats = Counter()
        for a in range(low, stop):
            local, hits = search(a, count)
            assert not hits, (a, hits)
            stats.update(local)
        assert (stats["nodes"], stats["pair closures"]) == (nodes, closures), stats
        total.update(stats)
        print(f"{low}–{stop-1}: {nodes:,} nodes, {closures} forced pair closures, no hits.",
              flush=True)
    print(f"Total: {total['nodes']:,} nodes, {total['pair closures']} closures.")


if __name__ == "__main__":
    import sys
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    if len(sys.argv) < 3:
        census(int(sys.argv[1]) if len(sys.argv) == 2 else 10)
    else:
        count = int(sys.argv[1])
        for a in map(int, sys.argv[2:]):
            stats, hits = search(a, count)
            print(a, dict(stats), sorted(hits), flush=True)
