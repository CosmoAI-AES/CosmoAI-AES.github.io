---
title: Proof of the SIE Deflection
usemathjax: true
---

(sie-deflection)=
# Proof of the SIE Deflection

The following theorem was stated in [](#math-sie).
Here we will give a proof.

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

To prove this, we will first differentiate a lens at a canonical
orientation, where $\lambda_L=0$.
Afterwards, we will solve the general case by rotating the co-ordinate frame.
Thus, we start with the following lemma.

::: {prf:lemma}
For the SIE lens at canonical orientation ($\lambda_L=0$), we have
\begin{equation}
  \frac{\partial}{\partial x}\psi^{\mathrm{R}}(x,y) = 
  \theta_E\frac{\sqrt{f}}{f'}
    \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
\end{equation}
and
\begin{equation}
  \frac{\partial}{\partial y}\psi^{\mathrm{R}}(x,y) = 
  \theta_E\frac{\sqrt{f}}{f'}
    \sin^{-1}\left(f'\cdot\frac{y}{R}\right) 
\end{equation}
:::

With $\lambda_L=0$, the lens potential $\psi^{\mathrm{R}}$ becomes
\begin{equation}
  \psi^{\mathrm{R}}(\theta,\phi) =
  \theta_E\cdot \frac{\sqrt{f}}{f'}\cdot \theta\cdot\left[ \sin\phi\sin^{-1}(f'\cdot\sin\phi) + \cos\phi\sinh^{-1}\left(\frac{f'}{f}\cdot\cos\phi\right)\right] 
\end{equation}
In Cartesian coordinates, we get
\begin{equation}
   \psi^{\mathrm{R}}(x,y) = \theta_E\cdot \frac{\sqrt{f}}{f'}\cdot\left[ 
    y\sin^{-1}\left(f'\cdot\frac{y}{R}\right) 
    + x\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    \right] 
\end{equation}
where 
\begin{equation}
  R=\sqrt{x^2+y^2}
\end{equation}

The deflection is given by the gradient $\nabla\psi^{\mathrm{R}}$.
We need the following basic rules.
```{math}
:label: der-sinh
  \frac{d}{dx}\sinh^{-1} x = \frac{1}{\sqrt{1+x^2}}
```
```{math}
:label: der-sin
  \frac{d}{dx}\sin^{-1} x  = \frac{1}{\sqrt{1-x^2}}
```

We will prove the derivative with respect to $x$.
The derivative with respect to $y$ is analogous.

::: {prf:proof} Differentiation with respect to $x$
Firstly, we differentiate the $\sin^{-1}$-term
$$
\begin{aligned}
\begin{split}
  t_1 = \frac{\partial}{\partial x}
    y\sin^{-1}\left(f'\cdot\frac{y}{R}\right) 
    &= \frac{y}{\sqrt{1 - (f'\frac{y}{R})^2}}(f'y)
    \frac{\partial}{\partial x}\frac{1}{R}
    \\\\&
    = \frac{y}{\sqrt{1 - (f'\frac{y}{R})^2}}(f'y)
    \frac{-1}{R^2}
    \frac{\partial R}{\partial x}
    \\\\&
    = \frac{y}{\sqrt{1 - (f'\frac{y}{R})^2}}(f'y)
    \frac{-1}{R^2}
    \frac{x}{R}
    \\\\&
    = -\frac{f'xy^2}{\sqrt{1 - (f'\frac{y}{R})^2}}
    \frac{1}{R^3}
    \\\\&
    = -\frac{f'xy^2}{R^3}\cdot
    \frac{1}{\sqrt{1 - (f'\frac{y}{R})^2}}
\end{split}
\end{aligned}
$$
Secondly, we differentiate the $\sinh^{-1}$-term
$$
\begin{aligned}
\begin{split}
  \frac{\partial}{\partial x}
     x\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    &= \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    + \frac{x}{\sqrt{1 + (\frac{f'}{f}\frac{x}{R})^2}}\frac{f'}{f}
     \cdot \frac{\partial}{\partial x}\frac{x}{R}
    \\&
    = \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right) + t_2
\end{split}
\end{aligned}
$$
where 
$$
\begin{aligned}
\begin{split}
    t_2 &= \frac{x}{\sqrt{1 + (\frac{f'}{f}\frac{x}{R})^2}}\frac{f'}{f}
     \cdot \frac{\partial}{\partial x}\frac{x}{R}
    \\&
    = \frac{x}{\sqrt{1 + (\frac{f'}{f}\frac{x}{R})^2}}\frac{f'}{f}
     \cdot \left[ \frac{1}{R} - x\frac{1}{R^2}\frac{x}{R} \right] 
    \\&
    = \frac{x}{\sqrt{1 + (\frac{f'}{f}\frac{x}{R})^2}}\frac{f'}{f}
     \cdot \frac{x^2+y^2 - x^2}{R^3}
    \\&
    = \frac{f'}{f}\cdot\frac{xy^2}{\sqrt{1 + (\frac{f'}{f}\frac{x}{R})^2}}
     \cdot \frac{1}{R^3}
    \\&
    = \frac{f'xy^2}{R^3} \cdot \frac{1}{\sqrt{f^2 + (f'\frac{x}{R})^2}}
\end{split}
\end{aligned}
$$
The partial derivative of the lens potential is then
\begin{equation}
  \frac{\partial}{\partial x}\psi^{\mathrm{R}}(x,y) = 
  \theta_E\frac{\sqrt{f}}{f'}\cdot\left[ 
    \sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    + t_1 + t_2
    \right]
\end{equation}
We can prove that $t_1+t_2=0$.
\begin{equation}
    t_1 + t_2
    = \frac{f'xy^2}{R^3} \cdot \left[ \frac{1}{\sqrt{f^2 + (f'\frac{x}{R})^2}}
    - \frac{1}{\sqrt{1 - (f'\frac{y}{R})^2}} \right]
\end{equation}
It suffices to prove that $T=0$ where
\begin{equation}
    T =  \frac{1}{\sqrt{f^2 + (f'\frac{x}{R})^2}}
    - \frac{1}{\sqrt{1 - (f'\frac{y}{R})^2}} 
\end{equation}
We have
\begin{equation}
    T =  \frac{R}{\sqrt{f^2R^2 + (1-f^2)x^2}}
    - \frac{R}{\sqrt{R^2 - (1-f^2)y^2}} 
\end{equation}
Using the fact that $R^2=x^2+y^2$ we get
\begin{equation}
    T =
      \frac{R}{\sqrt{f^2y^2+x^2}}
    - \frac{R}{\sqrt{x^2 + f^2y^2}} = 0,
\end{equation}
as required.
:::


::: {prf:proof} Proof of the theorem

The deflection is given as the vector $\nabla\psi^{\mathrm{R}}$,
in a Cartesian co-ordinate system with axes aligned with the
axes of the lens.  We call this the lens frame.
We are interested in the deflection vector $\vec{\alpha}(\theta_1,\theta_2)$ in
a global frame, which shares the origin with the lens frame,
but is rotated clockwise by an angle $\lambda_L$.
In other words, the lens is oriented at an angle $\lambda_L$
(counterclockwise) in the global frame.

We will let $(\theta_1,\theta_2)$ denote the point in the global frame, and
$(x,y)$ the same point in the lens frame.  Hence
```{math}
\begin{aligned}
   \begin{bmatrix} x \\ y \end{bmatrix}
   &=
   \begin{bmatrix}
     \cos\lambda_L & \sin\lambda_L \\
     -\sin\lambda_L & \cos\lambda_L 
   \end{bmatrix}
   \cdot
   \begin{bmatrix} \theta_1 \\ \theta_2 \end{bmatrix}
\end{aligned}
```
In other words, the $(x,y)$ co-ordinates are the global co-ordinates
rotated clockwise.
Similarly the deflection is given as $\nabla\psi^{\mathrm{R}}(x,y)$ in
the lens frame, and $\vec{\alpha}(\theta_1,\theta_2)$ in the global frame.
Thus, $\nabla\psi^{\mathrm{R}}$ has to be rotated counterclockwise, as
```{math}
\begin{aligned}
   \vec{\alpha}(\theta_1,\theta_2)
   &=
   \begin{bmatrix}
     \cos\lambda_L & -\sin\lambda_L \\
     \sin\lambda_L & \cos\lambda_L 
   \end{bmatrix}
   \cdot
   \nabla\psi^{\mathrm{R}}(x,y)
\end{aligned}
```
This gives
```{math}
\begin{aligned}
  \vec{\alpha}(\theta_1,\theta_2) = 
  \theta_E\frac{\sqrt{f}}{f'}\cdot
  \begin{bmatrix}
    \cos\lambda_L\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    -\sin\lambda_L\cdot\sin^{-1}\left(f'\cdot\frac{y}{R}\right) 
    \\
    \sin\lambda_L\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x}{R}\right)
    +\cos\lambda_L\cdot\sin^{-1}\left(f'\cdot\frac{y}{R}\right) 
  \end{bmatrix}
\end{aligned}
```
Substituting for $(x,y)$ gives the theorem.

:::
