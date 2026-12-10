# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Bourne conjecture on counting (312, 321 : ∅ : 2143)-avoiding permutations

## Original statement

    For every positive integer $n$, is the number of permutations $\pi\in S_n$ avoiding both $312$ and $321$ and whose cube $\pi^3$ avoids $2143$ equal to the number of ordered compositions $d=(d_1,\ldots,d_m)$ of $n$ with at most one part outside $\{1,3\}$? Equivalently, is $|\{\pi\in S_n: \pi\text{ avoids }312,321,\ \pi^3\text{ avoids }2143\}|=|\{d\models n: |\{i:d_i\notin\{1,3\}\}|\le 1\}|$?

## Source or original work

    Kassie Archer and Noel Bourne, Pattern avoidance in compositions and powers of permutations, Discrete Mathematics & Theoretical Computer Science 28(1), article 4 (2026), arXiv:2505.05218v3 (13 May 2026), DOI 10.46298/dmtcs.17199. Section 5, “Further directions and open questions”, p. 13, first paragraph, unnumbered conjecture beginning “For example, based on the ideas similar to the ones in this paper”. Classical permutation avoidance is defined in Section 1, p. 1, and compositions of n in Section 2, p. 2. Original wording: “For example, based on the ideas similar to the ones in this paper, we conjecture that the number of permutations that avoid the chain $(312,321 : \varnothing : 2143)$ (i.e, those with the property that $\pi$ avoids $\{312,321\}$ and $\pi^3$ avoids $2143$) is equal to the number of compositions $d = (d_1,d_2,\ldots,d_m)$ of $n$ so that all $d_i$ are 1 or 3, except for at most one.”

## Definitions and assumptions

    $S_n$ is the set of permutations of $[n]=\{1,\ldots,n\}$ written in one-line notation. A pattern is contained when a subsequence has its relative order. The cube is $\pi\circ\pi\circ\pi$. The empty middle slot imposes no constraint on $\pi^2$. A composition is an ordered sequence of positive integers summing to $n$. The exceptional parts are counted by their positions.
