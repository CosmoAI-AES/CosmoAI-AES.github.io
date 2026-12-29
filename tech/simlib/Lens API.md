---
title: Lens API
theme: minima
usemathjax: true
---

+ Forward raytrace.
    + `double Lens::psiXvalue( double x, double y ) const `
    + `double Lens::psiYvalue( double x, double y ) const `
+ Inverse raytrace
    + `cv::Point2d Lens::getXi( cv::Point2d chieta )`
      returns the apparent position $\xi$ corresponding to actual position 
      $\chi\eta$ (`chieta`).
      This is primarily used to find the reference point for the roulette formalism.
        + Co-ordinates are in the lens plane to be totally independent of the source.
        + See [calculation](/math/getXi)
+ Lens potential
    + `double Lens::psiValue( double x, double y ) const `
      is used primarily for sampling to create `SampledLens` models
      from `PsiFunctionLens` models.
+ Roulette formalism
    + `void Lens::calculateAlphaBeta( cv::Point2d xi, int m ) `
      calculates the roulette amplitudes in the given point `xi` up the
      given order `m`
    + `double Lens::getAlphaXi( int m, int s ) `
    + `double Lens::getBetaXi( int m, int s ) `
    + `double Lens::getAlpha( cv::Point2d xi, int m, int s ) `
    + `double Lens::getBeta( cv::Point2d xi, int m, int s ) `
+ Debugging and diagnostics
    + `std::string Lens::idString() ` returns a string to identify the lens model.
      This is intended for use in debugging output
+ Caustics and Critical Curves
    + `double Lens::criticalXi( double phi ) const `
      returns the critical radius at the global polar angle `phi`
      (radians), found by bisection on $\det\mathcal{A}=0$ along the
      ray unless a subclass overrides it with a closed form.
    + `std::vector<std::vector<cv::Point2d>> Lens::criticalCurves( double extent, int resolution ) const `
      returns the complete critical curve(s) as closed polygons,
      extracted as zero contours of $\det\mathcal{A}$ on a grid
      covering $[-\texttt{extent},\texttt{extent}]^2$ and refined to
      sub-grid accuracy; captures multiple crossings per ray and
      disjoint curves.
    + `cv::Point2d Lens::caustic( double phi ) const `
      returns the source-plane image of the critical point at angle
      `phi`; the base implementation maps the critical point through
      the lens equation, and `SIE` and `SIS` override it with closed
      forms.  Raises `std::runtime_error` on rays that do not cross
      the critical curve.
    + `std::vector<std::vector<cv::Point2d>> Lens::causticCurves( double extent, int resolution ) const `
      returns the complete caustic curve(s) as closed polygons: the
      image of the critical curve(s) from `criticalCurves()` under the
      lens equation, generic over all lens models.
    + `double Lens::psiXXvalue( double x, double y ) const `
    + `double Lens::psiXYvalue( double x, double y ) const `
    + `double Lens::psiYYvalue( double x, double y ) const `
      evaluate the second derivatives of $\psi$, implemented for
      every lens model.
    + `double Lens::detA( double x, double y ) const `
      evaluates $\det\mathcal{A}(x,y)$ from the second derivatives;
      the critical curve is its zero contour.
      See [](#critical-implementation).
+ All the potential and derivative functions take Cartesian
  $(x, y)$ positions; image indexing is (row, col), and the
  sampled maps are stored transposed internally.  See the
  co-ordinate conventions in [Lens Models](./Lens).
