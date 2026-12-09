# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Signed Hermite mode: uniqueness, closed formula, and differences in {1,-3}

## Original statement

    Let $H_n(x)=n!\sum_{k=0}^{\lfloor n/2\rfloor}\frac{(-1)^k(2x)^{n-2k}}{k!(n-2k)!}$ be the physicists' Hermite polynomial. Let $a(n)$ be the least $j\in\{0,\dots,n\}$ at which the signed coefficient $[x^j]H_n$ is maximal among $[x^i]H_n$, $0\le i\le n$. For every $n\ge0$: (i) the maximum of the signed coefficients is attained at exactly one $j\le n$; (ii) $a(n)=n-4q(n)$ with $q(n)=\lfloor (2n+7-\sqrt{8n+21})/8\rfloor$; (iii) $a(n)$ is the least integer $j\ge0$ with $j\equiv n \pmod 4$ and $F(j):=j^2+7j+7\ge 2n$; (iv) $a(n+1)-a(n)\in\{1,-3\}$. For example $H_5=32x^5-160x^3+120x$ gives $a(5)=1$.

## Source or original work

    Mathesis: oeis-a381423-hermite-differences, version 3.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23957585-resolving-the-hermite-coefficient-conjectures-in-oeis-a381423-comments/blob/475c603013bf503d266816f9e37d632178fdb8a8/versions/v3/manuscript/hermite-coefficient-modes-v3/note.tex
    Statement location: quote_1: bytes 2903..3295 sha256 d7cd8967e18927abe1ebd4053d9f7791a9e6c577aaa663790727780330b40295; quote_2: bytes 2234..2347 sha256 c4a4c99c5d27e4e61a4ec3270c07f8dd6a865408bebcc6cd6606d75babc29258
    Mathesis target: mathesis-papers/10.5281-zenodo.23957585-resolving-the-hermite-coefficient-conjectures-in-oeis-a381423-comments/direct-fa20d78312326772ac0c14b7
    Source SHA-256: 7ff60aa2643e4bd3850346d63401de04c9055d8900ac65df141d47c66a1ed901
    Target SHA-256: 08421c529c311c3d3fa2b19d353bad9524b81c447de6dfaebba42a0d099b7bd5
    Public package SHA-256: e53e6ff905ba694ebac0ca4dd94e57bff12c710ed7ca844c97ae2a0bf4ad6d70

## Definitions and assumptions

    definitions: $H_n(x)=n!\sum_{k=0}^{\lfloor n/2\rfloor}\frac{(-1)^k(2x)^{n-2k}}{k!(n-2k)!}$ (physicists' Hermite polynomial, source eq. (hermite), DLMF 18.5.13). $a(n)$ is the least $j\in\{0,\dots,n\}$ at which the signed coefficient $[x^j]H_n$ is maximal among $[x^i]H_n$, $0\le i\le n$. $q(n)$ is defined by the floor formula and $F(j)=j^2+7j+7$.
    
    domains: $n,j\in\mathbb N$; coefficients are rationals (in fact integers); the floor formula is evaluated over $\mathbb R$; $a(n+1)-a(n)$ is computed in $\mathbb Z$.
    
    quantifiers: For every $n\ge0$: (i) there is exactly one $j\le n$ at which the signed coefficient is maximal; (ii) $a(n)=n-4\lfloor(2n+7-\sqrt{8n+21})/8\rfloor$; (iii) $a(n)$ is the least $j\ge0$ with $j\equiv n\pmod 4$ and $j^2+7j+7\ge2n$; (iv) $a(n+1)-a(n)\in\{1,-3\}$.
    
    assumptions: None beyond $n\in\mathbb N$.
    
    boundaries: $n=0,\dots,3$ are included: $q(n)=0$, $a(n)=n$. Example in source: $H_5=32x^5-160x^3+120x$ gives $a(5)=1$.
    
    nonvacuity: No hypotheses; the statement holds for every degree $n$, e.g. $n=5$ with $a(5)=1$, $q(5)=1$ (source example).
    
    prerequisites: Explicit Hermite expansion (DLMF 18.5.13); ratio $C_{n,r}/C_{n,r-1}=(j+1)(j+2)(j+3)(j+4)/(16(2r)(2r-1))$ and the identity numerator minus denominator $=X^2-Y^2+3$.
