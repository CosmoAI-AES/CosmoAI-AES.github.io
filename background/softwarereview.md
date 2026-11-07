# Software review (AI Generated)

You are right that a software review should be organized around the
software itself, not around broad methodological categories. However,
\"every software package available\" is not realistically achievable
today because the ecosystem includes dozens of active research codes,
many of them private, project-specific, or embedded in larger
frameworks. A practical literature review should aim to cover all
software that has seen significant use in the literature.

## Software for Gravitational Lensing

The first systematic review of gravitational-lensing software identified
eight research codes and five educational packages, illustrating the
fragmented nature of the field and the absence of a universally adopted
standard package. The principal research codes available at that time
were gravlens/lensmodel, Lenstool, LensPerfect, glafic, PixeLens,
SimpLens, Lensview, and GRALE. Educational packages included GravLensHD,
G-Lens, Gravitational Lensing, lens, and MOWGLI.
[\[arxiv.org\]](https://arxiv.org/abs/1206.4382),
[\[arxiv.org\]](https://arxiv.org/html/1206.4382v2)

Among the classical research packages, gravlens and lensmodel developed
by [Charles
Keeton](https://www.office.com/search?q=Charles+Keeton&EntityRepresentationId=37783e50-f685-8983-8f25-c7d2e3b79f7f)
became the most widely used tools for galaxy-scale lens modeling. Their
extensive library of analytic mass profiles and efficient lens-equation
solvers established them as foundational software for strong-lensing
studies. The continued development of pygravlens, a Python
implementation of many gravlens capabilities, demonstrates the enduring
influence of this software family.
[\[physics.rutgers.edu\]](https://www.physics.rutgers.edu/~keeton/gravlens/manual.pdf),
[\[github.com\]](https://github.com/chuckkeeton/pygravlens),
[\[github.com\]](https://github.com/chuckkeeton/pygravlens/blob/main/pygravlens.py)

For cluster lensing, Lenstool emerged as the dominant package over the
last two decades, owing to its Bayesian optimization framework and
support for complex multi-component mass models. glafic provides similar
functionality with particular emphasis on computational efficiency and
survey-scale applications, while LensPerfect, PixeLens, and GRALE offer
alternatives based on increasingly flexible or free-form mass
reconstructions. Lensview and SimpLens remain historically important but
are now rarely used in modern analyses.
[\[arxiv.org\]](https://arxiv.org/abs/1206.4382),
[\[arxiv.org\]](https://arxiv.org/html/1206.4382v2)

The emergence of Python as the dominant language for astronomical
software has transformed the lensing ecosystem. The most influential
modern package is lenstronomy, developed by [Simon
Birrer](https://www.office.com/search?q=Simon+Birrer&EntityRepresentationId=916bec24-dbbc-898a-b96b-7c787fcfb9be)
and collaborators as a general-purpose framework for strong-lens
modeling, image reconstruction, simulation, and cosmological inference.
Unlike earlier standalone codes, lenstronomy was designed as an
extensible ecosystem that supports both traditional lens modeling and
integration with associated software projects. It has become one of the
most widely adopted open-source lensing codes in contemporary research.
[\[arxiv.org\]](https://arxiv.org/pdf/1803.09746),
[\[github.com\]](https://github.com/lenstronomy/lenstronomy),
[\[lenstronom\...thedocs.io\]](https://lenstronomy.readthedocs.io/en/latest/published.html)

A parallel development is represented by PyAutoLens, which combines
forward modeling, Bayesian inference, automated model comparison, and
GPU acceleration through JAX. PyAutoLens emphasizes reproducible
inference workflows and has become particularly attractive for
large-scale analyses associated with forthcoming survey data.
[\[pyautolens\...thedocs.io\]](https://pyautolens.readthedocs.io/en/latest/),
[\[github.com\]](https://github.com/PyAutoLabs/PyAutoLens),
[\[pypi.org\]](https://pypi.org/project/autolens/)

Recently, development has increasingly shifted from individual modeling
codes toward broader software ecosystems. The lenstronomy ecosystem
includes several associated packages. deeplenstronomy was developed by
[Morgan](https://www.office.com/search?q=Morgan&EntityRepresentationId=b897d1d5-2f4a-8963-b35e-8ccaefea68ec)
et al. as a simulation framework for generating large machine-learning
training datasets based on realistic lens populations. SLITronomy
extends lenstronomy with wavelet-based inversion techniques, while
herculens introduces differentiable lens modeling using modern
automatic-differentiation frameworks. Additional specialized tools
include GaLight for galaxy-image decomposition and LensingETC for
observation-planning and survey optimization.
[\[lenstronom\...thedocs.io\]](https://lenstronomy.readthedocs.io/en/latest/published.html)

Consequently, the current software landscape is dominated by three major
classes of implementation. First are the classical standalone modeling
packages represented by gravlens/lensmodel, Lenstool, glafic, PixeLens,
LensPerfect, and GRALE. Second are modern inference frameworks,
principally lenstronomy and PyAutoLens. Third are ecosystem packages
such as deeplenstronomy, herculens, SLITronomy, GaLight, and LensingETC,
which provide specialized functionality while building on larger
software infrastructures. Together these packages define the
contemporary computational toolkit for gravitational-lensing research.
[\[arxiv.org\]](https://arxiv.org/abs/1206.4382),
[\[arxiv.org\]](https://arxiv.org/html/1206.4382v2),
[\[lenstronom\...thedocs.io\]](https://lenstronomy.readthedocs.io/en/latest/published.html),
[\[arxiv.org\]](https://arxiv.org/pdf/1803.09746),
[\[pyautolens\...thedocs.io\]](https://pyautolens.readthedocs.io/en/latest/)

### Software commonly cited in the literature

  ----------------------------------- -----------------------------------
  Package                             Primary purpose

  gravlens / lensmodel                Analytic strong-lens modelling

  pygravlens                          Python implementation of gravlens
                                      capabilities

  Lenstool                            Cluster strong-lens modelling

  glafic                              Parametric lens modelling and
                                      survey studies

  PixeLens                            Pixelized mass reconstruction

  LensPerfect                         Free-form exact mass reconstruction

  GRALE                               Genetic-algorithm mass
                                      reconstruction

  Lensview                            Extended-image modelling

  SimpLens                            Educational/research lens modelling

  lenstronomy                         Modern Python lens-modelling
                                      ecosystem

  PyAutoLens                          Bayesian lens modelling and
                                      inference

  deeplenstronomy                     Simulation and machine-learning
                                      datasets

  herculens                           Differentiable lens modelling

  SLITronomy                          Wavelet-based lens inversion

  GaLight                             Galaxy-light decomposition

  LensingETC                          Observing-strategy optimization
  ----------------------------------- -----------------------------------

[\[arxiv.org\]](https://arxiv.org/abs/1206.4382),
[\[arxiv.org\]](https://arxiv.org/html/1206.4382v2),
[\[lenstronom\...thedocs.io\]](https://lenstronomy.readthedocs.io/en/latest/published.html),
[\[arxiv.org\]](https://arxiv.org/pdf/1803.09746),
[\[pyautolens\...thedocs.io\]](https://pyautolens.readthedocs.io/en/latest/)

This is much closer to what I would expect in the literature-review
section of a software-oriented astronomy paper: a concise discussion of
the major implementations, their scope, and their relationship to one
another.
