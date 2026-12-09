# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The chain bound for monochromatic sublattices (Bhattacharjee–Mandal–Bhattacharya, Question 9.3, second part)

## Original statement

    For each two-colouring $\chi$ of the power set $2^{[n]}$, take the maximum cardinality of a $\chi$-monochromatic sublattice. Let $f(n)$ be the minimum of these maxima over all two-colourings:
    $$
    f(n)=\min_{\chi:2^{[n]}\to\{0,1\}}\ \max\bigl\{|\mathcal L|:\mathcal L\subseteq 2^{[n]}\text{ is a }\chi\text{-monochromatic sublattice}\bigr\}.
    $$
    Is $f(n)=\left\lceil\frac{n+1}{2}\right\rceil$ for every $n$?

## Source or original work

    Deep Bhattacharjee, Priyabrata Mandal, and Ushashi Bhattacharya, Resolving Erdős–Ulam Monochromatic Union-Closed Family Conjectures, arXiv:2610.02833v1 (2026). §9, p. 25, Question 9.3, second question: “Is f(n) = ⌈(n + 1)/2⌉ for every n?”

## Definitions and assumptions

    Let $[n]=\{1,\ldots,n\}$ for $n\in\mathbb N$, with $[0]=\varnothing$. A sublattice is a nonempty family $\mathcal L$ closed under $A\cup B$ and $A\cap B$ for all $A,B\in\mathcal L$. The colouring is constant on a monochromatic family. Constant colourings of the whole power set are allowed.
