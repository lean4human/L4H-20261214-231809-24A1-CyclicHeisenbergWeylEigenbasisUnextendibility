# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unextendibility of the cyclic Heisenberg–Weyl eigenbases

## Original statement

    For every integer $d\ge 2$ that is not a prime power, let $p$ be its least prime divisor and put $\mu=p+1$. The conjecture asserts that the orthonormal eigenbases of
    \[
    Z,\qquad XZ^a\quad (a=0,1,\ldots,\mu-2)
    \]
    form an unextendible family of $\mu$ pairwise mutually unbiased bases of $\mathbb{C}^d$. That is, there is no further orthonormal basis of $\mathbb{C}^d$ mutually unbiased to every one of these eigenbases.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, page forty-eight, Conjecture Six dot Two.

## Definitions and assumptions

    Use the standard Hermitian inner product on $\mathbb{C}^d$ and write $e_0,\ldots,e_{d-1}$ for its coordinate basis. Define the global cyclic shift and phase by
    \[
    \omega=\exp(2\pi i/d),\qquad Xe_j=e_{(j+1)\bmod d},\qquad Ze_j=\omega^j e_j.
    \]
    Two orthonormal bases $B$ and $C$ are mutually unbiased when $|\langle u,v\rangle|^2=1/d$ for all $u\in B$ and $v\in C$. The proposed extra basis ranges over all orthonormal bases in the same complex space.
