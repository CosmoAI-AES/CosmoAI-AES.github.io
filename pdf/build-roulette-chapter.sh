#!/bin/sh
# Build a standalone PDF of the roulette chapter (math/Roulette.md)
# with its subpages: the original definition of the amplitudes
# (RouletteOriginal.md), the recursive calculation
# (RouletteRecursive.md), the closed form (RouletteClosedForm.md),
# and the reference point (ReferencePoint.md).
#
# The export is defined in the frontmatter of roulette-chapter.md,
# which pulls in the chapter pages with {include} directives.  The
# figures of the formalism page are symlinked from math/ into this
# directory (pdf/), so that their relative paths resolve in the
# export.  The PDF is written to roulette-chapter.pdf in this
# directory (pdf/).
#
# Requirements:
#   - Node.js >= 18 and npm (the MyST CLI is fetched with npx)
#   - A LaTeX installation with xelatex and latexmk (e.g. texlive)
#   - rsvg-convert (or inkscape) for the SVG figures
#
# mystmd is pinned to 1.12.0 because mystmd >= 1.13 requires
# Node.js >= 22.
set -e
cd "$(dirname "$0")"
# Serialise the SVG -> PDF conversions; see bin/inkscape.
PATH="$(cd "$(dirname "$0")/bin" && pwd):$PATH"
export PATH
MYST_VERSION=1.12.0
npx -y mystmd@${MYST_VERSION} build roulette-chapter.md --pdf
