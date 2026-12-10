# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Xu–Zhao Conjecture 1.3 on signs of trivariate Cauchy coefficients

## Original statement

    Let $\mathbf{k}=(k_1,\dots,k_d)$ be a nonempty composition with all $k_i\ge 1$. Define
    $$
    \operatorname{Li}_{\mathbf{k}}(x)=\sum_{m_1>\cdots>m_d>0}
      \frac{x^{m_1}}{m_1^{k_1}\cdots m_d^{k_d}},
    \qquad F_{\mathbf{k}}(x)=x^{-d}\operatorname{Li}_{\mathbf{k}}(x).
    $$
    Here $F_{\mathbf{k}}$ is obtained by removing the initial factor $x^d$ and taking the removable value at zero. It has a positive constant coefficient. For integers $\ell\ge 1$ and $j\ge 0$, set
    $$
    C_n^{j;\mathbf{k};\ell}=[x^n](1-x)^{-j}F_{\mathbf{k}}(x)^{-\ell}.
    $$
    When $k_1>1$, write $\zeta(\mathbf{k})=\operatorname{Li}_{\mathbf{k}}(1)$ for the convergent strict multiple zeta sum.
    
    For every such $\mathbf{k}$ and $\ell$, the conjecture asserts the following.
    
    1. $C_n^{0;\mathbf{k};\ell}<0$ for all sufficiently large $n$.
    2. For each fixed integer $j\ge 1$, $C_n^{j;\mathbf{k};\ell}>0$ for all sufficiently large $n$.
    3. If $k_1>1$, then for each fixed integer $j\ge 1$,
       $C_n^{j;\mathbf{k};\ell}>\binom{n+j-1}{n}/\zeta(\mathbf{k})^\ell$ for all sufficiently large $n$.
    
    The thresholds may depend on $\mathbf{k}$, $\ell$ and the fixed $j$ in each assertion.

## Source or original work

    Ce Xu and Jianqiang Zhao, Rational Approximations for Reciprocals of Multiple Zeta Values and Trivariate Cauchy Numbers, arXiv:2609.11072v1 (10 September 2026), DOI 10.48550/arXiv.2609.11072. §1.3, Conjecture 1.3 and equation (5), p. 4. The strict-index definition of the multiple polylogarithm is equation (4), p. 3.

## Definitions and assumptions

    The depth satisfies $d\ge 1$, the composition entries satisfy $k_i\ge 1$, and $\ell\ge 1$, $j\ge 0$, $n\ge 0$ are integers. The zeta comparison uses the admissibility condition $k_1>1$. The brackets $[x^n]$ denote ordinary power series coefficients.
