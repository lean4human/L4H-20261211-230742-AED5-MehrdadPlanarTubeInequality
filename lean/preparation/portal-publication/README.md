# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mehrdad’s planar tube inequality

## Original statement

    Let $n\ge 1$ be an integer. Write $B_n(z)=z+[-n,n]^2$ for the closed square in the real plane and $q_n=2n^2+2n+1$ for the planar closed-neighborhood majority threshold, including the center.
    
    Choose one vector $d=(a,b)$ from each opposite pair of nonzero primitive integer vectors with $\lVert d\rVert_\infty=\max(|a|,|b|)\le n$. Primitive means $\gcd(|a|,|b|)=1$. Put $k_d=\lfloor n/\lVert d\rVert_\infty\rfloor$ and let $H_n=\sum_d[0,k_d d]$ be the Minkowski sum of these real segments.
    
    For a planar lattice polytope $P$, write $\operatorname{vert}(P)$ for its vertices and $\partial P$ for its boundary. Define the vertex-forced lattice set and its boundary centers by
    $$
    F_n(P)=P\cap\mathbb Z^2\cap\bigcup_{v\in\operatorname{vert}(P)} B_n(v),
    \qquad Z_n(P)=\partial P\cap F_n(P).
    $$
    For $z\in Z_n(P)$ set $s_z=|B_n(z)\cap P\cap\mathbb Z^2|-q_n$ and define
    $$
    LB_n(P)=\left|\bigcup_{z\in Z_n(P)}\bigl(B_n(z)\cap P\cap\mathbb Z^2\bigr)\right|-\sum_{z\in Z_n(P)}s_z.
    $$
    The baseline count is
    $$
    A_n=\left|\bigcup_{z\in\partial H_n\cap\mathbb Z^2}\bigl(B_n(z)\cap H_n\cap\mathbb Z^2\bigr)\right|.
    $$
    
    Prove that every positive integer $n$ and every nonpoint lattice polytope $Q\subset\mathbb R^2$ satisfy
    $$
    LB_n(H_n+Q)\ge A_n+2,
    $$
    where $H_n+Q$ denotes Minkowski addition.

## Source or original work

    Navid Mehrdad, Minimum cores in lattice graphs: zonotope structure and quartic growth, arXiv preprint 2611.18633, version one, dated 6 October 2026. Conjecture Seven dot Three, on page sixteen of Section Seven, subsection One. The discussion continues on page seventeen.

## Definitions and assumptions

    A nonpoint lattice polytope is the real convex hull of a finite subset of $\mathbb Z^2$ containing at least two distinct points. The summand $Q$ may be a segment or a full-dimensional polygon. Changing the representative of an opposite pair translates $H_n$ by a lattice vector and preserves all the counts in the inequality.
