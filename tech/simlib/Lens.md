---
title: Lens Models
---

# Lens Models

The lens can be defined either as a function in two variables $(x,y)$
or as a sampled signal in two dimensions.
1. `PsiFunctionLens` uses a function.
1. `SampledFunctionLens` uses a sampled function (pixmap).
    + The only operational implementation is the `SampledPsiFunctionLens`
      subclass which wraps a `PsiFunctionLens` object, sampling its function.
    + More generic subclasses could be added.
+ Common [Lens API](../Lens API)

## The `Lens` superclass

The toplevel `Lens` class implements only one function,
namely `getXi` which determines the apparent source position
by fix-point iteration.  This is intended to be shared by
`SampledLens` and `ClusterLens`, but currently `SampledLens`
implements its own fix-point iteration, and some work is needed
to replace it.

Other functions raise a NotImplemented exception.  We avoid abstract
classes to make python binding easier.



## Algebraic Lens Functions

The `PsiFunctionLens` defines the functions `psiValue()`,
`psiXvalue()`, and `psiYvalue()` to compute $\psi$, $\partial \psi/\partial x$,
and $\partial \psi/\partial y$ respectively.
These functions are hardcoded, and subclasses have to be defined for each 
parametric lens model.
Currently SIS and SIE is provided.  There is also a `PointMassLens` class,
but this has not been tested.

## Sampled Lenses

The `SampledLens` class defines the lens potential $\psi$
as a 2D sampled array.
The only operational subclass is `SampledPsiFunctionLens` which
takes a constituent `PsiFunctionLens` object `lens` and samples $\psi$
by calling `lens->psiValue()`.

The `SampledLens` class calculates the deflection, i.e. the derivatives
of $\psi$, using a differentiation filter.  This makes it an alternative
approach for lenses where analytic differentiation is difficult, and an
independent test where analytic derivatives have been implemented.

Note that `SampledPsiFunctionLens` uses the generic
implementation of `caustic()` and `criticalXi()` inherited from
`Lens`, which operates on the sampled deflection maps with a
finite-difference step tied to the sampling step of the $\psi$
map.  This makes the sampled lens a genuinely independent
alternative to the analytic lens, also for the critical curves
and caustics (see [](#critical-implementation)).

## Critical Curves and Caustics

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review,
based on reading the source code (`Lens.cpp`, `SIE.cpp`, `SIS.cpp`,
`PointMass.cpp`, `SampledPsiFunctionLens.cpp`), and has *not* been
proofread by a human.
:::

`criticalXi(φ)` returns the radius of the critical curve at the global
polar angle `φ`, and `caustic(φ)` the corresponding caustic point; both
are used for overlay drawing in the GUI/simulator
(`SimulatorModel::drawCritical()`/`drawCaustics()`).  In addition,
`criticalCurves()` and `causticCurves()` return the complete curves
for drawing, extracted as zero contours of
$\det\mathcal{A}$ (see [](#critical-implementation)).

+ `SIE` overrides `criticalXi()` and `caustic()` with closed forms (see
  [](#critical-sie)); the caustic is the parametric image of the
  critical curve under the lens mapping.
+ `SIS` overrides both: the critical curve is the circle of radius
  $\xi_0$ and the caustic degenerates to the origin, so `caustic()`
  returns (0,0).
+ `PointMass` overrides `criticalXi()` (Einstein radius); its caustic
  is likewise degenerate at the origin, which it obtains from the
  generic `caustic()`.
+ The generic `Lens` implementations solve $\det\mathcal{A}=0$
  numerically (finite differences of the deflection and bisection
  along the ray, see [](#chapter-critical)); `caustic(φ)` evaluates the
  raytrace equation on the critical point.  Hence `ClusterLens` gets
  correct critical curves and caustics without any overrides, and
  `SampledPsiFunctionLens` computes both from its own sampled maps.
