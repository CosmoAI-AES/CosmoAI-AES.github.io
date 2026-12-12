#!/bin/sh
# Build a standalone PDF of the SIE chapter (math/SIE.md) with its
# subpages: the proof of the deflection (Differentiating SIE
# Approach 1.md), the higher-order derivatives (SIE-higher.md), and
# the rotation identities (RotationIdentity.md).
#
# The export is defined in the frontmatter of sie-chapter.md, which
# pulls in the chapter pages with {include} directives.  The PDF is
# written to sie-chapter.pdf in the repository root.  Note that PDFs
# in the repository root are gitignored, as build artifacts.
#
# Requirements:
#   - Node.js >= 18 and npm (the MyST CLI is fetched with npx)
#   - A LaTeX installation with xelatex and latexmk (e.g. texlive)
#
# mystmd is pinned to 1.12.0 because mystmd >= 1.13 requires
# Node.js >= 22.
set -e
cd "$(dirname "$0")"
MYST_VERSION=1.12.0
npx -y mystmd@${MYST_VERSION} build sie-chapter.md --pdf
