(critical-implementation)=
# Implementation of Critical Curves

The critical curve is the set of points $\theta$ where the determinant
of the amplification matrix $\mathcal{A}(\boldsymbol{\theta})$
vanishes (see [](#chapter-critical)).  We have
\begin{equation}
  \mathcal{A}(\boldsymbol{\theta}) 
  = 
  \begin{bmatrix}
    1 - \psi_{\theta_1\theta_1} & -\psi_{\theta_1\theta_2} \\
    -\psi_{\theta_1\theta_2} & 1 - \psi_{\theta_2\theta_2} 
  \end{bmatrix}
\end{equation}
and
\begin{equation}
  \det\mathcal{A}(\boldsymbol{\theta}) = 
    (1 - \psi_{\theta_1\theta_1})(1 - \psi_{\theta_2\theta_2})  
    - \psi_{\theta_1\theta_2}^2
\end{equation}
It is straight forward to compute this given the second
derivatives, which are implemented as `psiXXvalue()`,
`psiXYvalue()`, and `psiYYvalue()` on every lens model, and
combined by `Lens::detA()`.

::: {warning} Historical notes
Up to v3.2.3 the generic implementation defined the
critical curve as the set of points at which a
source point directly behind the lens is deflected,
i.e. the fixed point of $r = |\nabla\psi|$.  This
coincides with $\det\mathcal{A}=0$ only for circular
lenses (issue #233).

This page previously stated the determinant with a
plus sign in front of the $\psi_{\theta_1\theta_2}^2$
term; the correct expression has a minus sign, as
seen by expanding
$(1-\psi_{11})(1-\psi_{22}) - \psi_{12}^2$ above.
:::

## The API

We see the critical curve as a set of points $(r,\phi)$ in
polar coordinates.
The `Lens::criticalXi( double phi )` method returns $r$ for
a given $\phi$ (`phi` in radians); the critical curve can be
drawn by plotting these points.

The `Lens` superclass provides a generic implementation, and
subclasses override it with closed forms where this is possible.

## The Generic Implementation

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review,
based on the implementation on the `fix/233/criticalxi` branch
(PR #249); it has *not* been proofread by a human.
:::

The generic implementation in `Lens` follows the plan of
issue #233:

1. **The determinant.**  `detA()` combines the second derivatives
   of $\psi$, which each lens model provides:
   + closed forms for the `SIS`, `SIE`, and `PointMass`
     (the SIE form is derived in [](#critical-sie)),
   + sums over the members for `ClusterLens`, and
   + Sobel-filtered derivative maps for the sampled lenses
     (`SampledLens::updateDerivatives()`), with the sampling
     error inherent to the tabulated potential.

2. **Bisection.**  `criticalXi(φ)` searches geometrically outward
   along the ray $\xi(\cos\phi,\sin\phi)$ for a sign change of
   $\det\mathcal{A}$ and bisects to the innermost zero.  For
   singular lens models $\det\mathcal{A} < 0$ near the centre and
   $\det\mathcal{A} \to 1$ at infinity, so a sign change exists
   whenever the ray crosses the critical curve.  Rays that do not
   cross the curve (e.g. between the members of a sparse cluster)
   raise `std::runtime_error`.

## Closed Forms for Analytic Lenses

For circular lenses (SIS and Point Mass) the critical curve is a 
circle with radius $\theta_E$; for these two lenses
`criticalXi()` returns the Einstein radius.

For SIE, the critical curve is given in polar coordinates
$(r,\phi)$ as
\begin{equation}
  r = \frac{\sqrt{f}\theta_E}{\sqrt{ \cos^2\phi + f^2\sin^2\phi}}
\end{equation}
where $f$ is the elliptic ratio and $\phi$ is measured from the
major axis; this closed form is implemented in
`SIE::criticalXi()`.  It is derived, together with the closed form
of the caustic, in [](#critical-sie).
