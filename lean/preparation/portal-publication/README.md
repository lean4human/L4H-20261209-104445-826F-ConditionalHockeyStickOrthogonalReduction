# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Orthogonal-state reduction for the conditional hockey-stick contraction coefficient

## Original statement

    Let $N:A\to B$ be a finite-dimensional quantum channel and $\gamma\ge 1$. For density operators define $E_\gamma(\rho\Vert\sigma)=\operatorname{Tr}\bigl[(\rho-\gamma\sigma)_+\bigr]$, where $(H)_+$ is the positive part of the Hermitian operator $H$. For a finite-dimensional reference system $R$ and states $\rho_{RA},\sigma_{RA}$, let $\rho_{RB}'=(\mathrm{id}_R\otimes N)(\rho_{RA})$ and $\sigma_{RB}'=(\mathrm{id}_R\otimes N)(\sigma_{RA})$. Let $\rho_R$ and $\sigma_R$ be their input reference marginals. The conditional hockey-stick contraction coefficient is the supremum, over all such $R$ and admissible pairs, of
    $$
    \frac{E_\gamma(\rho_{RB}'\Vert\sigma_{RB}')-E_\gamma(\rho_R\Vert\sigma_R)}
         {E_\gamma(\rho_{RA}\Vert\sigma_{RA})-E_\gamma(\rho_R\Vert\sigma_R)}.
    $$
    Does this coefficient have the same value if the supremum is restricted to pairs with orthogonal supports, equivalently $\rho_{RA}\sigma_{RA}=0$?

## Source or original work

    Christoph Hirche, Ian George, Theshani Nuradha, and Mark M. Wilde, Conditional contraction coefficients and their applications to quantum networks, arXiv:2608.27171v1 (27 August 2026). §9, first bullet (conditional coefficient), p. 72. See §2.2, Eq. (2.14) and Remark 2, pp. 8–9, and §5, Eq. (5.1), p. 37, and Proposition 8 and Remark 6, p. 40.

## Definitions and assumptions

    The channel is completely positive and trace preserving, so the reference marginals are preserved at the output. The reference dimension ranges over all finite dimensions in both optimizations. Density operators are positive semidefinite with trace one and may be mixed or singular. Admissibility requires a strictly positive finite denominator. The hockey-stick divergence is finite in finite dimension. An empty optimization has value zero.
