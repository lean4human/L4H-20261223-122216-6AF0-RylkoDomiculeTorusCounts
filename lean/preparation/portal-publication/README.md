# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Domicule tiling counts on the first nine even square tori

## Original statement

    On a labelled $2n\times 2n$ square grid, identify opposite edges. From each cell take one undirected edge to each of its right, lower left, lower and lower right neighbours, with coordinates read modulo $2n$. Retain each edge separately, even if its endpoints duplicate those of another edge. A domicule tiling selects edges so that every cell belongs to exactly one selected edge. Diagonals may cross. Write $a(n)$ for the number of tilings, with $a(0)=1$ for the empty board.
    
    The reported counts are
    
    $a(0)=1$
    
    $a(1)=24$
    
    $a(2)=17552$
    
    $a(3)=1393836408$
    
    $a(4)=10460530355843328$
    
    $a(5)=7259829482503772231361024$
    
    $a(6)=464778919849879305868191391185324176$
    
    $a(7)=2743949253453878323721620757393919402021091285528$
    
    $a(8)=1493818604384654177402428232647033968399591852459255168583663616$
    
    Use the numerical estimate $s_0=0.5655119110413253$ from A401669. At $n=8$ the discrepancy $\log(a(8)/2)/256-s_0$ lies strictly between $4.45\times10^{-10}$ and $4.55\times10^{-10}$. This spells out the reported two significant figures using the estimate. It gives no certified error bound on the true entropy.

## Source or original work

    Dawid Ryłko published these counts and the numerical comparison. He reports agreement between two programs through side twelve and a modular computation with an extra check for the last two boards.

## Definitions and assumptions

    The size parameter is a nonnegative integer. Count each set of edges once. Rotations and reflections do not identify tilings. On the board of side two the horizontal and vertical neighbours each have two connecting edges and the diagonal neighbour has four.
