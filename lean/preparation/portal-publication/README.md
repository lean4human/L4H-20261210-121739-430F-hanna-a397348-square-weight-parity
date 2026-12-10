# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A397348

## Original statement

    Let $a(n)$ be the integer sequence OEIS A397348, defined by the ordinary formal generating equation
    
    $$
    A(x)=\sum_{m\ge 0}a(m)x^m=\exp\!\left(x+\sum_{m\ge 2}\frac{3m^2-1}{3m^2}\,a(m)x^m\right).
    $$
    
    Paul D. Hanna conjectured that for every nonnegative integer $n$, the coefficient $a(n)$ is odd if and only if
    
    $$
    \exists\,k\in\mathbb Z_{\ge 0},\quad n+1=2^k.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A397348 (2026). The generating equation is the entry name, and the conjecture is the first comment. [OEIS A397348](https://oeis.org/A397348#:~:text=Conjecture%3A%20a%28n%29%20is%20odd%20iff%20n%2B1%20is%20a%20power%20of%202.)

## Definitions and assumptions

    The equation is in $\mathbb Q[[x]]$, with the integer coefficients viewed as rationals. The exponential is formal, and its input has zero constant term. The equation forces $a(0)=a(1)=1$. Both the index $n$ and the exponent $k$ can be zero.
