---
title: The SIE Lens and its Derivatives
short_title: The SIE Lens
exports:
  - format: pdf
    # Local minimal KOMA-Script template (scrartcl); the class takes
    # the font size as a native option, so 12pt needs no LaTeX hacks.
    template: ./sie-article
    output: sie-chapter.pdf
    font_size: 12pt
parts:
  abstract: |
    A standalone export of the SIE (singular isothermal ellipsoid)
    chapter from the CosmoSim wiki: the lens potential, its first-
    and second-order derivatives, the proofs for the general form
    of the higher-order derivatives, and the rotation identities
    used throughout the calculations.
---

:::{include} ../math/SIE.md
:::

:::{include} ../math/Differentiating SIE Approach 1.md
:::

:::{include} ../math/SIE-higher.md
:::

:::{include} ../math/RotationIdentity.md
:::
