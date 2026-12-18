---
title: Implementation of SIE (fast differentiation)
---

(tech-sie-new)=
# Implementation of SIE (fast differentiation)

::: {warning} AI caveat
This page was drafted by an AI agent as part of a code review.
It is based on reading the source code (`CosmoSim.Roulettes`,
files `sie2026.py` and `fastsie.py`) and the mathematical
documentation, and the description of the recursion has been
checked against the lemmata cited above.
It has *not* been proofread by a human, and should be reviewed
before it is relied upon.
:::

Theorem [](#theorem-sie-higher) states that every derivative of the
SIE potential, of total order $d>1$, can be written as
```{math}
\frac{\partial^{i+j}}{\partial \theta_1^i\partial \theta_2^j}\psi^{\mathrm{R}}
= \theta_E\sqrt{f}\cdot\frac{g(\theta_1,\theta_2)}{(R^2R')^{2d-3}},
\qquad d = i+j,
```
where $g$ is a polynomial on the form [](#SIE_form).
This page documents the algorithm which exploits this to
differentiate the SIE lens potential to arbitrarily high order,
without computer algebra on the full expressions.

The implementation is in the `CosmoSim.Roulettes` module,
in the files `sie2026.py` and `fastsie.py`, and was introduced in v3.4.
It replaces the brute-force `sympy` differentiation documented under
[](#sie-roulette-old), which is intractable beyond low orders.
The overall two-step structure is as described under [](#sie-roulette);
only the differentiation step is new.

## Monomial representation

Each derivative is stored as a list of terms,
where each term is a coefficient and an exponent vector over the
eight symbols $(\theta_1,\theta_2,x,y,f,f',R,R')$.
This is the `dd` dictionary returned by `find_exp_cof()` in `sie2026.py`.

The base cases are the second-order derivatives from
[](#lemma-sie-second),
```{math}
(2,0):\ g=\theta_2^2,
\qquad
(1,1):\ g=-\theta_1\theta_2,
\qquad
(0,2):\ g=\theta_1^2 .
```

## The recursion (`der_1` and `der_2`)

`der_1()` and `der_2()` implement the induction step of the proof of
[](#theorem-sie-higher).
Differentiating $g/(R^2R')^t$ (with $t=2d-3$) with respect to
$\theta_1$ gives a new quotient with denominator exponent $t+2$ and
numerator
```{math}
g' = R^2R'^2\cdot\big(R^2\,\partial_1 g\big)
  - t\big(3\theta_1R^2R'^2 + \theta_2xyf'^2R^2\big)g ,
```
using [](#lemma-R2Rp).
The factor $R^2\partial_1 g$ is computed term by term using the
rotation identities of [](#lem-rotation), written as
```{math}
\frac{\partial x}{\partial\theta_1} = \frac{x\theta_1+y\theta_2}{R^2},
\qquad
\frac{\partial y}{\partial\theta_1} = \frac{y\theta_1-x\theta_2}{R^2},
```
and similarly for $\partial/\partial\theta_2$.
Note that neither $\lambda_L$ nor any trigonometric function appears:
the orientation is carried entirely by the rotated co-ordinates
$(x,y)$.
The derivative with respect to $\theta_2$ is analogous, with
```{math}
g' = R^2R'^2\cdot\big(R^2\,\partial_2 g\big)
  - t\big(3\theta_2R^2R'^2 - \theta_1xyf'^2R^2\big)g .
```

## Simplification

Each recursion step expands the number of terms.
The `optimize_function()` routine therefore simplifies the result
after every step, by

+ dropping zero terms and merging terms with identical exponent
  vectors, and
+ applying the identities
  $f^2+f'^2=1$, $\theta_1^2+\theta_2^2=R^2$, $x^2+y^2=R^2$ and
  $x^2+f^2y^2=R'^2$ to combine matching pairs of terms.

The simplification is repeated until the number of terms no longer
decreases.

## Assembly and amplitudes

`fastsie.symdiff()` converts the monomial representation into
`sympy` expressions,
```{math}
\partial^{i+j}\psi^{\mathrm{R}}
= g\sqrt{f}\cdot\frac{\sum_k c_k\prod_m s_m^{e_{km}}}{(R^2R')^{2d-3}},
```
and adds the first-order derivatives from
[](#theorem-sie-deflection) as special cases.
Given this dictionary of derivatives, the amplitudes
$\alpha_s^m$ and $\beta^m_s$ are calculated by `thirdworker()`
using the closed form of [](#roulette-closed-form) ([](#cor-closed-poly)):
the coefficient table of $(x+\mathrm{i}y)^s(x^2+y^2)^{a_0}$ is
expanded by polynomial arithmetic once per $(m,s)$, and the
amplitude is the corresponding weighted sum of the derivatives
$\psi^{(i,j)}$.
The coefficients $c_{ij}$ are Gaussian integers, and no
trigonometric integration is needed.
Jobs with $m+1-s$ odd are skipped altogether, since the amplitudes
vanish by [](#thm-roulette-closed).
This replaces the trigonometric integrals of the older
implementation (see [](#sie-roulette-old)), and reduces the
amplitude stage from hours to seconds.

The resulting formulae are written to text files with one line per
amplitude, on the format `m:s:alpha:beta` in SymEngine syntax,
using the symbols $x$, $y$, $g$ (Einstein radius), $f$ (axis ratio),
and $p$ (orientation $\lambda_L$ in radians).
These files are loaded at run time by the `Amplitudes` class in the
C++ backend, and evaluated by substitution of the current parameters.

## Verification and performance

+ The new differentiation has been cross-validated against the older
  brute-force `sympy` differentiation (`CosmoSim.Roulettes.sie`):
  the two give identical amplitude formulae, verified numerically
  through order 4.
+ The closed form itself has been verified against the original
  definition ([](#def-roulette-original)) term by term,
  symbolically for $m\le 5$ and numerically (by quadrature of the
  trigonometric integrals $\mathcal{C}_s^{m(k)}$ and
  $\mathcal{S}_s^{m(k)}$) for $m\le 12$.
+ The `fastsie` output is regression-tested against the published
  amplitude tables, using the algebraic equivalence test
  `CosmoSim.Roulettes.ampcompare`.
+ The older implementation needs hours to reach order $m=5$,
  whereas the new one makes orders 10--15 practical;
  see the regression tests under `RegressionTest/amplitudes`.

::: {note} Reference
The mathematical background is given under [](#math-sie) and
[](#proof-sie-higher).
:::
