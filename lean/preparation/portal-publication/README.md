# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beluhov’s Conjecture 1 on the diamond rank of primitive even-order Gale–Robinson sequences

## Original statement

    Let $n_1,n_2,n_3$ be positive integers with $\gcd(n_1,n_2,n_3)=1$, and suppose their sum $n=n_1+n_2+n_3$ is even, with $n=2m+2$ for a nonnegative integer $m$. Let $I$ be an integer interval containing $0,1,\ldots,n-1$. Let $s=(s_k)_{k\in I}$ be a sequence of nonzero complex numbers, with complex coefficients $a_1,a_2,a_3$ satisfying
    $$
    s_k s_{k+n}=\sum_{\ell=1}^{3} a_\ell s_{k+n_\ell}s_{k+n-n_\ell}
    \qquad(k,k+n\in I).
    $$
    
    The matrix $s\times s$ has entry $s_us_v$ at $(u,v)\in I\times I$. The diagonal of offset $d$ and the antidiagonal of offset $e$ meet at $\bigl((d+e)/2,(e-d)/2\bigr)$ when this is an integer point of $I\times I$.
    
    Prove that $s\times s$ has diamond rank at most $R=2^m$. Equivalently, choose distinct diagonal offsets $d_0,\ldots,d_R$ and distinct antidiagonal offsets $e_0,\ldots,e_R$ such that every pair meets in $I\times I$. Writing those intersections as
    $$
    u_{pq}=\frac{d_p+e_q}{2},\qquad v_{pq}=\frac{e_q-d_p}{2}\qquad(0\le p,q\le R),
    $$
    show that $\det\bigl[(s_{u_{pq}}s_{v_{pq}})_{0\le p,q\le R}\bigr]=0$ for every such choice.

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026), §1, Conjecture 1, p. 4.

## Definitions and assumptions

    The interval $I$ may be finite or infinite. The recurrence applies on each window contained in $I$. The coefficients $a_1,a_2,a_3\in\mathbb C$ are arbitrary and may vanish. The type is primitive when the greatest common divisor of all three offsets $n_1,n_2,n_3$ is $1$. Equal offsets are allowed.
