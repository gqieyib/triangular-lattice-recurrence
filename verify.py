# SPDX-License-Identifier: MIT
# Copyright (c) 2026 gqieyib
"""Exact tests for Uthkarsha's Conjecture 7.3. Python 3.9+, standard library.

The input matrices use the floor and ceiling conditions of Theorem 1.1(c).
No floating point arithmetic or precomputed coefficients are used.
"""
from math import comb, factorial
from itertools import accumulate


def matrices(m):
    rows = range(2*m)
    C = [[int(i % 2 != j % 2 and min(i, j) % 2 == 0)
          for j in rows] for i in rows]
    K = [[int(i//2 <= j//2) + int((j+1)//2 < (i+1)//2)
          for j in rows] for i in rows]
    return C, K


def multiply(A, v):
    return [sum(a*x for a, x in zip(row, v)) for row in A]


def sequence(m, length):
    C, K = matrices(m)
    v = [1]*(2*m)
    values = []
    for _ in range(length):
        w = multiply(C, v)
        values.append(sum(w))
        v = multiply(K, w)
    return values


def coefficients(m):
    # Directly expand the conjectured P(x) in ASCENDING order.
    p = [(-1)**i * comb(2*m+1, i) for i in range(2*m+2)]
    p[-1] -= 1
    for i in range(m+1):
        p[m+1+i] += 2 * (-1)**(m-i) * comb(m, i)
    assert p[-1] == 0 and p[-2] == 1
    return p[-2::-1]  # D(z) in ascending order


def add_power(poly, k, a=1):
    # Add a*(1-z)^k in ascending order.
    for i in range(k+1):
        poly[i] += a * (-1)**i * comb(k, i)


def fraction(m):
    r = [0]*(2*m)
    for j in range(m):
        add_power(r, m+j, m-j)
        add_power(r, m-j-1, m-j)
    d = [0] + [-x for x in r]
    add_power(d, m)
    return r, d


def determinant(A):
    # Bareiss elimination with exact integer divisions.
    n = len(A)
    A = [row[:] for row in A]
    sign = previous = 1
    for k in range(n-1):
        if A[k][k] == 0:
            p = next((j for j in range(k+1, n) if A[j][k]), None)
            if p is None:
                return 0
            A[k], A[p] = A[p], A[k]
            sign *= -1
        pivot = A[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                value = pivot*A[i][j] - A[i][k]*A[k][j]
                A[i][j], rem = divmod(value, previous)
                assert rem == 0
        previous = pivot
    return sign*A[-1][-1]


def verify(m):
    d = 2*m
    C, K = matrices(m)
    # Verify the J C J identity from the second proof, including boundaries.
    for i in range(d):
        for j in range(d):
            assert K[i][j] == sum(C[a][b] for a in (i-1, i) if a >= 0
                                  for b in (j, j+1) if b < d)
    r, denom = fraction(m)
    assert denom == coefficients(m)
    assert sum(denom) == -1 and denom[0] == denom[-1] == 1
    c = sequence(m, 4*d+8)
    for n in range(len(c)):
        val = sum(denom[j]*c[n-j] for j in range(min(d, n)+1))
        assert val == (r[n] if n < d else 0), (m, n, val)
    # Minimality test on actual integer moments, independent of D and R.
    for offset in (0, 3):
        hankel = [c[i:i+d] for i in range(offset, d+offset)]
        assert abs(determinant(hankel)) == 1, (m, offset)
    return c


def profile(m, n, x, y):
    """Sweep vertices column by column. Keep best degree and its weight."""
    height, width = 2*m, 2*n
    table = {0: (0, 1)}
    for pos in range(height * width):
        col, row = divmod(pos, height)
        choices = []
        if row + 1 < height:
            choices.append((1, 0, y))
        if col + 1 < width:
            choices.append((height, 0, x))
            if row + 1 < height:
                choices.append((height+1, 1, 1))
        after = {}
        for mask, (degree, count) in table.items():
            moves = [(0, 0, 1)] if mask & 1 else choices
            for step, extra, weight in moves:
                if step and (mask >> step) & 1:
                    continue
                nxt = (mask | (1 << step)) >> 1
                best, total = after.get(nxt, (-1, 0))
                if degree+extra > best:
                    after[nxt] = (degree+extra, count*weight)
                elif degree+extra == best:
                    after[nxt] = (best, total + count*weight)
        table = after
    return table[0]


def divide_reduced(p, g):
    """Represent p(t)/(1-t) mod g by (p(t)-p(1)g(t))/(1-t), using g(1)=1."""
    a = sum(p)
    return list(accumulate(v - a * c for v, c in zip(p, g)))


def root_sum(m, count):
    """Evaluate the root sum by Lagrange interpolation, without root finding.

    For g=f/(t-1), the sum is the leading coefficient (degree 2m-1)
    of t^m/(1-t)^(N+2) reduced modulo g. See section 4 of the note.
    """
    g = [-1] * m + [1] * (m + 1)
    p = [0] * (2 * m)
    p[m] = 1
    p = divide_reduced(p, g)
    for _ in range(count):
        p = divide_reduced(p, g)
        yield p[-1]


def main():
    if not __debug__:
        raise RuntimeError("Run without -O so that every check is active.")
    boards = 0
    for m in range(1, 25):
        values = verify(m)
        if m in (1, 3, 5):
            for n in range(m, m+4):
                expected = factorial(m-1)**2 * values[n-m]
                assert profile(m, n, 1, 1) == (2*m*n-2*n, expected)
                boards += 1
        if m <= 7 and m % 2:
            print(f"m={m}, terms = {values[:6]}")
    terms = 0
    for m in range(1, 33):
        count = 4*m+10
        assert list(root_sum(m, count)) == sequence(m, count), m
        terms += count
    assert terms == 2432 and boards == 12
    print(f"PASS: {terms} closed-form checks for m=1..32.")
    assert sequence(3, 7) == [12, 150, 1888, 23769, 299236, 3767176, 47426157]
    assert coefficients(3) == [1, -15, 33, -35, 21, -7, 1]
    print("PASS: m=1..24, matrix identities, coefficients, recurrence, "
          "48 Hankel determinants, and", boards, "direct board checks.")


if __name__ == "__main__":
    main()
