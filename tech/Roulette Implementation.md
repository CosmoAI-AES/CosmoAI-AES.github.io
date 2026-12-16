---
title: Roulette Implementation
---

# Roulette Implementation

Calculation of roulette amplitudes is one of the most tricky parts
of CosmoSim due to computational and numerical complexity.

For `SampledLens`, the implementation is straightforward: the lens
potential is sampled and differentiated numerically using Sobel
filters, and the recursive formulæ ([](#roulette-recursive)) are
applied to the sampled derivatives
(`SampledLens::calculateAlphaBeta`).

For `PsiFunctionLens`, the amplitudes are calculated analytically by
the `CosmoSim.Roulettes` module and stored in text files which are
included in the library, one line per amplitude on the format
`m:s:alpha:beta`.  These files are loaded by the C++ `Amplitudes`
class, where the formulæ are evaluated at the reference point to
give numeric amplitudes.

Two procedures are used to generate the amplitude formulæ.

+ For SIS and Point Mass, `CosmoSim.Roulettes` uses the recursive
  formulæ ([](#roulette-recursive)), starting from the first
  derivatives of the lens potential.  The recursive formulæ are
  exact, and have been verified to agree with the original
  definition ([](#def-roulette-original)).
+ For SIE, the amplitudes are calculated from the derivatives of the
  lens potential using the original definition
  ([](#def-roulette-original)), with the derivatives obtained by
  the fast bespoke differentiation ([](#tech-sie-new)).
  The older implementation ([](#sie-roulette-old)) used generic
  `sympy` differentiation combined with the chain rule.
