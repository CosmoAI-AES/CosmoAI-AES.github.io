---
title: Legacy Notes for the SIE Lens
---

::: {warning}
This page is a legacy note and uses deprecated notation.
The global frame is written $(x,y)$ and the lens frame $(x',y')$,
with $\theta$ for the lens orientation and $C_0$ for the
normalisation constant; in the current notation these are
$(\theta_1,\theta_2)$, $(x,y)$, $\lambda_L$, and $\theta_E$
respectively (see [](#math-sie)).
:::

## In Polar Co-ordinates

$$
\begin{aligned}
  \frac{\partial\psi^{\mathrm{R}}}{\partial x} &=
  C_0\frac{\sqrt{f}}{f'}\cdot
    \bigg(
    \cos\theta\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot(\cos\phi\cos\theta+\sin\phi\sin\theta)\right)
    \\&
    -\sin\theta\cdot\sin^{-1}\left(f'\cdot(-\cos\phi\sin\theta+\sin\phi\cos\theta)\bigg) 
    \right)
    \\
  \frac{\partial\psi^{\mathrm{R}}}{\partial y} &=
  C_0\frac{\sqrt{f}}{f'}\cdot
    \bigg(
    \sin\theta\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot(\cos\phi\cos\theta+\sin\phi\sin\theta)\right)
    \\&+\cos\theta\cdot\sin^{-1}\left(f'\cdot(-\cos\phi\sin\theta+\sin\phi\cos\theta)\bigg) 
    \right)
\end{aligned}
$$

Since these expression are constant in $R$, we can write
$$
\begin{aligned}
  \frac{\partial f}{\partial x} &=
    - \big(\frac{\sin\phi}{R}\big)\frac{\partial f}{\partial\phi}
    \\
  \frac{\partial f}{\partial y} &=
    \big(\frac{\cos\phi}{R}\big)\frac{\partial f}{\partial\phi}
\end{aligned}
$$
where $f=\psi_x,\psi_y$.

## Amplitudes for arbitrary orientation

The deflection is given as the vector $\nabla\psi^{\mathrm{R}}$,
in a Cartesian co-ordinate system with axes aligned with the
axes of the lens.  We call this the lens frame.
We are interested in the deflection vector $\vec{\alpha}(x,y)$ in
a global frame, which shares the origin with the lens frame,
but is rotated clockwise by an angle $\theta$.
In other words, the lens is oriented at an angle $\theta$
(counterclockwise) in the global frame.

We will let $(x,y)$ denote the point in the global frame, and
$(x',y')$ the same point in the lens frame.  Hence
\begin{align}
   \begin{bmatrix} x' \\ y' \end{bmatrix}
   &=
   \begin{bmatrix}
     \cos\theta & \sin\theta \\
     -\sin\theta & \cos\theta 
   \end{bmatrix}
   \cdot
   \begin{bmatrix} x \\ y \end{bmatrix}
\end{align}
In other words, the $(x,y)$ coordinates are rotated clockwise.
Similarly the deflection is given as $\nabla\psi^{\mathrm{R}}(x',y')$ in
the lens frame, and $\vec{\alpha}(x,y)$ in the global frame.
Thus, $\nabla\psi^{\mathrm{R}}$ has to be rotated counterclockwise, as
\begin{align}
   \vec{\alpha}(x,y)
   &=
   \begin{bmatrix}
     \cos\theta & -\sin\theta \\
     \sin\theta & \cos\theta 
   \end{bmatrix}
   \cdot
   \nabla\psi^{\mathrm{R}}(x',y')
\end{align}
This gives
\begin{align}
  \vec{\alpha}(x,y) = 
  C_0\frac{\sqrt{f}}{f'}\cdot
  \begin{bmatrix}
    \cos\theta\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x\cos\theta+y\sin\theta}{R}\right)
    -\sin\theta\cdot\sin^{-1}\left(f'\cdot\frac{-x\sin\theta+y\cos\theta}{R}\right) 
    \\
    \sin\theta\cdot\sinh^{-1}\left(\frac{f'}{f}\cdot\frac{x\cos\theta+y\sin\theta}{R}\right)
    +\cos\theta\cdot\sin^{-1}\left(f'\cdot\frac{-x\sin\theta+y\cos\theta}{R}\right) 
  \end{bmatrix}
\end{align}


