---
title: The Roulette Formalism
short_title: The Roulette Formalism
exports:
  - format: pdf
    # Local minimal KOMA-Script template (scrartcl); the class takes
    # the font size as a native option, so 12pt needs no LaTeX hacks.
    template: ./sie-article
    output: roulette-chapter.pdf
    font_size: 12pt
parts:
  abstract: |
    A standalone export of the roulette formalism chapter from the
    CosmoSim wiki: the formalism and the image simulation, the
    original definition of the roulette amplitudes, the recursive
    calculation, the closed form for the amplitudes, and the
    reference point.
---

:::{include} ../math/Roulette.md
:::

:::{include} ../math/RouletteOriginal.md
:::

:::{include} ../math/RouletteRecursive.md
:::

:::{include} ../math/RouletteClosedForm.md
:::

:::{include} ../math/ReferencePoint.md
:::
