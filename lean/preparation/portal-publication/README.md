# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun’s extended hypothesis on eventual positivity of signed ideal sums

## Original statement

    Is it true that for every algebraic number field $K$ there is a real threshold $X_K$ such that the following inequality holds for every real $x\ge X_K$?
    
    $$
    S_K(x)=\sum_{\substack{A\ne (0)\\N(A)\le x}}(-1)^{N(A)-\Omega(A)}>0.
    $$

## Source or original work

    Zhi-Wei Sun, On a Pair of Zeta Functions, author’s thirteenth arXiv version, October 2016, page eight, Hypothesis One dot Two.

## Definitions and assumptions

    Write $\mathcal O_K$ for the ring of integers of $K$. The sum ranges over all nonzero integral ideals $A$ of $\mathcal O_K$ with absolute ideal norm $N(A)=|\mathcal O_K/A|\le x$. If $A=\prod_{\mathfrak p}\mathfrak p^{e_{\mathfrak p}}$, then $\Omega(A)=\sum_{\mathfrak p}e_{\mathfrak p}$, with the sum over nonzero prime ideals. In particular, $\Omega(\mathcal O_K)=0$.
