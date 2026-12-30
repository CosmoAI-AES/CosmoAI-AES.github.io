---
jupytext:
  cell_metadata_filter: -all
  formats: md:myst,ipynb
  text_representation:
    extension: .md
    format_name: myst
    format_version: 0.13
kernelspec:
  name: python3
  display_name: Python 3 (ipykernel)
  language: python
---

# CosmoSim Demo II Annotation

CosmoSim can add several annotations to generated images.
This tutorial will show the ones available as of v3.0.0.

## Preparation

We use the same basic setup and lens configuration as we used
in [](./Demo01.ipynb).  The following code is copied therefrom and trimmed.

```{code-cell} ipython3
import pandas as pd
import matplotlib.pyplot as plt
import numpy as np
from PIL import Image

import tomllib as tl

from CosmoSim.datagen import SimImage
import CosmoSim.Image as csimg
from CosmoSim import Parameters

with open( "Demo01.toml", 'rb') as f:
            toml = tl.load(f)

param = Parameters( toml )
imsim = SimImage( param, verbose=0 )
im = imsim.getImage()
csimg.imshow( im,  "Initial configuration" )
```

## Annotation

The cosmological annotations is retrieved with the `getAnnotated()` method.

```{code-cell} ipython3
im = imsim.getAnnotated()
csimg.imshow( im,  "Annotated image" )
```

The critical curve is drawn in dark yellow (RGB 128, 128, 64) and the
convergence ring in blue.  The red point is the centre of light.  In
machine learning we would translate the image to centre it on the
centre of image.  All the annotation colours are configurable,
as shown below.
We can also get the exact co-ordinates of this centre.

```{code-cell} ipython3
print( "Centre point", imsim.centrepoint )
```

We can add an axis cross, which is useful to see the location of the origin,
and hence also of the lens.

```{code-cell} ipython3
csimg.drawAxes( im )
csimg.imshow( im, "With axis cross" )
```

Note that the convergence ring passes through the centre of the lens, as
it always should.

## Fine-tuning the annotations

We can select which annotations to include, and also choose their colour.

```{code-cell} ipython3
im = imsim.getAnnotated(critical=(255,0,0),centrePoint=None,xiOffset=None,convergenceRing=(0,255,0))
csimg.imshow( im,  "Annotated image" )
```

Each annotation has an argument which can be assigned an RGB colour or `None`.

We can also mark the actual source position, like this, with the centre of light in green and the actual source position in red.

```{code-cell} ipython3
im = imsim.getAnnotated(critical=(255,0,0),centrePoint=(0,255,0),xiOffset=None,convergenceRing=None,actualPosition=(0,0,255))
csimg.imshow( im,  "Annotated image" )
```

## The source

The unlensed source can be displayed as follows.

```{code-cell} ipython3
im = imsim.getActualImage()
csimg.drawAxes( im )
plt.imshow( im, cmap='gray')
plt.title( "The source w/o lensing" )
plt.axis("off")
```

We barely see the tiny source which sits on the $x$-axis.
We could remove the axis cross to see it better.

The source image can be annotated with the caustics.
The caustics live in the source plane, so this is where they belong,
and they are drawn on the source image through the generic
`causticCurves` machinery, using the same mask-and-overlay mechanism
as the critical curve on the distorted image.
The curve is anti-aliased, and degenerate point caustics,
such as the point caustic of the SIS, are marked as a single pixel.
The colour is given as a (B, G, R) tuple in the OpenCV convention.

```{code-cell} ipython3
im = imsim.getActualImage( caustics=(0,0,255) )
csimg.drawAxes( im )
plt.imshow( im )
plt.title( "The source with caustics in red" )
plt.axis("off")
```

The caustic of the SIE lens is a tilted astroid, reflecting the
ellipticity and orientation of the lens.

## Cropping

Generally, we use an oversized image for calculation, and then crop it down
to a manageable size.

```{code-cell} ipython3
print( "Prior shape", im.shape )
im = csimg.crop( im )
print( "Posterior shape", im.shape )
csimg.imshow( im, "Cropped image" )
```

The default cropsize is 256, but in the batch process, the sizes are read
from `simulator.imagesize` and `simulator.cropsize`.  We could give it as
an argument to `crop()` too.

```{code-cell} ipython3
im = csimg.crop( im, 128 )
plt.imshow( im, cmap='gray')
plt.title( "Much cropped image" )
plt.axis("off")
```

## Closure

Annotation of both images is now available.
The distorted image can be annotated with the critical curve,
the centre of light, the convergence ring, and the actual source
position, and the source image with the caustics.
The colour of each annotation is configurable, as shown above.

```{code-cell} ipython3

```
