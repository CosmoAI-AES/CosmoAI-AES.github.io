---
title: Closed form for the roulette amplitudes
---

(roulette-closed-form)=
# Closed form for the roulette amplitudes

The original definition ([](#def-roulette-original)) gives each
roulette amplitude as a sum of derivatives of the lens potential,
weighted by the trigonometric integrals $\mathcal{C}_s^{m(k)}$ and
$\mathcal{S}_s^{m(k)}$.
Every one of these integrals has to be evaluated separately, and
this is the dominant cost of the original symbolic computation
([](#tech-sie-new)).

This page states the closed form for the complete amplitude:  the
whole sum collapses to the real and the imaginary part of a single
complex differential operator applied to the potential.
The formula is *not* specific to the SIE lens;  it follows from
[](#def-roulette-original) alone and is valid for any lens
potential $\psi^{\mathrm{R}}$.
It was first published by @10.1007/s10714-020-02677-z, Eqs. (20)-(21),
in physical lens-plane co-ordinates.
It is implemented in the amplitude generator
`CosmoSim.Roulettes.fastsie`;  see [](#tech-sie-new) for the
implementation notes.

Throughout we use angular co-ordinates $\theta_i$ in the lens plane
and write
$$
\partial_i=\frac{\partial}{\partial\theta_i}, \qquad
\psi^{(i,j)} = \partial_1^i\partial_2^j\psi^{\mathrm{R}},
$$
for the derivatives of the potential rotated to the reference point
([](#roulette-reference-point)), as well as the complex
differential operators
$$
\Delta = \partial_1^2+\partial_2^2, \qquad
D_\pm = \partial_1 \pm \mathrm{i}\,\partial_2 .
$$
As in [](#def-roulette-original), $\delta_{0s}$ denotes the
Kronecker delta.

(thm-roulette-closed)=
::: {prf:theorem} Closed form for the amplitudes
Let $m\ge 0$ and $0\le s\le m+1$ with $m+1-s$ even, and define
$a_0=(m+1-s)/2$.  Then
```{math}
:label: eq-closed-form
\begin{aligned}
\alpha_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \operatorname{Re}\!\left[D_+^s\,\Delta^{a_0}
      \psi^{\mathrm{R}}\right],
\\
\beta_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \operatorname{Im}\!\left[D_+^s\,\Delta^{a_0}
      \psi^{\mathrm{R}}\right].
\end{aligned}
```
If $m+1-s$ is odd, then $\alpha_s^m=\beta_s^m=0$.

This is Eq. (20)-(21) of @10.1007/s10714-020-02677-z:  their
$\partial_c=\partial_X+\mathrm{i}\partial_Y$ is our $D_+$, their
$\Box=\partial_c\partial_c^{*}=\partial_X^2+\partial_Y^2$ is our
$\Delta$, and their coefficient $\Gamma_s^m$ (Eq. (21) therein)
vanishes unless $m+s$ is odd, in accordance with the vanishing
statement.
They keep a factor $\chi^{m+1}$ from the physical lens-plane
co-ordinates, which is absorbed in our angular co-ordinates, and
they derive the formula from the recursion relations
([](#roulette-recursive)).
:::

(cor-closed-poly)=
::: {prf:corollary} Polynomial form
Expand the polynomial
$$
(x+\mathrm{i}y)^s(x^2+y^2)^{a_0}
   = \sum_{i+j=m+1} c_{ij}\,x^i y^j .
$$
Then
$$
\begin{aligned}
\alpha_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \sum_{i+j=m+1}\operatorname{Re}(c_{ij})\,\psi^{(i,j)},
\\
\beta_s^m &= -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \sum_{i+j=m+1}\operatorname{Im}(c_{ij})\,\psi^{(i,j)} .
\end{aligned}
$$
:::

The operators in [](#eq-closed-form) are polynomials in
$\partial_1$ and $\partial_2$ and commute;  expanding
$D_+^s\Delta^{a_0}$ with the binomial theorem term by term gives
the coefficients $c_{ij}$ of [](#cor-closed-poly), which are
Gaussian integers.
