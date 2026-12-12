---
title: A Rotation Identity
---

(rotation-identity)=
# A Rotation Identity

Calculations on the SIE potential, e.g. the proof of
[](#theorem-sie-deflection), rotate the co-ordinate system by an
angle $\lambda$.
This page records an elementary identity for such rotations, as
used in [](#sie-approach-1) and [](#proof-sie-higher).

Let
```{math}
x = \theta_1\cos\lambda + \theta_2\sin\lambda
```
and
```{math}
y = -\theta_1\sin\lambda + \theta_2\cos\lambda
```
and
```{math}
R^2 = x^2 + y^2
```

(lem-rotation)=
::: {prf:lemma}
We claim that
```{math}
R^2\cos\lambda = \theta_1x+\theta_2y
```
:::

::: {prf:proof}
Expanding $x$ and $y$ in terms of $\theta_1$ and $\theta_2$,

```{math}
\begin{aligned}
\theta_1 x + \theta_2 y
&= \theta_1(\theta_1\cos\lambda + \theta_2\sin\lambda)
 + \theta_2(-\theta_1\sin\lambda + \theta_2\cos\lambda) \\
&= \theta_1^2\cos\lambda + \theta_1\theta_2\sin\lambda
 - \theta_1\theta_2\sin\lambda + \theta_2^2\cos\lambda \\
&= (\theta_1^2 + \theta_2^2)\cos\lambda.
\end{aligned}
```

It remains to identify $\theta_1^2 + \theta_2^2$ with $R^2$.
Using $\cos^2\lambda + \sin^2\lambda = 1$,

```{math}
\begin{aligned}
x^2 + y^2
&= (\theta_1\cos\lambda + \theta_2\sin\lambda)^2
 + (-\theta_1\sin\lambda + \theta_2\cos\lambda)^2 \\
&= \theta_1^2(\cos^2\lambda + \sin^2\lambda)
 + \theta_2^2(\sin^2\lambda + \cos^2\lambda) \\
&\quad + 2\theta_1\theta_2(\cos\lambda\sin\lambda - \sin\lambda\cos\lambda) \\
&= \theta_1^2 + \theta_2^2,
\end{aligned}
```

so $R^2 = \theta_1^2 + \theta_2^2$. Combining the two computations,

```{math}
\theta_1 x + \theta_2 y = (\theta_1^2 + \theta_2^2)\cos\lambda = R^2\cos\lambda,
```

as claimed.
:::
