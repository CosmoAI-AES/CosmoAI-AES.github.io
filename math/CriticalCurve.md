---
title: Critical Curves
usemathjax: true
---

(chapter-critical)=
# Critical Curves

We build on the notation defined in [Lens Potential](LensPotential).
The derivation is based on @Congdon_2018.


## Basic Notation

Working with angular co-ordinates, $\beta$ denotes the source
and $\theta$ the image.  We consider only a single deflected point.

The **amplification tensor** $A$ is given in terms of its inverse which 
is the Jacobian of the lens mapping.
\begin{equation}
  \mathcal{A}(\boldsymbol{\theta}) 
  = \frac{\partial\boldsymbol{\beta}}{\partial\boldsymbol{\theta}}
  = 
  \begin{bmatrix}
    \frac{\partial u}{\partial \theta_1} &
    \frac{\partial u}{\partial \theta_2} \\
    \frac{\partial v}{\partial \theta_1} &
    \frac{\partial v}{\partial \theta_2}
  \end{bmatrix}
\end{equation}
where $\boldsymbol{\beta}=(u,v)$ and $\boldsymbol{\theta}=(\theta_1,\theta_2)$.

The raytrace equation is given as
\begin{equation}
  \boldsymbol{\beta} = \boldsymbol{\theta}  - \nabla\psi
\end{equation}
which gives
\begin{equation}
  \mathcal{A}(\boldsymbol{\theta}) 
  = 
  \begin{bmatrix}
    1 - \psi_{\theta_1\theta_1} & -\psi_{\theta_1\theta_2} \\
    -\psi_{\theta_1\theta_2} & 1 - \psi_{\theta_2\theta_2} 
  \end{bmatrix}
\end{equation}
We can equivalently write it in normalised screen space co-cordinates
\begin{equation}
  \mathcal{A}(\mathbf{x}) 
  = 
  \begin{bmatrix}
    1 - \psi_{x_1x_1} & -\psi_{x_1y_2} \\
    -\psi_{x_1y_2} & 1 - \psi_{y_2y_2} 
  \end{bmatrix}
\end{equation}

## Decomposition

Since $\mathcal{A}$ is real and symmetric, we can decompose it using the identity matrix 
and the Pauli spin matrices
\begin{equation}
   R_- = 
  \begin{bmatrix}
    1 & 0 \\  0 & -1
  \end{bmatrix}
  \quad
   R_/ = 
  \begin{bmatrix}
    0 & 1  \\  1 & 0
  \end{bmatrix}
\end{equation}
We get
\begin{equation}
  \mathcal{A}(\mathbf{x}) 
  = 
  (1-\kappa)I - \gamma_+R_- - \gamma_\times R_/
\end{equation}
where this **convergence** (or mass distribution) is
\begin{equation}
  \kappa(\theta) =
  \frac12( \psi_{\theta_1\theta_1} + \psi_{\theta_2\theta_2} )
\end{equation}
and
\begin{equation}
  \gamma_+(\theta) =
  \frac12( \psi_{\theta_1\theta_1} - \psi_{\theta_2\theta_2} ) \\
  \gamma_\times(\theta) = \psi_{\theta_1\theta_2} 
\end{equation}
We can then write
\begin{equation}
  \mathcal{A}(\boldsymbol{\theta}) 
  = 
  \begin{bmatrix}
    1 - \kappa - \gamma_+ & - \gamma_\times \\
    - \gamma_\times & 1 - \kappa + \gamma_+
  \end{bmatrix}
\end{equation}
It is then straight forward to prove that the eigenvalues of
$\mathcal{A}(\boldsymbol{\theta})$  are
\begin{equation}
  \lambda_\pm = 
    (1 - \kappa) \pm \sqrt{\gamma_+^2 + \gamma_\times^2}
\end{equation}
and we can verify that the inverse is given as
\begin{equation}
  \mathcal{A}^{-1}(\boldsymbol{\theta}) 
  = 
  \frac1{(1-\kappa)^2 - \gamma_+^2 - \gamma_\times^2}
  \begin{bmatrix}
    1 - \kappa + \gamma_+ & \gamma_\times \\
    \gamma_\times & 1 - \kappa - \gamma_+
  \end{bmatrix}
\end{equation}

## Magnification

The **magnification** of an image is given as
\begin{equation}
  \mu(\boldsymbol{\theta}) = \det \mathcal{A}^{-1}(\boldsymbol{\theta})
  = \frac1{\det\mathcal{A}} = \lambda_-\lambda_+ =
  \frac1{(1-\kappa)^2 - \gamma_+^2 - \gamma_\times^2}
