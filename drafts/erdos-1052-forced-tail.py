"""Exact fixed-exponent, fixed-count search with forced prime-power tails."""

from collections import Counter
from functools import cache
from math import gcd, isqrt, prod


def primes_to(n):
    sieve = bytearray([1])*(n+1)
    sieve[:2] = bytes(2)
    for p in range(2,isqrt(n)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes((n-p*p)//p+1)
    return [n for n,alive in enumerate(sieve) if alive]


small_primes = primes_to(10000)


@cache
def certified_factors(n):
    """Partial trial factorization; discard any uncertified cofactor."""
    parts = []
    for p in small_primes:
        if p*p>n:
            if n>1:
                parts.append(n)
            break
        if n%p==0:
            parts.append(p)
            while n%p==0:
                n//=p
    else:
        if 1<n<small_primes[-1]**2:
            parts.append(n)
    return tuple(parts)


def prefix_base(x):
    for p in certified_factors(x):
        y = x
        while y%p==0:
            y//=p
        return p if y==1 else 0
    # Prefix values in the certified runs are completely factored by trial.
    raise ArithmeticError(f"Uncertified prefix component {x}")


def two_adic(n):
    return (n & -n).bit_length()-1


def search(a,count):
    stats = Counter()
    solutions = set()

    def visit(A,B,path,used,available,m):
        # The unfinished equation is A*product(1+1/x)=B.
        stats["nodes"]+=1
        if A>=B or two_adic(B)<m or gcd(A,used)!=1:
            return
        required = {}
        residual = A
        start = path[-1]+2 if path else 3
        for q in available:
            if A%q==0:
                tail = A
                minimum = 1
                while tail%q==0:
                    tail//=q
                    minimum*=q
                    residual//=q
                while minimum<start:
                    minimum*=q
                required[q]=minimum
        missing = int(residual>1)
        # Every possible source numerator has been trial-divided through 10,000.
        # A residual prime is distinct from the known bases and exceeds 10,000.
        if len(required)+missing>m:
            return
        d=B-A
        if m==1:
            x,rem=divmod(A,d)
            if not rem and x>=start and x%2 and gcd(x,used)==1:
                solutions.add(path+(x,))
            return
        # Two forced-variable closures. The unused partner can be retained as
        # an arbitrary odd integer; certification of any surviving hits follows.
        if m==2 and required:
            stats["pair closures"]+=1
            q = max(required, key=required.get)
            x = required[q]
            while x<=(A+A*B)//d:
                f=d*x-A
                if f>0:
                    y,r=divmod(A*(x+1),f)
                    if not r and y>=start and y%2 and gcd(x,y)==1 and gcd(x*y,used)==1:
                        solutions.add(path+tuple(sorted((x,y))))
                x*=q
            return

        def reachable(x):
            # Unspecified remaining components are at least x, and distinct.
            minima = [max(x,v) for v in required.values()]
            if missing:
                minima.append(max(x,10001))
            minima.extend(x+2*i for i in range(m-len(required)-missing))
            return A*prod(v+1 for v in minima)>=B*prod(minima)

        low = max(start,A//d+1)
        low += low%2==0
        if not reachable(low):
            return
        high=low*2
        while reachable(high):
            high*=2
        left = low
        while high-left>1:
            mid=(left+high)//2
            if reachable(mid):
                left=mid
            else:
                high=mid
        if len(required)+missing==m:
            choices=set()
            for q,x in required.items():
                while x<=left:
                    if x>=low:
                        choices.add(x)
                    x*=q
            if missing and left>=10001:
                choices.update(range(max(low,10001),left+1,2))
        else:
            choices=range(low,left+1,2)
        for x in choices:
            if gcd(x,used)!=1 or two_adic(x+1)>two_adic(B)-(m-1):
                continue
            q=prefix_base(x)
            if not q:
                continue
            num,den=A*(x+1),B*x
            g=gcd(num,den)
            incoming=set(required) | {p for p in certified_factors(x+1) if p!=2}
            visit(num//g,den//g,path+(x,),used*q,incoming,m-1)

    visit(2**a+1,2**(a+1),(),1,certified_factors(2**a+1),count)
    return stats,solutions


def verify_known_controls():
    for a,r,expected in [
        (1,1,{(3,)}), (1,2,{(5,9)}), (2,2,{(3,5)}), (6,4,{(3,5,7,13)}),
        (18,11,{(3,7,11,13,19,37,79,109,157,313,625)}),
    ]:
        _,hits=search(a,r)
        assert hits==expected
        for components in hits:
            assert (2**a+1)*prod(x+1 for x in components)==2**(a+1)*prod(components)
            assert all(prefix_base(x) for x in components)


def nine_component_census():
    verify_known_controls()
    total=Counter()
    for low,stop,nodes,closures in [
        (8,128,2348152,658), (128,256,2692982,760),
        (256,384,4262697,1062), (384,512,3964559,1041),
    ]:
        subtotal=Counter()
        for a in range(low,stop):
            stats,hits=search(a,9)
            assert not hits,(a,hits)
            subtotal.update(stats)
        assert subtotal=={"nodes":nodes,"pair closures":closures}
        print(f"Exponents {low} through {stop-1}: {nodes} nodes, {closures} forced pair closures, no hits.",flush=True)
        total.update(subtotal)
        certified_factors.cache_clear()
    assert total=={"nodes":13268390,"pair closures":3521}


if __name__ == "__main__":
    import sys
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    if not sys.argv[1:]:
        nine_component_census()
    else:
        for a in map(int,sys.argv[2:]):
            stats,solutions=search(a,int(sys.argv[1]))
            print(a,dict(stats),sorted(solutions),flush=True)
