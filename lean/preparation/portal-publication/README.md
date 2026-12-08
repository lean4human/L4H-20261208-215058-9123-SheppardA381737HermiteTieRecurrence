# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sheppard’s recurrence conjecture for Hermite coefficient ties (OEIS A381737, Conjecture 2)

## Original statement

    List in increasing order all nonnegative orders $k$ of the physicists’ Hermite polynomials $H_k$ for which exactly two exponents attain the maximum of $|[x^j]H_k|$ over $0\le j\le k$. Let $a(n)$ denote the $n$th element of this list. Conjecture 2 asserts that the list has an element at every positive index and that for every integer $n\ge 6$,
    
    $$
    a(n)=a(n-1)+2a(n-2)-2a(n-3)-a(n-4)+a(n-5).
    $$

## Source or original work

    Mike Sheppard, OEIS A381737 (2025). Sheppard entered the recurrence on 5 March 2025 in revision 2. Revision 24 numbered it Conjecture 2 on 9 March 2025. The statement is taken from revision 28.

## Definitions and assumptions

    For $k\in\mathbb{N}$ use the physicists’ normalization
    
    $$
    H_k(x)=\sum_{r=0}^{\lfloor k/2\rfloor}
    (-1)^r\frac{k!}{r!\,(k-2r)!}(2x)^{k-2r}.
    $$
    
    Compare every coefficient from degree $0$ through $k$, including coefficients that vanish by parity. Each qualifying order occurs once. The offset $1,1$ gives the starting index $1$, so the five terms on the right are all indexed for $n\ge 6$. Arithmetic in the recurrence is over $\mathbb{Z}$.
