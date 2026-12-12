---
title: A Rotation Identity
---

(rotation-identity)=
# A Rotation Identity

In the proof of [](#theorem-sie-deflection) we rotate the
co-ordinate system by the angle $\lambda_L$ of the lens orientation.
This page records two elementary identities for the rotated
co-ordinates, which are used in the calculations of
[](#sie-approach-1) and [](#proof-sie-higher).

Let $(x',y')$ be the co-ordinates of the point $(x,y)$ in the
rotated frame, i.e.
```{math}
\begin{aligned}
    x' & = \cos{\lambda_L}\cdot x+\sin{\lambda_L}\cdot y \\
    y' & = -\sin{\lambda_L}\cdot x +\cos{\lambda_L}\cdot y
\end{aligned}
```
and recall the shorthand $R = \sqrt{x^2+y^2}$.

(lem-rotation)=
::: {prf:lemma}
We claim that
```{math}
R^2\cos\lambda_L = xx'+yy'
```
:::

::: {prf:proof}
Expanding $x'$ and $y'$ in terms of $x$ and $y$,

```{math}
\begin{aligned}
xx' + yy'
&= x(\cos{\lambda_L}\cdot x+\sin{\lambda_L}\cdot y)
 + y(-\sin{\lambda_L}\cdot x+\cos{\lambda_L}\cdot y) \\
&= x^2\cos\lambda_L + xy\sin\lambda_L
 - xy\sin\lambda_L + y^2\cos\lambda_L \\
&= (x^2 + y^2)\cos\lambda_L \\
&= R^2\cos\lambda_L,
\end{aligned}
```

as claimed.
:::

(rem-r-norm)=
::: {prf:remark} Norm preservation
The rotation preserves the norm of the position vector, that is,
```{math}
R^2 = x'^2 + y'^2.
```
:::

::: {prf:proof}
Using $\cos^2\lambda_L + \sin^2\lambda_L = 1$,

```{math}
\begin{aligned}
x'^2 + y'^2
&= (\cos{\lambda_L}\cdot x+\sin{\lambda_L}\cdot y)^2
 + (-\sin{\lambda_L}\cdot x+\cos{\lambda_L}\cdot y)^2 \\
&= x^2(\cos^2\lambda_L + \sin^2\lambda_L)
 + y^2(\sin^2\lambda_L + \cos^2\lambda_L) \\
&\quad + 2xy(\cos\lambda_L\sin\lambda_L - \sin\lambda_L\cos\lambda_L) \\
&= x^2 + y^2 = R^2.
\end{aligned}
```
:::
