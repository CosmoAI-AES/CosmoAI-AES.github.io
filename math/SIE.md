---
title: The SIE Lens
---

(math-sie)=
# SIE (Singular isothermal ellipsoid)

For SIS it is possible to find high order derivatives by brute force
computer algebra.  For SIE, this approach is prohibitively expensive,
and a tailor-made algorithm is required.
We will show the first and second order derivatives explicitly.
At the second order, the inverse trigonometric functions disappear,
and the problem becomes simpler, at least in some sense.

The lens potential of SIE is given as (see [](#sie)):
```{math}
\begin{aligned}
\begin{split}
  \psi^R_\textrm{SIE}(\theta_E,f,\lambda_L;\theta,\phi) & =
  \theta_E\sqrt{\frac{f}{1-f^2}}\theta
  \\
  & \cdot \Bigg([\sin(\phi-\lambda_L)]\cdot\sin^{-1}\left(\sqrt{1-f^2}\cdot \sin{(\phi-\lambda_L)}\right)
  \\&
  +[\cos(\phi-\lambda_L)]\cdot\sinh^{-1}\left(\frac{\sqrt{1-f^2}}{f}\cos(\phi-\lambda_L)\right)\Bigg).
\end{split}
\end{aligned}
```
where $(\theta,\phi)$ are the polar coordinates of the angular
point $(\theta_1,\theta_2)$,
whereas $\lambda_L$ is the orientation of the ellipse.
That is, the rotated $x$-axis is at an angle $\lambda_L$ from the $\theta_1$-axis,
counter-clockwise.
Thus $\lambda_L$ is constant across the image.
In the following, we write
$f' =\sqrt{1-f^2}$ as a shorthand.

(theorem-sie-deflection)=
::: {prf:theorem} Derivative of SIE
For the SIE lens at orientation $\lambda_L$, we have
```{math}
\begin{aligned}
  \frac{\partial}{\partial \theta_1}\psi^{\mathrm{R}}(\theta_1,\theta_2) =
  \theta_E\frac{\sqrt{f}}{f'}\cdot
  & \bigg(
    \cos\lambda_L\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{\theta_1\cos\lambda_L+\theta_2\sin\lambda_L}{R}\right)
    \\& -\sin\lambda_L\cdot\sin^{-1}\left(f'\cdot\frac{-\theta_1\sin\lambda_L+\theta_2\cos\lambda_L}{R}\right)
  \bigg)
\end{aligned}
```
and
```{math}
\begin{aligned}
  \frac{\partial}{\partial \theta_2}\psi^{\mathrm{R}}(\theta_1,\theta_2) =
  \theta_E\frac{\sqrt{f}}{f'}\cdot
  &\bigg(
    \sin\lambda_L\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{\theta_1\cos\lambda_L+\theta_2\sin\lambda_L}{R}\right)
  \\&
    +\cos\lambda_L\cdot\sin^{-1}\left(f'\cdot\frac{-\theta_1\sin\lambda_L+\theta_2\cos\lambda_L}{R}\right) 
  \bigg)
\end{aligned}
```
:::

See [](#sie-deflection).

## The second order derivative

When we proved [](#theorem-sie-deflection), we rotated the co-ordinate by
an angle $\lambda_L$, and this rotated frame remains important.
Given a point $(\theta_1,\theta_2)$, we write $(x,y)$ for the co-ordinates in the rotated
frame, i.e.
```{math}
\begin{aligned}
    x & = \cos{\lambda_L}\cdot \theta_1+\sin{\lambda_L}\cdot \theta_2 \\
    y & = -\sin{\lambda_L}\cdot \theta_1 +\cos{\lambda_L}\cdot \theta_2 
\end{aligned}
```
We also define the following shorthands:
```{math}
\begin{aligned}
    R & =\sqrt{\theta_1^2+\theta_2^2} \\
    R'&  = \sqrt{x^2+f^2y^2}
\end{aligned}
```
Elementary identities for the rotated frame are given in
[](#rotation-identity).
We will need the following lemma.

(lem-rprime)=
::: {prf:lemma}
```{math}
    R' = \sqrt{x^2+f^2y^2}
    =\sqrt{f^2R^2+f'^2x^2}=\sqrt{R^2-f'^2y^2}
```
:::

::: {prf:proof}
Since $(x,y)$ is a rotation of $(\theta_1,\theta_2)$, the vector norms
are equal, and thus
$$R^2 = \theta_1^2 + \theta_2^2 = x^2 + y^2.$$

It follows that
$$ f^2R^2 + f'^2x^2 = f^2x^2 + f^2y^2 + x^2 - f^2x^2 
                 = x^2 + f^2y^2,$$
which proves the middle equality.
Similarly,
$$ R^2 - f'^2y^2 = x^2 + y^2 - y^2 + f^2y^2 
                 = x^2 + f^2y^2,$$
which proves the last equality.


:::


Now we can formulate the second derivatives, as follows.

(theorem-sie-second)=
::: {prf:theorem}
The second derivatives of SIE are given as
```{math}
\begin{aligned}
    \partial_1^2\psi^{\mathrm{R}}(\theta_1,\theta_2)
    & = \theta_E\sqrt{f}\cdot\frac{\theta_2^2}{R^2R'}
    \\
    \partial_1\partial_2\psi^{\mathrm{R}}(\theta_1,\theta_2)
    & = \theta_E\sqrt{f}\cdot\frac{-\theta_1\theta_2}{R^2R'}
    \\
    \partial^2_2\psi^{\mathrm{R}}(\theta_1,\theta_2)
    &= \theta_E\sqrt{f}\cdot\frac{\theta_1^2}{R^2R'}
\end{aligned}
```
:::

::: {prf:proof}
We start by finding $\partial_1^2\psi^{\mathrm{R}}(\theta_1,\theta_2)$.
Rewriting the first derivative using the rotated co-ordinates $(x,y)$, we have
```{math}
\begin{aligned}
  \frac{\partial}{\partial \theta_1}\psi^{\mathrm{R}}(\theta_1,\theta_2) = 
  \theta_E\frac{\sqrt{f}}{f'}\cdot
  & \bigg(
    \cos\lambda_L\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    \\& -\sin\lambda_L\cdot\sin^{-1}\left(f'\cdot\frac{y}{R}\right)
  \bigg)
\end{aligned}
```
Differentiating, we have
```{math}
:label: sie-diff-x2
\begin{aligned}
  \frac{\partial^2}{\partial \theta_1^2}\psi^{\mathrm{R}}(\theta_1,\theta_2) = 
  \theta_E\frac{\sqrt{f}}{f'}\cdot
  & \bigg(
    \cos\lambda_L\cdot\frac{\partial}{\partial \theta_1}
    \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    \\& -\sin\lambda_L\cdot\frac{\partial}{\partial \theta_1}\sin^{-1}\left(f'\cdot\frac{y}{R}\right)
  \bigg)
\end{aligned}
```
Let's differentiate one term at a time.
For the $\sinh^{-1}$ term (using [](#der-sinh), we have
```{math}
    \frac{\partial}{\partial \theta_1}
    \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right) =
    \frac1{\sqrt{1 + \left(\frac{f'}{f}\cdot\frac{x}{R}\right)^2}}\cdot
    \frac{f'}{f}\cdot\frac{\partial}{\partial \theta_1}\frac{x}{R}
```
Expanding and rearranging, we have
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1}
    \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    &=
    f'\cdot
    \frac1{\sqrt{f^2 + f'^2\frac{x^2}{R^2}}}\cdot
    \frac{\frac{\partial x}{\partial \theta_1}R - x \frac{\partial R}{\partial \theta_1}}{R^2}
    \\&=
    f'\cdot
    \frac1{\sqrt{f^2 + f'^2\frac{x^2}{R^2}}}\cdot
    \frac{\cos\lambda_L\cdot R - x \frac{\theta_1}{R}}{R^2}
\end{aligned}
```
Similarly, the $\sin^{-1}$ term (using [](#der-sin) gives,
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1}
    \sin^{-1}\left(f'\cdot\frac{y}{R}\right)
    &=
    \frac1{\sqrt{1 - \left(f'\cdot\frac{y}{R}\right)^2}}\cdot
    f'\cdot\frac{\partial}{\partial \theta_1}\frac{y}{R}
    \\ &=
    f'\cdot
    \frac1{\sqrt{1 - f'^2\cdot\frac{y^2}{R^2}}}\cdot
    \frac{-\sin\lambda_L\cdot R - y \frac{\theta_1}{R}}{R^2}
\end{aligned}
```
Combining the two terms into [](#sie-diff-x2), we have 
```{math}
\begin{aligned}
  \frac{\partial^2}{\partial \theta_1^2}\psi^{\mathrm{R}}(\theta_1,\theta_2) = 
  \theta_E\sqrt{f}\cdot
  & \bigg(
    \cos\lambda_L\cdot
    \frac1{\sqrt{f^2 + f'^2\frac{x^2}{R^2}}}\cdot
    \frac{\cos\lambda_L\cdot R - x \frac{\theta_1}{R}}{R^2}
    \\&+
    \sin\lambda_L\cdot
    \frac1{\sqrt{1 - f'^2\cdot\frac{y^2}{R^2}}}\cdot
    \frac{\sin\lambda_L\cdot R + y \frac{\theta_1}{R}}{R^2}
  \bigg)
\end{aligned}
```
Rearranging, we get
```{math}
\begin{aligned}
  \frac{\partial^2}{\partial \theta_1^2}\psi^{\mathrm{R}}(\theta_1,\theta_2) = 
  \theta_E\sqrt{f}\cdot
  & \bigg(
    \frac{\cos^2\lambda_L}{\sqrt{f^2R^2 + f'^2x^2}}
    -
    \frac{\cos\lambda_L}{\sqrt{f^2R^2 + f'^2x^2}}\cdot
    x \frac{\theta_1}{R^2}
    \\&+
    \frac{\sin^2\lambda_L}{\sqrt{R^2 - f'^2 y^2}}
    +
    \frac{\sin\lambda_L}{\sqrt{R^2 - f'^2 y^2}}\cdot
    y \frac{\theta_1}{R^2}
  \bigg)
\end{aligned}
```
According to [](#lem-rprime), the square roots in the denominators
are all equal to $R'$.  Furthermore, $\cos^2\lambda_L+\sin^2\lambda_L=1$, hence
```{math}
\begin{aligned}
  \frac{\partial^2}{\partial \theta_1^2}\psi^{\mathrm{R}}(\theta_1,\theta_2) = 
  \theta_E\sqrt{f}\cdot
  & \bigg(
    \frac{1}{R'}
    +
    \frac{\sin\lambda_L\cdot y-\cos\lambda_L\cdot x}{R'}
    \cdot
    \frac{\theta_1}{R^2}
  \bigg)
\end{aligned}
```
Now 
$$\sin\lambda_L\cdot y-\cos\lambda_L\cdot x = -\theta_1$$ 
because it is the inverse rotation by $\lambda_L$, 
Thus we get
```{math}
\begin{aligned}
  \frac{\partial^2}{\partial \theta_1^2}\psi^{\mathrm{R}}(\theta_1,\theta_2) 
  = \theta_E\sqrt{f}\cdot \frac{R^2 - \theta_1^2}{R'R^2}
  = \theta_E\sqrt{f}\cdot \frac{\theta_2^2}{R'R^2}
\end{aligned}
```
q.e.d.
The other two cases can be proved analogously.

:::

## Higher-order derivatives

To find higher order derivatives we use the 2nd order derivatives
as a starting point.
We see that all these derivatives have the form
```{math}
 \theta_E\sqrt{f}\cdot\frac{g(\theta_1,\theta_2)}{R^2R'}
```
where $g(\theta_1,\theta_2)$ is a monomial in the co-ordinates
$(\theta_1,\theta_2)$ and $(x,y)$.

The following generalisation of this observation is proved under
[](#proof-sie-higher).

(theorem-sie-higher)=
::: {prf:theorem}
For all $i,j\ge0$ and $i+j>1$, we have
```{math}
  \frac{\partial^{i+j}}{\partial \theta_1^i\partial \theta_2^j}\psi^{\mathrm{R}}(\theta_1,\theta_2) 
  = \theta_E\sqrt{f}\cdot\frac{g(\theta_1,\theta_2)}{(R^2R')^{2(i+j)-3}}
```
for some function $g(\theta_1,\theta_2)$ of the polynomial form
```{math}
:label: SIE_form
    g(\theta_1,\theta_2)
    = \sum C\theta_1^k\theta_2^lx^my^nf^pf'^qR^rR'^s
```
with non-negative exponents $k,l,m,n,p,q,r,s$.
:::

Having this carefully described form of each derivative helps speeding
up the computer implementation.
While computer algebra is computationally expensive in the general
case, the transformation from $g()$ to its derivative is comparatively
fast, and only a very few possible simplifications have to be considered.
The implementation is documented under [](#tech-sie-new).

## Historical notes

Several attempts were made to devise a computationally viable
differentiation strategy.
CosmoSim v3.2 used `sympy` for differentiation at canonical orientation
combined with the chain rule to map the result into the global co-ordinate
frame.  This worked up to order 5, and is documented under [](#tech-sie).

The approach outlined above is computationally more efficient.

::: {note} Implementation of SIE
The documentation of the SIE lens is still under construction.
See 
+ [](#tech-sie)
+ [](#sie-roulette)
:::
