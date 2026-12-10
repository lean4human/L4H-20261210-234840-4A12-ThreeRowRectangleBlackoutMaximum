# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pemmasani’s three-row rectangle blackout conjecture

## Original statement

    Prove that for every integer $m\ge 3$, the maximum size of a valid blackout on a three-row grid with $m$ columns is $m+2$. In other words, a valid blackout of size $m+2$ exists, and every valid blackout has size at most $m+2$.

## Source or original work

    Arjun Pemmasani, Blackouts Preserving Rectangle Identifiability on Grid Points, the Three-Row conjecture in Section 7, using the conventions in Section 2.

## Definitions and assumptions

    The grid consists of the points $(i,j)$ with $1\le i\le m$ and $1\le j\le 3$. A rectangle is identified by its unordered set $C(R)$ of four corners. All nondegenerate Euclidean rectangles with corners on the grid are included, including tilted rectangles and squares.
    
    A blackout $S$ is a subset of the grid points chosen before the rectangle. The visible corners of $R$ are $P_S(R)=C(R)\setminus S$. The blackout is valid if the map $R\mapsto P_S(R)$ is injective over all rectangles. The empty set is an allowed presentation.
