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

Note that `SampledPsiFunctionLens` computes `criticalXi()` and
`criticalCurves()` generically from its own sampled maps, keeping
the sampled model an independent alternative to the analytic lens
also for the critical curves (see [](#critical-implementation)).
The `caustic()` method still delegates to the wrapped analytic lens;
this should probably be changed to the generic calculation on the
sampled maps as well. (**TODO**)

## Co-ordinate Conventions

Two «natural» conventions meet in the code, and a third one is
imposed by OpenCV:

1. **Cartesian $(x, y)$** — horizontal co-ordinate first.  This is
   the convention of the mathematical models and of the entire
   public lens API: `psiValue()`, `psiXvalue()`, `psiXXvalue()`,
   `getXi()`, `criticalXi()`, `caustic()`, ... all take and return
   Cartesian positions, and the analytic lens models are written
   in Cartesian co-ordinates.
2. **(row, col) = (i, j)** — row first, as image arrays are
   conventionally indexed (and as `cv::Mat::at(i, j)` reads its
   two integer arguments).
3. **`cv::Point` = (x, y) = (col, row)** — OpenCV reads a
   `cv::Point` as horizontal first, both in `Mat::at(Point)` and
   in the drawing functions (`cv::circle` etc.).

`imageCoordinate()` and `pointCoordinate()` (simaux) convert
between (1) and (2) and pack the (row, col) pair into a
`cv::Point2d` as `(.x, .y) = (row, col)` — the *opposite* of the
OpenCV `cv::Point` reading (3).  Whenever such a pair is handed to
an OpenCV function it has to be swapped explicitly; cf. the
`origo = Point2d( origo.y, origo.x )` step in
`SimulatorModel::maskImage()`.  `RaytraceModel::distort()` and
`SimulatorModel::distort()` use the (row, col) convention
consistently and correctly.

**The sampled maps use the natural image orientation.**  They are
written at explicit (row, col) indices, so element $[r][c]$ of the
maps holds the value at
$(x, y) = (c - \mathtt{cols}/2,\ \mathtt{rows}/2 - r)$ — $x$ runs
along the columns and $y$ is mirrored along the rows, like the
display images.  Two consequences:

+ `gradient()` (simaux) returns $\partial\psi/\partial x$ first
  and $\partial\psi/\partial y$ second, with scales compensating
  the Sobel normalisation and the mirroring of the $y$ axis.
+ Every derivative member of `SampledLens` holds the derivative
  its name says (`psiX` is $\partial\psi/\partial x$ and `psiY`
  is $\partial\psi/\partial y$, cf. `updateDerivatives()`), and
  the accessors read at the (row, col) pixel from
  `imageCoordinate()`, so the public API is Cartesian throughout.

The Python helper `CosmoSim.Image.imageCoordinate()` returns the
pixel indices as **(column, row)**, as the OpenCV Python drawing
functions expect — the opposite order of its C++ namesake.

## Critical Curves and Caustics

::: {warning} AI caveat
This section was drafted by an AI agent as part of a code review,
based on reading the source code (`Lens.cpp`, `SIE.cpp`, `SIS.cpp`,
`PointMass.cpp`, `SampledPsiFunctionLens.cpp`) on the
`fix/233/criticalxi` branch (PR #249), and has *not* been
proofread by a human.
:::

`criticalXi(φ)` returns the radius of the critical curve at the global
polar angle `φ`, and `caustic(φ)` the corresponding caustic point.
`criticalCurves()` returns the complete critical curve(s) as closed
polygons, capturing multiple crossings per ray and disjoint curves.
The curves are used for overlay drawing in the GUI/simulator
(`SimulatorModel::drawCritical()`/`drawCaustics()`).

+ `SIE` overrides `criticalXi()` and `caustic()` with closed forms (see
  [](#critical-sie)); the caustic is the parametric image of the
  critical curve under the lens mapping.
+ `SIS` overrides both: the critical curve is the circle of radius
  $\xi_0$ and the caustic degenerates to the origin, so `caustic()`
  returns (0,0).
+ `PointMass` overrides `criticalXi()` (Einstein radius) but not
  `caustic()`, which therefore raises `NotImplemented` even though the
  caustic is likewise degenerate at the origin.
+ The generic `Lens::criticalXi()` solves $\det\mathcal{A}=0$
  by bisection along the ray, and `criticalCurves()` extracts the
  zero contours of $\det\mathcal{A}$, both using the per-lens second
  derivatives (`psiXXvalue()`, `psiXYvalue()`, `psiYYvalue()`)
  combined by `detA()` (see [](#critical-implementation)).
  Hence `ClusterLens` gets correct critical curves, also where a
  single radius per direction is ambiguous, without any overrides.
  A generic `caustic()` is still missing, so no cluster caustic is
  available.
+ `SampledPsiFunctionLens` computes the critical curve from its own
  maps (to within the sampling step); the caustic still delegates
  to the wrapped analytic lens.
