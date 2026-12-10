# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s bilateral reversion parity conjecture (OEIS A379202)

## Original statement

    Write $A(x)=\sum_{m\ge 1}a(m)x^m\in\mathbb Q[[x]]$ with $a(1)=1$. Call $A$ a solution if it satisfies the following equation in the field of formal Laurent series $\mathbb Q((x))$.
    $$
    \frac1x=\sum_{k\in\mathbb Z} A(x)^k\bigl(A(x)^k+2\bigr)^{k+1}.
    $$
    
    Interpret the bilateral sum coefficientwise. For each $j\ge 0$, compute the coefficient of $x^{j-1}$ by summing the corresponding coefficients of the terms with $-j-2\le k\le j+2$. Terms with $k\ge 0$ have lowest exponent $k$, and the term with $k=-r<0$ has lowest exponent $r^2-2r$. Thus the omitted terms have zero coefficient in that degree, and the sum has no terms of degree less than $-1$.
    
    Show that a solution exists and that, for every solution $A$ and every natural number $m>1$, the coefficient $a(m)$ is an even integer viewed in $\mathbb Q$.

## Source or original work

    Paul D. Hanna’s OEIS entry A379202 is dated December 20, 2024. Its Name and Formula (1) give the defining equation, and its Comments pose the parity conjecture. The entry’s offset and example give the normalization. The cited TrureTuring declaration proves existence and the parity assertion for every normalized solution.

## Definitions and assumptions

    The series is normalized by $[x^0]A=0$ and $[x^1]A=1$. Integer powers and inversion are taken in $\mathbb Q((x))$. The parity assertion is for natural indices strictly greater than $1$.
