# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s next-prime coefficient zero in OEIS A391810, Comment (C.11)

## Original statement

    For integers \(n\ge1\) and \(k\ge0\), define the signed Laurent coefficient at zero by
    \[S_n(x)=\sum_{j\in\mathbb Z}x^j(1-x^j)^{n+j},\qquad T(n,k)=[x^{-k}]S_n(x).\]
    Row \(n\) consists of the entries with \(0\le k\le B_n\), where \(B_n=\left\lfloor\frac{n+1}{2}\right\rfloor^2\). For each \(n\ge5\), let \(q\) be the next prime after \(n\), so that \(q\) is prime, \(q>n\), and no prime \(p\) satisfies \(n<p<q\). Does \(T(n,q)=0\) hold for every such \(n\) and \(q\)?

## Source or original work

    Paul D. Hanna added Comment (C.11) in revision 22 of OEIS A391810 on 22 December 2025. The source text is in revision 39. Its first-zero clause additionally asks whether \(T(n,k)\ne0\) for every \(0\le k<q\). Ma and Zhang’s version 4 note keeps that clause open and proves the zero clause in Corollary 4.

## Definitions and assumptions

    Work in \(\mathbb Q((x))\) with field inverses for negative integer powers. The \(j=0\) term is zero. The least exponent is \(j\) for \(j>0\) and \(h(h-n-1)\) for \(j=-h<0\). For fixed \(n\) this gives a uniform lower bound and finitely many contributors to each coefficient.
