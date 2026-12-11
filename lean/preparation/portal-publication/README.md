# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classical optimizers in the dual spin alignment conjecture

## Original statement

    For every choice of spaces, probability vector and function family satisfying the assumptions, does there exist a classical state $\tau^\star\in D(H_{[n]})$ with $\lambda(\tau^\star)\preceq p$ such that the following holds for every $\tau\in D(H_{[n]})$ with $\lambda(\tau)\preceq p$?
    
    $$\sum_{I\subseteq [n]} f_I(\tau_I)\le \sum_{I\subseteq [n]} f_I(\tau_I^\star).$$
    
    A state is classical if it is diagonal in the product of the chosen orthonormal bases of the local spaces.

## Source or original work

    Mohammad A. Alhejji and Emanuel Knill, Towards a resolution of the spin alignment problem, Communications in Mathematical Physics 405, article 119 (2024). The conjecture is stated on page 28 of the third arXiv version, in Section Five, immediately after equations three and four of that section.

## Definitions and assumptions

    Let $H_1,\ldots,H_n$ be arbitrary finite-dimensional complex inner product spaces with positive dimensions. Choose an orthonormal basis of each local space. For each $I\subseteq [n]$, put $H_I=\bigotimes_{i\in I}H_i$, with $H_\varnothing=\mathbb C$. Write $D(H_I)$ for the positive semidefinite operators of trace one on $H_I$ and $\tau_I=\operatorname{Tr}_{I^c}(\tau)$ for the marginal of a global state $\tau\in D(H_{[n]})$. For each subset $I$, let $f_I$ be a real-valued continuous, convex function on a domain containing $D(H_I)$, invariant under unitary conjugation on $H_I$.
    
    Let $D=\prod_{i=1}^n \dim H_i$ and let $p\in\mathbb R^D$ be any probability vector. Write $\lambda(\tau)$ for the eigenvalues of $\tau$ in non-increasing order, counted with multiplicity, and $p^\downarrow$ for the entries of $p$ in non-increasing order. The relation $\lambda(\tau)\preceq p$ means $\sum_{j=1}^k\lambda_j(\tau)\le \sum_{j=1}^k p_j^\downarrow$ for every $1\le k < D$, with equality of the full sums.
