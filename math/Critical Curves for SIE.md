---
title: Critical Curves for The SIE Lens
---

(critical-sie)=
# Critical Curves for The SIE Lens

The [SIE](./SIE) lens is defined by the convergence
\begin{equation}
  \kappa(\xi_1,\xi_2)=\frac{\sqrt{f}\xi_0}{2\sqrt{\xi_1^2+f^2\xi_2^2}},
\end{equation}
where $f$ is the ratio between the minor and major axes.

The magnification matrix for SIE may now be calculated 
following @kormann1994isothermal.

and becomes
```{math}
  \mathcal{A}(\boldsymbol{\theta}) 
  = 
  \begin{bmatrix}
    1 - 2\kappa\sin^2\phi &
    \kappa\sin(2\phi) 
    \\
    \kappa\sin(2\phi) &
    1 - 2\kappa\cos^2\phi &
  \end{bmatrix}
```
where $(\xi,\phi)$ are the polar coordinates of the normalised
screen space point $\mathbf{x}$ in the frame of the ellipse, i.e.
with the major axis along the $\xi_1$-axis.
(This is the canonical orientation $\lambda_L=0$; for a lens at
orientation $\lambda_L$, the same formulae hold with $\phi$
replaced by the angle $\phi-\lambda_L$ measured from the major
axis.  This is the convention used in `SIE::criticalXi()`, which
takes the global angle as its argument; see also
[](#math-sie).)

The determinant simplifies remarkably:
```{math}
:label: sie-detA
\begin{split}
  \det\mathcal{A}
  &= (1-2\kappa\sin^2\phi)(1-2\kappa\cos^2\phi)
     - \kappa^2\sin^2(2\phi)
  \\&= 1 - 2\kappa(\sin^2\phi+\cos^2\phi)
     + 4\kappa^2\sin^2\phi\,\cos^2\phi
     - 4\kappa^2\sin^2\phi\,\cos^2\phi
  \\&= 1 - 2\kappa .
\end{split}
```
This also agrees with the general second-order derivatives of
[](#lemma-sie-second), from which $\det\mathcal{A}=1-2\kappa$
follows directly.

Now the critical curve is the solution of $\det\mathcal{A}=0$,
i.e. of $\kappa=\frac12$.  Solving
$\sqrt{\xi_1^2+f^2\xi_2^2}=\sqrt{f}\,\xi_0$ for the radius at the
polar angle $\phi$, the critical curve is given as the points 
$(\xi_{\mathrm{crit}},\phi)$:
$$
   \xi_{\mathrm{crit}} =
  \frac{\sqrt{f}\xi_0}{\sqrt{\cos^2\phi+f^2\sin^2\phi}},
$$

## The Caustic

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review,
based on the implementation in `SIE.cpp` and the SIE documentation
([](#theorem-sie-deflection)).  The parametric form below has been
checked numerically against direct evaluation of the raytrace
equation on the critical curve, but the section has *not* been
proofread by a human.
:::

The [caustic](./CriticalCurve) is the image of the critical curve
under the lens mapping, i.e.
$\boldsymbol{\beta}=\boldsymbol{\theta}-\nabla\psi(\boldsymbol{\theta})$
evaluated for every point $\boldsymbol{\theta}$ of the critical curve.
There is no closed form for the caustic as a polar equation, but
applying the raytrace equation to the critical curve yields a simple
parametric form, which we now derive.

As in [](#theorem-sie-deflection), let $(x,y)$ be the co-ordinates in
the frame rotated by the orientation $\lambda_L$ of the lens,
$$
    x = \cos\lambda_L\cdot\xi_1+\sin\lambda_L\cdot\xi_2
    \qquad
    y = -\sin\lambda_L\cdot\xi_1+\cos\lambda_L\cdot\xi_2 ,
$$
and write $\phi$ for the global polar angle and
$\phi' = \phi-\lambda_L$ for the polar angle in this frame;
$f'=\sqrt{1-f^2}$ as usual.  The critical point at angle $\phi'$
is
$$
    \boldsymbol{\theta}_c = \xi_{\mathrm{crit}}(\cos\phi',\sin\phi')
    \qquad\text{with}\qquad
    \xi_{\mathrm{crit}} =
    \frac{\sqrt{f}\xi_0}{\sqrt{\cos^2\phi'+f^2\sin^2\phi'}} .
$$
At this point we have $x/\|\boldsymbol{\theta}\| = \cos\phi'$ and
$y/\|\boldsymbol{\theta}\| = \sin\phi'$, so the deflection
([](#theorem-sie-deflection)) reduces to
$$
    \nabla\psi(\boldsymbol{\theta}_c)
    = \frac{\sqrt{f}\,\xi_0}{f'}
      \bigg(
        \sinh^{-1}\Big(\frac{f'}{f}\cos\phi'\Big),
        \sin^{-1}\big(f'\sin\phi'\big)
      \bigg)
$$
in the rotated frame.  Subtracting it from $\boldsymbol{\theta}_c$,
the caustic point at angle $\phi'$ is
```{math}
\begin{split}
  \boldsymbol{\beta}'(\phi') = \sqrt{f}\,\xi_0 \bigg[
    & \frac{(\cos\phi',\sin\phi')}
           {\sqrt{\cos^2\phi'+f^2\sin^2\phi'}}
    \\ - \frac1{f'}\bigg(
      & \sinh^{-1}\Big(\frac{f'}{f}\cos\phi'\Big),
        \sin^{-1}\big(f'\sin\phi'\big)
      \bigg)
  \bigg]
\end{split}
```
in the rotated frame; the caustic in the global frame is obtained by
the inverse rotation of $(x,y)$ by $\lambda_L$, i.e.
$(\beta_1,\beta_2) = (\beta'_x\cos\lambda_L - \beta'_y\sin\lambda_L,
\ \beta'_x\sin\lambda_L + \beta'_y\cos\lambda_L)$.

The caustic is a four-cusped, diamond-shaped curve.  In the limit
$f\to1$ (the SIS lens) it contracts to the single point
$\boldsymbol{\beta}=0$, consistent with the degenerate caustic of the
spherically symmetric lenses.

::: {note} Implementation
This parametric form is implemented as `SIE::caustic(φ)`
(file `SIE.cpp`), taking $\phi$ as the global polar angle in radians;
`SimulatorModel::drawCaustics()` plots it.  It has been verified
numerically against direct evaluation of
$\boldsymbol{\beta}=\boldsymbol{\theta}-\nabla\psi$ on the critical
curve, with agreement to machine precision.
:::
