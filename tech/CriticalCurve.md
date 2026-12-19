(critical-implementation)=
# Implementation of Critical Curves

The critical curve is the set of points $\theta$ where the determinant
of the magnification matrix $\mathcal{A}(\boldsymbol{\theta})$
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
    1 - \psi_{\theta_1\theta_1} - \psi_{\theta_2\theta_2} 
      + \psi_{\theta_1\theta_1}\psi_{\theta_2\theta_2}  
    + \psi_{\theta_1\theta_2}^2
\end{equation}
It is straight forward to compute this given the second
derivatives.

::: {warning} Historical note
Up to v3.2.3 the generic implementation defined the
critical curve as the set of points at which a
source point directly behind the lens is deflected,
i.e. the fixed point of $r = |\nabla\psi|$.  This
coincides with $\det\mathcal{A}=0$ only for circular
lenses, so it was replaced by the correct generic
scheme described below (branch `fix/criticalcurves`).
:::

## The API

The critical curve is seen as a set of points $(r,\phi)$ in
polar coordinates, or as a set of closed curves in Cartesian
coordinates.

+ `Lens::criticalXi( double phi )` returns $r$ for a given
  $\phi$ (`phi` in radians).
+ `Lens::caustic( double phi )` returns the source-plane image
  (caustic point) of the critical point at angle $\phi$.
+ `Lens::criticalCurves()` and `Lens::causticCurves()` return the
  complete curves as lists of closed polygons, used for overlay
  drawing in the GUI.

The `Lens` superclass provides generic implementations for all of
these, and subclasses override them with faster closed forms
where this is possible.

## The Generic Implementation

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review
and describes the implementation on the `fix/criticalcurves`
branch; it has *not* been proofread by a human.
:::

The generic implementation in `Lens` uses the scheme described
under [](#chapter-critical) (Numerical Evaluation):

1. $\det\mathcal{A}$ is evaluated from central finite differences
   of the deflection `psiXvalue()`/`psiYvalue()`, so it works for
   any lens model, including `ClusterLens` and the sampled
   lenses (where the difference step is tied to the sampling
   step of the $\psi$ map).
2. `criticalXi(φ)` brackets a sign change of $\det\mathcal{A}$
   along the ray $\xi(\cos\phi,\sin\phi)$, starting from a
   bracket scaled on the Einstein radius, and bisects to the
   root.  This is correct for any lens; a ray that does not
   cross the critical curve raises an error.
3. `caustic(φ)` maps the critical point through the raytrace
   equation, $\boldsymbol{\beta} = \boldsymbol{\theta} -
   \nabla\psi(\boldsymbol{\theta})$.
4. `criticalCurves()` samples $\det\mathcal{A}$ on a grid,
   thresholds at zero, and extracts the boundary contours of
   the negative-determinant region.  Unlike the polar API, this
   captures curves that a ray from the origin crosses more than
   once, as happens for lens clusters.  `causticCurves()` maps
   every contour point through the raytrace equation.

## Closed Forms for Analytic Lenses

For circular lenses (SIS and Point Mass) the critical curve is a 
circle with radius $\theta_E$; for these two lenses
`criticalXi()` returns the Einstein radius, and the caustic is
degenerate at the origin.  `SIS::caustic()` returns $(0,0)$
explicitly; the Point Mass gets the same result from the generic
`caustic()`.

For SIE, the critical curve is given in polar coordinates
$(r,\phi)$ as
\begin{equation}
  r = \frac{\sqrt{f}\theta_E}{\sqrt{ \cos^2\phi + f^2\sin^2\phi}}
\end{equation}
where $f$ is the elliptic ratio and $\phi$ is measured from the
major axis; this closed form is implemented in
`SIE::criticalXi()`.  `SIE::caustic()` implements the
corresponding parametric caustic; both are derived in
[](#critical-sie).
