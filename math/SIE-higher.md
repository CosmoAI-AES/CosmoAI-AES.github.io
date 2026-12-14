---
title: Proof for the SIE derivatives 
---

(proof-sie-higher)=
# Proof for the SIE derivatives 


In order to prove [](#theorem-sie-higher), we 
will need the following lemmata.

(lemma-derg)=
::: {prf:lemma}
If $g(\theta_1,\theta_2)$ has the form in [](#SIE_form), then the
derivatives can be written on the form
```{math}
\frac{\partial g(\theta_1,\theta_2)}{\partial \theta_1} = 
\frac{g_1(\theta_1,\theta_2)}{R^2R'}
\\
\frac{\partial g(\theta_1,\theta_2)}{\partial \theta_2} =
\frac{g_2(\theta_1,\theta_2)}{R^2R'}
```
where $g_1$ and $g_2$ have the form of [](#SIE_form).
:::

::: {prf:proof}
We differentiate term by term, so it suffices to show that
each term gives a derivative on the right form.
Each term is differentiated using the product rule.
Differentiating the factors $\theta_1^i$, $x^k$, and $y^k$ clearly
give monomials of form of [](#SIE_form), which can be multiplied
by $R^2R'$ to give the required form for the lemma.

The tricky part is the square root expressions of $R$ and $R'$,
where the chain rule gives a non-polynomial factor.
For instance,
```{math}
\frac{\partial R^p}{\partial \theta_1} =
   pR^{p-1} \frac{\partial R}{\partial \theta_1} =
   pR^{p-1} \frac{\theta_1}{R}.
```
However, multiplying the numerator and denominator by $RR'$ we can write
```{math}
\frac{\partial R^p}{\partial \theta_1} =
   \frac{p\theta_1R^pR'}{R^2R'},
```
as required.
The same can be done for $R'$ and for differentiation with
respect to $\theta_2$.
:::

::: {prf:lemma}
If $g(\theta_1,\theta_2)$ and $h(\theta_1,\theta_2)$ have the form in [](#SIE_form), 
then so has $f(\theta_1,\theta_2)=g(\theta_1,\theta_2)\cdot h(\theta_1,\theta_2)$.
:::

::: {prf:proof}
Since $g$ and $h$ are polynomials, so is their product.
:::

(lemma-R2Rp)=
::: {prf:lemma}
We have
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1} R^2R'
    = \frac{3R^2R'^2\theta_1 + R^2xyf'^2\theta_2}{R^2R'}
\end{aligned}
```
and
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_2} R^2R'
    = \frac{3R^2R'^2\theta_2 - R^2xyf'^2\theta_1}{R^2R'}
\end{aligned}
```
:::

::: {prf:proof}
By the chain rule,
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1} R^2R'
    & = 2RR'\frac{\theta_1}{R} 
    + R^2\frac{x}{R'}\frac{\partial x}{\partial \theta_1}
    + R^2\frac{f^2y}{R'}\frac{\partial y}{\partial \theta_1}
    \\&= 2R'\theta_1
    + \frac{R^2}{R'}(x\cos\lambda_L - f^2y\sin\lambda_L).
\end{aligned}
```
Using the identities of [](#lem-rotation), we get
```{math}
\begin{aligned}
    R^2(x\cos\lambda_L - f^2y\sin\lambda_L)
    &= x(\theta_1x+\theta_2y) - f^2y(\theta_2x-\theta_1y) \\
    &= \theta_1(x^2+f^2y^2) + \theta_2xy(1-f^2) \\
    &= \theta_1R'^2 + \theta_2xyf'^2,
\end{aligned}
```
and hence
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1} R^2R'
    & = 2R'\theta_1
    + \frac{\theta_1R'^2 + \theta_2xyf'^2}{R'} \\
    & = \frac{3R^2R'^2\theta_1 + R^2xyf'^2\theta_2}{R^2R'}.
\end{aligned}
```
The computation for $\theta_2$ is analogous, using
```{math}
\begin{aligned}
    R^2(x\sin\lambda_L + f^2y\cos\lambda_L)
    &= x(\theta_2x-\theta_1y) + f^2y(\theta_1x+\theta_2y) \\
    &= \theta_2R'^2 - \theta_1xyf'^2,
\end{aligned}
```
which gives
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_2} R^2R'
    & = 2R'\theta_2
    + \frac{\theta_2R'^2 - \theta_1xyf'^2}{R'} \\
    & = \frac{3R^2R'^2\theta_2 - R^2xyf'^2\theta_1}{R^2R'}.
\end{aligned}
```
:::

::: {prf:proof} of [](#theorem-sie-higher)
The proof is by mathematical induction on $i$ and $j$.
The base case follows from [](#theorem-sie-second) as discussed
above.

If $i>0$, we assume that it holds for $i-1$ and differentiate with
respect to $\theta_1$.
If $i=0$, we assume that it holds for $j-1$ and differentiate with
respect to $\theta_2$.

We write
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1}
    \frac{g(\theta_1,\theta_2)}{(R^2R')^t}
    & = \frac{\frac{\partial}{\partial \theta_1}g(\theta_1,\theta_2)(R^2R')^{t}
             - t(R^2R')^{t-1} \big(\frac{\partial}{\partial \theta_1} R^2R'\big)g(\theta_1,\theta_2)}
         {(R^2R')^{2t}}
    \\ & = \frac{\frac{\partial}{\partial \theta_1}g(\theta_1,\theta_2)(R^2R')^{2}
             - t\big(3R^2R'^2\theta_1 + R^2xyf'^2\theta_2\big)g(\theta_1,\theta_2)}
         {(R^2R')^{t+2}}
\end{aligned}
```
Using the notation of [](#lemma-derg), we get
```{math}
\begin{aligned}
    \frac{\partial}{\partial \theta_1}
    \frac{g(\theta_1,\theta_2)}{(R^2R')^t}
    & = \frac{g_1(\theta_1,\theta_2)(R^2R')
             - t\big(3R^2R'^2\theta_1 + R^2xyf'^2\theta_2\big)g(\theta_1,\theta_2)}
         {(R^2R')^{t+2}}
\end{aligned}
```
Now each term of the numerator has the required form because it is a product 
of polynomials of the required form.
The denominator is also as required with the exponent increased by two.

The derivative with respect to $\theta_2$ can be shown in the same way.
:::

