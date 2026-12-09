# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benjamini–Kozma–Tzalik Question 8 on bounding tile counts in arbitrary integer sets

## Original statement

    For a finite set $M\subseteq\mathbb Z$, let $t(M)$ count the subsets $S\subseteq M$ whose translates by some set $T\subseteq\mathbb Z$ partition $\mathbb Z$.
    
    Is there a uniform upper bound $t(M)\le (3^{1/3}+o(1))^n$ for all $n$-element sets $M\subseteq\mathbb Z$? Precisely, for every $\varepsilon>0$, does there exist $N\in\mathbb N$ such that for every $n\ge N$ and every $M\subseteq\mathbb Z$ with $|M|=n$,
    $$t(M)\le (3^{1/3}+\varepsilon)^n?$$

## Source or original work

    Itai Benjamini, Gady Kozma and Elad Tzalik, The number of tiles of ℤᵈ, arXiv:2303.07956v2 (2026). Section 3, Question 8, first subquestion, p. 6. The definition of a translational tile is in Section 1, p. 1.

## Definitions and assumptions

    The set $M$ is a finite subset of the integers of cardinality $n$. The translation set $T$ is an arbitrary subset of $\mathbb Z$. For each $z\in\mathbb Z$ there must be exactly one $s\in S$ such that $z-s\in T$. Each qualifying $S$ contributes once to $t(M)$, regardless of the number of choices of $T$.
