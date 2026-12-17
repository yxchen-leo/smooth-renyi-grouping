"""Exact small tests and a high-precision illustration. Standard library only."""
from decimal import Decimal as D, localcontext
from itertools import combinations_with_replacement, product
from math import isqrt


def require(ok, what):
    if not ok:
        raise ArithmeticError(what)


def truncate(p, s):
    q = []
    for a in p:
        keep = min(a, s)
        q.append(keep)
        s -= keep
    return tuple(q)


def group(p, b):
    return tuple(sum(p[i:i + b]) for i in range(0, len(p), b))


def prefixes(a):
    return tuple(sum(a[:i]) for i in range(1, len(a) + 1))


def small_cases():
    # For every competitor, the retained prefix majorizes it at its own mass.
    count = bounds = 0
    for length in range(1, 7):
        for v in combinations_with_replacement(range(4), length):
            p = v[::-1]
            for w in product(*(range(x + 1) for x in p)):
                q = truncate(p, sum(w))
                a, z = prefixes(q), prefixes(sorted(w, reverse=True))
                require(all(x >= y for x, y in zip(a, z)), "majorization")
                count += 1
            for s in range(1, sum(p) + 1):
                for b in range(1, 6):
                    require(group(truncate(p, s), b) == truncate(group(p, b), s),
                            "commutation at block ends")
                    bounds += 1
    print(f"Exact prefix comparisons {count}, grouping identities {bounds}")


def witness():
    # Multiply both sides by the common denominator and then by 3**5.
    require(9**6 == 531441 and 9**6 + 3 == 531444, "input")
    rhs = 531444 * 3**5 + 2**5 * 12**6
    require(rhs == 924660 * 3**5 and 10**6 * 3**5 > rhs, "extension of (86)")
    require((11 - 6)**2 < 32 < (12 - 6)**2, "integer threshold for rho=1")
    print("B=3, rho=5: scaled left side > 1000000, right side = 924660")


def example(N, quarter):
    """One feasible input, *not* a search for the finite-alphabet maximizer.

    B=4, rho=1. The retained vector u has head 1/3 and a constant
    tail containing m entries. We take m divisible by 4. For error
    1/4 the normalized last retained mass is 3/(m*(m+4)).
    """
    if quarter:
        # 3/(m(m+4)) >= 1/(4(N-1-m)) iff (m+8)**2 <= 12*N+52.
        m = (isqrt(12 * N + 52) - 8) // 4 * 4
        require(m + 1 < N and 12 * (N - 1 - m) >= m * (m + 4), "tail too large")
        require((m + 12)**2 > 12 * N + 52, "residue choice")
    else:
        m = (N - 1) // 4 * 4
    require(m >= 4 and m % 4 == 0, "incomplete block")
    with localcontext() as ctx:
        ctx.prec = 70
        a, x = D(1) / 3, D(2) / (3 * m)
        first = (a * a + 3 * x * x).sqrt()
        R = first + (m // 4 - 1) * 2 * x + x
        ratio = R * R - (a * a + m * x * x)
        v = a / D(3 * N).sqrt() if quarter else (1 - a) / N
        return m + 1, (D(1) / 3 - ratio) / (2 * v)


def illustration():
    print("Illustrative Decimal values, B=4, rho=1, normalized loss of the construction")
    for eps in (False, True):
        for N in (10**2, 10**4, 10**6, 10**8, 10**12):
            n, value = example(N, eps)
            print(f"eps={'1/4' if eps else '0'}, N={N}, retained={n}, loss/(2v)={value:.8f}")
        require(abs(value - 1) < D("0.0001"), "large-N arithmetic diagnostic")


if __name__ == "__main__":
    witness()
    small_cases()
    illustration()
