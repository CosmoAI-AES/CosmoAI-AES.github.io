---
title: Closed form for the roulette amplitudes
---

(roulette-closed-form)=
# Closed form for the roulette amplitudes

The original definition ([](#def-roulette-original)) gives each
roulette amplitude as a sum of derivatives of the lens potential,
weighted by the trigonometric integrals $\mathcal{C}_s^{m(k)}$ and
$\mathcal{S}_s^{m(k)}$.
Every one of these integrals has to be evaluated separately, which
is computationally complex.
@10.1007/s10714-020-02677-z, Eqs. (20)-(21), derived a closed form
treating $(\alpha_s^m,\beta_s^m)$ as the complex quantity
$\gamma_s^m=\alpha_s^m+\mathrm{i}\beta_s^m$.

As before, weuse angular co-ordinates $\theta_i$,
and write $\partial_i={\partial}/{\partial\theta_i}$.
We also need the following new shorthands for complex
differentiation:
$$
\Box = \partial_1^2+\partial_2^2, 
$$
and 
$$
\delta_c = \partial_1 + \mathrm{i}\partial_2 .
$$
As in [](#def-roulette-original), $\delta_{0s}$ denotes the
Kronecker delta.


(thm-roulette-closed)=
::: {prf:theorem} Closed form for the amplitudes
Let $m\ge 0$ and $0\le s\le m+1$ with $m+1-s$ even, and define
$a^-=(m+1-s)/2$.  Then
```{math}
:label: eq-closed-form
\begin{aligned}
\alpha_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a^-}
   \operatorname{Re}\!\left[\delta_c^s\,\Box^{a^-}
      \psi^{\mathrm{R}}\right],
\\
\beta_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a^-}
   \operatorname{Im}\!\left[\delta_c^s\,\Box^{a^-}
      \psi^{\mathrm{R}}\right].
\end{aligned}
```
If $m+1-s$ is odd, then $\alpha_s^m=\beta_s^m=0$.
:::


This is Eq. (20)-(21) of @10.1007/s10714-020-02677-z.
The factor $\chi=D_L/D_S$ in their work disappears in our normalisation
with angular co-ordinates.

(cor-closed-poly)=
::: {prf:corollary} Polynomial form
Expand the polynomial
$$
(x+\mathrm{i}y)^s(x^2+y^2)^{a^-}
   = \sum_{i+j=m+1} c_{ij}\,x^i y^j .
$$
Then
$$
\begin{aligned}
\alpha_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a^-}
   \sum_{i+j=m+1}\operatorname{Re}(c_{ij})\cdot\partial_1^i\partial_2^j\psi^{\mathrm{R}},
\\
\beta_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a^-}
   \sum_{i+j=m+1}\operatorname{Im}(c_{ij})\cdot\partial_1^i\partial_2^j\psi^{\mathrm{R}}.
\end{aligned}
$$
:::

The operators in [](#eq-closed-form) are polynomials in
$\partial_1$ and $\partial_2$ and commute;  expanding
$\delta_c^s\Box^{a^-}$ with the binomial theorem term by term gives
the coefficients $c_{ij}$ of [](#cor-closed-poly), which are
Gaussian integers.
