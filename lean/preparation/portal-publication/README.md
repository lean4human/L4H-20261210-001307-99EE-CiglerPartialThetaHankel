# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s conjecture on Hankel determinants of backward shifts of partial theta coefficients

## Original statement

    For every pair of nonnegative integers $m,n$, the normalized function $r_{m,n}(q)$ belongs to $\mathbb{Z}[q]$, is monic, and satisfies
    $$
    \deg r_{m,n}(q)=\frac{mn(n+m+2)}{2},\qquad
    r_{m,n}(1)=1,\qquad r_{m,n}(0)=(-1)^{mn}.
    $$

## Source or original work

    Johann Cigler, “Hankel determinants of backward shifts of the coefficients of a partial theta function,” arXiv:2407.05768v2 (2024), DOI 10.48550/arXiv.2407.05768. §1, p. 1, the Conjecture immediately after Eq. (2). Eqs. (1)–(2) define the determinant and its normalization.

## Definitions and assumptions

    Take $q$ to be an indeterminate. For $s\in\mathbb{Z}$ and $m,N\in\mathbb{Z}_{\ge 0}$, put
    
    $$
    a(s,q)=
    \begin{cases}
    q^{\binom{s}{2}},&s\ge 0,\\
    0,&s<0,
    \end{cases}
    \qquad
    D_{-m,N}(q)=\det\bigl(a(-m+i+j,q)\bigr)_{0\le i,j<N}.
    $$
    
    The determinant of size zero is $1$. For all $n\ge 0$, $D_{0,n+1}(q)$ is a nonzero polynomial by the Vandermonde evaluation in Eq. (4). Define $r_{m,n}(q)$ in $\mathbb{Q}(q)$ by the identity in Eq. (2).
    
    $$
    D_{-m,n+m+1}(q)
    =(-1)^{\binom{m+1}{2}}\,r_{m,n}(q)\,q^{m\binom{n}{2}}\,D_{0,n+1}(q).
    $$
