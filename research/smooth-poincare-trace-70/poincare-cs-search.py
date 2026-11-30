"""Search for integral conjugations and Gompf moves of Cappell–Shaneson matrices.

The all-integer search is exhaustive within the requested trace interval.
The accompanying research note proves why each set of candidate vectors is finite.
"""

from fractions import Fraction
from collections import deque
from math import ceil, gcd, isqrt


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def cross(x, y):
    a, b, c = x
    d, e, f = y
    return (b*f-c*e, c*d-a*f, a*e-b*d)


def det(x, y, z):
    return dot(cross(x, y), z)


def act(rows, v):
    return tuple(dot(row, v) for row in rows)


def add(x, k, y):
    return tuple(a+k*b for a, b in zip(x, y))


def bezout(a, b):
    x, y, u, v = 1, 0, 0, 1
    while b:
        q, r = divmod(a, b)
        a, b, x, u, y, v = b, r, u, x-q*u, v, y-q*v
    if a < 0:
        return -a, -x, -y
    return a, x, y


def standard(c, d, n):
    fc = c*(c-1)*(c-(n-1))-1
    assert d != 0 and fc % d == 0
    return ((0, -fc//d, (c-1)*(n-c-1)), (0, c, d), (1, 0, n-c))


def exhaustive_vectors(state, max_d):
    """Use the two units theta and theta-1 to bound every relevant generator."""
    c, d, n = state
    assert abs(n) >= 60 and d > 0
    T = abs(n) + 3
    # Verify the root isolation used in the proof by signs at eighths.
    def sign_at_eighth(k):
        return k*(k-8)*(k-8*(n-1))-512
    for center in (0,1,n-1):
        assert sign_at_eighth(8*center-1)*sign_at_eighth(8*center+1) < 0
    m = 1
    while m**3 < d*d*max_d:
        m += 1
    near = 2*m*(isqrt(T-1)+1)
    far = m*T
    dist = T-6
    zmax = ceil(Fraction(8*near,3*dist) + Fraction(far,dist**2))
    ymax = ceil(Fraction(near+far,dist) + Fraction(zmax,8))
    xmax = ceil(near + Fraction(ymax,8) + Fraction(8*zmax,7))
    const = c*(c-n)+n-1
    for z in range(zmax+1):
        for y in range(-ymax+((c-1)*z+ymax)%d,ymax+1,d):
            for x in range(-xmax+(const*z+xmax)%d,xmax+1,d):
                if (z,y,x) <= (0,0,0):
                    continue
                # Determinant of multiplication by x+y*theta+z*theta*(theta-n+1).
                t = 2-n
                a, b = x+(n-1)*y, x+y+t*z
                norm = x*(a*b-z*(y+z))-z*(y*b-z*z)+(y+t*z)*(y*(y+z)-a*z)
                if abs(norm) <= max_d*d*d:
                    assert norm and norm%(d*d) == 0
                    yield ((x-const*z)//d, z, (y-(c-1)*z)//d), abs(norm)//(d*d)


def conjugates(state, max_d):
    c,d,n = state
    A = standard(c,d,n)
    seen = set()
    for v, expected_modulus in exhaustive_vectors(state, max_d):
        av = act(A,v)
        aav = act(A,av)
        p = cross(av,v)
        signed = dot(p,aav)
        D = abs(signed)
        assert D == expected_modulus
        if gcd(*p) != 1:
            continue
        g,x,y = bezout(p[0],p[1])
        _,s,t = bezout(g,p[2])
        w = (x*s,y*s,t)
        # det(v,w,Av)=1 initially. Choose sign to make D positive.
        sign = 1 if signed >= 0 else -1
        w = tuple(sign*a for a in w)
        C0 = n - sign*det(v,w,aav)
        C = C0 % D
        if (C,D) in seen:
            continue
        w = add(w,(C-C0)//D,av)
        w = add(w,-sign*det(v,w,act(A,w)),v)
        B = (v,w,av)
        X = standard(C,D,n)
        assert abs(det(*B)) == 1
        assert [act(A,b) for b in B] == [act(tuple(zip(*B)),col) for col in zip(*X)]
        seen.add((C,D))
        yield (C,D,n), B


KNOWN = set(range(-64,70)) | {-73,-69,-67,-66,71,72,74,78}


def search(start, bound):
    """Stop at a known trace, or return every state reachable after a trace change."""
    frontier = deque([start])
    predecessor = {start: None}
    while frontier:
        state = frontier.popleft()
        n = state[2]
        for other, basis in conjugates(state, bound + abs(n)):
            c, d, _ = other
            for t in range(-bound + (n + bound) % d, bound + 1, d):
                target = (c, d, t)
                if t == n or target in predecessor:
                    continue
                predecessor[target] = (state, other, basis)
                if t in KNOWN:
                    path = []
                    while predecessor[target] is not None:
                        state, other, basis = predecessor[target]
                        path.append((state, other, basis, target))
                        target = state
                    return list(reversed(path)), set(predecessor)
                frontier.append(target)
    return [], set(predecessor)


if __name__ == "__main__":
    from argparse import ArgumentParser

    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--bound", type=int, default=1500)
    args = parser.parse_args()
    if args.bound < 150:
        parser.error("the published positive control requires --bound at least 150")
    if not __debug__:
        raise RuntimeError("run without -O to keep the arithmetic checks enabled")

    # Compare with the four exceptional paths exhibited in Iwaki, Section 5.A.
    for c, d in ((47, 151), (59, 187), (186, 199), (96, 203)):
        control, _ = search((c, d, 70), 150)
        assert control and control[-1][-1][2] in KNOWN
        print("Known standard control", (c, d), "reached trace", control[-1][-1][2], flush=True)

    exhausted = []
    for c, d in ((104, 141), (37, 155)):
        start = c, d, 70
        path, visited = search(start, args.bound)
        if path:
            print(start, "reached a known trace:", path, flush=True)
        else:
            exhausted.append(visited)
            traces = {state[2] for state in visited}
            print(start, "exhausted:", len(visited), "states after trace changes,",
                  len(traces), "distinct traces, no known target", flush=True)
    if len(exhausted) == 2:
        print("Reachable triples common to the two searches:", len(exhausted[0] & exhausted[1]))