\end{equation}
The magnification is the ratio between the solid angle subtended by
the image and that subtended by the unlensed source.  Since surface
brightness is conserved (Liouville's theorem), the flux of the image
exceeds that of the source by the same factor $\mu$.
Formally, $\mu$ diverges on the critical curve; for an extended
source the divergence is regularised by the finite source size,
and images of sources near the critical curve appear as strongly
magnified, tangentially stretched arcs.

### Circular Lenses

::: {warning} AI caveat
This subsection was drafted by an AI agent and has *not* been
proofread by a human.  The statements have been verified numerically
for the SIS and Point Mass lenses.
:::

For a circular lens, the amplification matrix is diagonal in the
local frame of the radial and tangential directions, with eigenvalues
\begin{equation}
   \lambda_r = \frac{d\beta}{d\theta}
   \qquad\text{and}\qquad
   \lambda_t = \frac{\beta}{\theta}.
\end{equation}
Hence the **inverse magnification** is
\begin{equation}
   \mu^{-1}(\theta) = \det\mathcal{A}
   = \frac{\beta}{\theta}\cdot\frac{d\beta}{d\theta},
\end{equation}
which is the form given in many texts (e.g. @Congdon_2018).
This shows that the two formulae are consistent: the product form
is the special case of $\mu^{-1}=\det\mathcal{A}$ obtained for
circular lenses.
The tangential critical curve, where $\beta=0$, is the Einstein
ring; lenses whose deflection decreases sufficiently fast may
additionally have a radial critical curve where $d\beta/d\theta=0$.

## Critical Curves and Caustics

The **critical curve** is defined as the set of points in the image
(lens) plane where the map to the source plane becomes singular,
i.e. where the magnification formally tends to infinity.
Thus the critical curve is the solution of the equation $\det\mathcal{A}=0$, or
\begin{equation}
  0 = \lambda_-\lambda_+ = (1-\kappa)^2 - \gamma_+^2 - \gamma_\times^2
\end{equation}

+ Example: [](#critical-sie)

### Caustics

::: {warning} AI caveat
This subsection was drafted by an AI agent as part of a code review.
It is based on the source code (`Lens.cpp`, `SIS.cpp`, `PointMass.cpp`)
and the mathematical documentation, and has *not* been proofread by a
human.
:::

The **caustic** is the image of the critical curve under the lens
mapping, i.e. the set of source positions obtained by applying the
raytrace equation on the critical curve:
\begin{equation}
  \boldsymbol{\beta}
  = \boldsymbol{\theta} - \nabla\psi(\boldsymbol{\theta})
  \quad\textrm{for all}\quad
  \boldsymbol{\theta} \textrm{ with } \det\mathcal{A}(\boldsymbol{\theta})=0 .
\end{equation}
Equivalently, the caustic is the set of source positions where the
number of images changes: as a source crosses the caustic, a pair of
images is created or annihilated.  The formal magnification of a point
source on the caustic therefore diverges, and the highly magnified
images (arcs) form where the source lies close to a caustic.

For spherically symmetric lenses (Point Mass and SIS), the critical
curve is a circle and the caustic degenerates to the single point
$\boldsymbol{\beta}=0$: image pairs appear or merge only as the source
passes through the origin.
For the SIE, the caustic is a four-cusped, diamond-shaped curve; a
closed parametric form is given in [](#critical-sie).

::: {note} Implementation
The `caustic()` method has a generic implementation on `Lens`,
evaluating the raytrace equation on the critical point
(cf. [](#critical-implementation)); `SIE` and `SIS` override it
with closed forms (the SIS caustic degenerates to the origin).
This makes the caustic available for every lens model, including
the Point Mass (degenerate at the origin) and `ClusterLens`.
`SampledPsiFunctionLens` inherits the generic calculation, which
operates on its sampled deflection maps.
:::

## Numerical Evaluation

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review,
based on the generic implementation in `Lens.cpp`, and has *not*
been proofread by a human.
:::

Only for the simplest lens models do the critical curve and the
caustic admit closed forms; in general both have to be computed
numerically.  The generic approach implemented in CosmoSim
([](#critical-implementation)) is the following.

1. **The determinant.**  $\det\mathcal{A}$ is evaluated from the
   second derivatives of $\psi$.
   Analytic second derivatives are available only for some models,
   so generically they are approximated by central differences of
   the deflection $\boldsymbol{\alpha}=\nabla\psi$, e.g.
   $$
     \psi_{\theta_1\theta_1}(\boldsymbol{\theta}) \approx
     \frac{\alpha_1(\theta_1{+}h,\theta_2)-\alpha_1(\theta_1{-}h,\theta_2)}{2h},
   $$
   giving $\det\mathcal{A}$ with error $O(h^2)$.
   The same scheme applies to sampled lenses, where the deflection is
   read from a tabulated map, provided $h$ is at least the sampling
   step.

2. **Radial root finding.**  The critical radius in a direction
   $\phi$ is found by bracketing a sign change of
   $\det\mathcal{A}$ along the ray
   $\boldsymbol{\theta}=\xi(\cos\phi,\sin\phi)$ and bisecting.
   This is the generic implementation of `criticalXi(φ)`; closed
   forms exist for the SIS, Point Mass, and SIE
   ([](#critical-sie)).

3. **Contour extraction.**  A single radius per direction is
   ambiguous where the ray crosses the critical curve more than
   once, as happens for lens clusters.  The complete curve is
   therefore extracted as the zero contour of $\det\mathcal{A}$
   sampled on a grid, and the caustic is obtained by mapping every
   contour point through the raytrace equation
   $\boldsymbol{\beta}=\boldsymbol{\theta}-\nabla\psi$.
   This is the method used for drawing overlays in the simulator
   GUI.
