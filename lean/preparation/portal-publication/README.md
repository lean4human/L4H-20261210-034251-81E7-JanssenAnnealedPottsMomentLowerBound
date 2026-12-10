# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Janssen’s moment lower bound for the annealed Potts critical parameter

## Original statement

    For the annealed Potts model at zero external field, let $q>2$ be real and let $f$ be a probability density of positive vertex weights. For an integer $0\leq n\leq 4$ and $t\geq 0$, define
    $$
    \mu_n=\int_0^\infty w^n f(w)\,dw,\qquad
    F_0(t)=\frac{1}{\mu_1}\int_0^\infty
    w\,\frac{e^{tw}-1}{e^{tw}+q-1}\,f(w)\,dw,
    $$
    $$
    K(t)=\frac{1}{\mu_1}\int_0^\infty
    \log\!\left(\frac{e^{tw}+q-1}{q}\right)f(w)\,dw
    -\frac{q-1}{2q}\,t F_0(t)-\frac{t}{q}.
    $$
    Assume the curvature condition below and let $t_c$ be the unique positive zero of $K$. Does every such $q$ and $f$ satisfy the lower inequality in Eq. (86)?
    $$
    2\frac{\mu_3}{\mu_4}\log(q-1)<t_c.
    $$

## Source or original work

    A. J. E. M. Janssen, Analysis of quantities determining the critical inverse temperature in the annealed Potts model with Pareto vertex weights, arXiv:2508.21409v3 (14 July 2026). §6, p. 17, the left inequality of Eq. (86) in the paragraph beginning “In fact, a limited numerical exploration,” and the moments in Eq. (87). See §1, pp. 2–3, Eqs. (1) and (6) and the accompanying curvature and positive-root conditions.

## Definitions and assumptions

    Extend $f$ to $\mathbb{R}$ by zero for $w\leq 0$. The extension is Lebesgue integrable and nonnegative, has mass $1$, and $w\mapsto w^4 f(w)$ is integrable. The curvature condition requires an $s>0$ with $F_0''(t)>0$ for $0<t<s$ and $F_0''(t)<0$ for $t>s$. Assume that $K(t)=0$ has exactly one solution with $t>0$.
