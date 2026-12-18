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

This page gives a closed form for the complete amplitude:  the
whole sum collapses to the real and the imaginary part of a single
complex differential operator applied to the potential.
The formula is *not* specific to the SIE lens;  it is derived from
[](#def-roulette-original) alone and is valid for any lens
potential $\psi^{\mathrm{R}}$.
Both the complexified amplitude ([](#lemma-complex-amp)) and the
closed formula ([](#thm-roulette-closed)) were first published by
@10.1007/s10714-020-02677-z, Eqs. (15)-(17) and (20)-(21), in
physical lens-plane co-ordinates;  the proofs below rederive them
directly from [](#def-roulette-original) in angular co-ordinates.
The 2026 `sie-calculations` draft explored the same formulæ
independently and assembles the required coefficient tables
combinatorially, and this is the form implemented in the amplitude
generator `CosmoSim.Roulettes.fastsie` ([](#tech-sie-new)).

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
Kronecker delta, and $\binom{m}{k}=0$ when $k$ is out of range.

(lemma-complex-amp)=
::: {prf:lemma} Complexified amplitude
Let $m\ge 0$ and $s\ge 0$.  Define
```{math}
:label: eq-complex-amp
A_s^m = \sum_{k=0}^{m+1}\binom{m+1}{k}\,
   \mathcal{T}_s^{m(k)}\,\psi^{(m+1-k,k)},
\qquad
\mathcal{T}_s^{m(k)} = \frac{1}{\pi}\int_{-\pi}^{\pi}
   \sin^k\phi\,\cos^{m+1-k}\phi\, e^{\mathrm{i}s\phi}\,\mathrm{d}\phi .
```
For $s>0$,
$$
\alpha_s^m + \mathrm{i}\,\beta_s^m = -A_s^m .
$$
For $s=0$, $A_0^m$ is real, and
$$
\alpha_0^m = -\tfrac12 A_0^m, \qquad \beta_0^m = 0 .
$$

This is Eq. (15)-(17) of @10.1007/s10714-020-02677-z in our
notation;  they combine both cases into the single expression
$\alpha_s^m+\mathrm{i}\beta_s^m = -2^{-\delta_{0s}}A_s^m$ and keep
a factor $\chi^{m+1}$ from the physical lens-plane co-ordinates.
:::

::: {prf:proof}
In [](#def-roulette-original), the two terms of the sum apply
$\partial_1$ and $\partial_2$ respectively to
$\partial_1^{m-k}\partial_2^k\psi^{\mathrm{R}}$, giving the
derivatives $\psi^{(m+1-k,k)}$ and $\psi^{(m-k,k+1)}$.
Re-indexing the second sum with $k' = k+1$, the coefficient of
$\psi^{(m+1-k,k)}$ becomes
$\binom{m}{k}+\binom{m}{k-1} = \binom{m+1}{k}$ by Pascal's rule,
so that both amplitudes are sums over $k=0,\dots,m+1$:
$$
\alpha_s^m = -2^{-\delta_{0s}}
   \sum_{k=0}^{m+1}\binom{m+1}{k}\mathcal{C}_s^{m(k)}
   \psi^{(m+1-k,k)},
\qquad
\beta_s^m = -
   \sum_{k=0}^{m+1}\binom{m+1}{k}\mathcal{S}_s^{m(k)}
   \psi^{(m+1-k,k)} .
$$
Since $\mathcal{C}_s^{m(k)}+\mathrm{i}\,\mathcal{S}_s^{m(k)}
= \mathcal{T}_s^{m(k)}$, the claim follows for $s>0$.
For $s=0$, $\mathcal{S}_0^{m(k)}\equiv 0$, hence $\beta_0^m=0$ and
$A_0^m$ is real, and the factor $2^{-\delta_{0s}}$ halves
$\alpha_0^m$ only.
:::

(thm-roulette-closed)=
::: {prf:theorem} Closed form for the amplitudes
Let $m\ge 0$ and $0\le s\le m+1$ with $m+1-s$ even, and define
$a_0=(m+1-s)/2$.  Then
```{math}
:label: eq-closed-form
\alpha_s^m = -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \operatorname{Re}\!\left[D_+^s\,\Delta^{a_0}
      \psi^{\mathrm{R}}\right],
\qquad
\beta_s^m = -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \operatorname{Im}\!\left[D_+^s\,\Delta^{a_0}
      \psi^{\mathrm{R}}\right].
```
If $m+1-s$ is odd, then $\alpha_s^m=\beta_s^m=0$.
:::

Taking real and imaginary parts of Eq. (20)-(21) of
@10.1007/s10714-020-02677-z, with their
$\partial_c=\partial_X+\mathrm{i}\partial_Y=D_+$, their
$\Box=\partial_c\partial_c^{*}=\Delta$, and their coefficient
$\Gamma_s^m$ vanishing unless $m+s$ is odd, gives
[](#eq-closed-form).
The proof below derives it directly from [](#def-roulette-original),
whereas @10.1007/s10714-020-02677-z obtain it from the recursion
relations ([](#roulette-recursive)).

::: {prf:proof}
Substituting $\sin\phi=(u-u^{-1})/(2\mathrm{i})$,
$\cos\phi=(u+u^{-1})/2$, and $e^{\mathrm{i}s\phi}=u^s$, where
$u=e^{\mathrm{i}\phi}$, in [](#eq-complex-amp) (sum and integral
are exchanged, which is legitimate for a finite sum), we get
$$
A_s^m = \frac{1}{2^{m+1}\pi}\int_{-\pi}^{\pi}
   \left[\sum_{k=0}^{m+1}\binom{m+1}{k}
      \psi^{(m+1-k,k)}
      \left(\frac{u-u^{-1}}{\mathrm{i}}\right)^{k}
      \left(u+u^{-1}\right)^{m+1-k}\right]
   u^s\,\mathrm{d}\phi .
$$
The sum over $k$ is the binomial expansion of a differential
operator:
$$
\sum_{k=0}^{m+1}\binom{m+1}{k}\psi^{(m+1-k,k)}X^kY^{m+1-k}
   = \left(Y\partial_1+X\partial_2\right)^{m+1}\psi^{\mathrm{R}},
$$
with $X=(u-u^{-1})/\mathrm{i}$ and $Y=u+u^{-1}$.
Since $\mathrm{i}^{-1}=-\mathrm{i}$, the operator is
$$
Y\partial_1+X\partial_2
   = (u+u^{-1})\partial_1-\mathrm{i}(u-u^{-1})\partial_2
   = u\,D_-+u^{-1}D_+ .
$$
Expanding $(uD_-+u^{-1}D_+)^{m+1}$ with the binomial theorem (the
operators commute, as they are polynomials in $\partial_1$ and
$\partial_2$), each term carries the phase factor
$$
u^j\,u^{-(m+1-j)}\,u^s = u^{2j-(m+1)+s},
\qquad j=0,\dots,m+1 .
$$
Because
$$
\frac{1}{\pi}\int_{-\pi}^{\pi} e^{\mathrm{i}n\phi}
   \,\mathrm{d}\phi = 2\delta_{n0}
$$
for integer $n$, only the term with $2j=m+1-s$ survives, that is
$j=a_0$, which exists precisely when $m+1-s$ is even and
non-negative;  otherwise every term integrates to zero and
$A_s^m=0$.
Thus
$$
A_s^m = 2^{-m}\binom{m+1}{a_0}\,
   D_-^{a_0}D_+^{m+1-a_0}\,\psi^{\mathrm{R}} .
$$
A direct computation gives $D_-D_+=\Delta$, and since the operators
commute and $m+1-a_0=a_0+s$,
$$
D_-^{a_0}D_+^{m+1-a_0}
   = D_+^s\left(D_-D_+\right)^{a_0}
   = D_+^s\Delta^{a_0} .
$$
For $s>0$, the lemma gives
$\alpha_s^m+\mathrm{i}\beta_s^m=-A_s^m$ with
$\delta_{0s}=0$, and taking real and imaginary parts yields
[](#eq-closed-form).
For $s=0$, the operator $D_+^0\Delta^{a_0}=\Delta^{a_0}$ is real,
so $A_0^m$ is real and the lemma gives
$\alpha_0^m=-\tfrac12 A_0^m$ and $\beta_0^m=0$, again in
accordance with [](#eq-closed-form).
:::

(cor-closed-vanish)=
::: {prf:corollary} Vanishing amplitudes
For $0\le s\le m+1$ with $m+s$ even, the amplitudes vanish,
$\alpha_s^m=\beta_s^m=0$.
:::

::: {prf:proof}
$m+s$ even is equivalent to $m+1-s$ odd, so the theorem applies.
This is the observation made at the end of [](#roulette-recursive):
the amplitudes of even sum $s+m$ cannot be found by the recursions
because their contribution is zero, in accordance with
@10.1007/s10714-020-02677-z, whose coefficient $\Gamma_s^m$
(Eq. (21)) vanishes unless $m+s$ is odd.
:::

(cor-closed-zero)=
::: {prf:corollary} Zero-order amplitudes
$$
\alpha_1^0 = -\partial_1\psi^{\mathrm{R}},
\qquad
\beta_1^0 = -\partial_2\psi^{\mathrm{R}} .
$$
:::

::: {prf:proof}
Taking $m=0$, $s=1$, we have $a_0=0$ and $\delta_{0s}=0$ in
[](#eq-closed-form), so
$\alpha_1^0=-\operatorname{Re}[D_+\psi^{\mathrm{R}}]
=-\partial_1\psi^{\mathrm{R}}$ and
$\beta_1^0=-\operatorname{Im}[D_+\psi^{\mathrm{R}}]
=-\partial_2\psi^{\mathrm{R}}$.
This recovers the base case of the recursions in
[](#roulette-recursive).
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
\alpha_s^m = -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \sum_{i+j=m+1}\operatorname{Re}(c_{ij})\,\psi^{(i,j)},
$$
and
$$
\beta_s^m = -2^{-m-\delta_{0s}}\binom{m+1}{a_0}
   \sum_{i+j=m+1}\operatorname{Im}(c_{ij})\,\psi^{(i,j)} .
$$
:::

::: {prf:proof}
Expanding $D_+^s$ and $\Delta^{a_0}$ with the binomial theorem,
$$
D_+^s\Delta^{a_0}
   = \left(\sum_t\binom{s}{t}\mathrm{i}^t
      \partial_1^{s-t}\partial_2^t\right)
     \left(\sum_u\binom{a_0}{u}
      \partial_1^{2(a_0-u)}\partial_2^{2u}\right),
$$
the coefficient of $\partial_1^i\partial_2^j$ is precisely the
coefficient $c_{ij}$ of $x^iy^j$ in $(x+\mathrm{i}y)^s(x^2+y^2)^{a_0}$,
as the two expansions are identical term by term.
Applying the product to $\psi^{\mathrm{R}}$ and inserting the
result in [](#eq-closed-form) gives the claim.
:::

## Computational remarks

The coefficients $c_{ij}$ in [](#cor-closed-poly) are Gaussian
integers, and the coefficient table is built once per $(m,s)$ by
polynomial arithmetic;  no trigonometric integration is needed.
This is the form used by the amplitude worker in
`CosmoSim.Roulettes.fastsie`, which evaluates the sums over the
pre-computed rotated derivatives $\psi^{(i,j)}$.
In the `sie-calculations` draft, the same table is assembled from
the real and imaginary parts of $(x+\mathrm{i}y)^s$ (the `delta_c`
table) combined with $(x^2+y^2)^{a_0}$ (the `square` table).

The identity [](#eq-closed-form) has been verified against
[](#def-roulette-original) term by term, symbolically for $m\le 5$
and numerically (by quadrature of the integrals
$\mathcal{T}_s^{m(k)}$) for $m\le 12$.
The `fastsie` implementation is regression-tested against the
published amplitude tables, using the algebraic equivalence test
`CosmoSim.Roulettes.ampcompare`.
