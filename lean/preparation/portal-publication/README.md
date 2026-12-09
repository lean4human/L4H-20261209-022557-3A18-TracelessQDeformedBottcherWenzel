# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chruściński–Kimura–Ohno–Singal Conjecture 1 on the q-deformed Böttcher–Wenzel bound with at least one traceless matrix

## Original statement

    Conjecture 1 asserts that, for every dimension $n$ and every real $q>0$, all complex $n\times n$ matrices $A,B$ with $\operatorname{tr}(A)=0$ or $\operatorname{tr}(B)=0$ satisfy
    $$
    \|[A,B]_q\|_F^2\le (1+q^2)\|A\|_F^2\|B\|_F^2.
    $$
    It also asserts that $1+q^2$ is sharp. For each $n\ge 2$ and $q>0$, this means that there are nonzero matrices $A,B$ satisfying the same trace condition for which equality holds. Is this sharp bound valid?

## Source or original work

    Dariusz Chruściński, Gen Kimura, Hiromichi Ohno and Tanmay Singal, Bounding the Frobenius norm of a q-deformed commutator, arXiv:2202.11520v2, 18 March 2022. DOI 10.48550/arXiv.2202.11520. §3, Conjecture 1, p. 8. Equation (7) is on p. 4.

## Definitions and assumptions

    The q-deformed commutator is $[A,B]_q=AB-qBA$ and the squared Frobenius norm is $\|A\|_F^2=\sum_{i=1}^{n}\sum_{j=1}^{n}|a_{ij}|^2$. The bound ranges over all pairs, including zero matrices. The sharpness clause uses nonzero pairs because the norm ratio in Eq. (4) requires a nonzero denominator. For $n=1$ the trace condition forces one matrix to be zero. The empty matrix case included by the Lean dimension parameter gives the identity $0\le 0$.
