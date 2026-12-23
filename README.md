# Domicule tiling counts on the first nine even square tori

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Domicule tilings on even square tori and their asymptotic count

https://raw.githubusercontent.com/oeis/oeisdata/e5277e3ed4f00bb85f057accdfec21bb3509ec1c/seq/A401/A401670.seq

Paper 6b2b750c5291bc5a93a9394a / 5 / root

SHA-256: a82cf04755da14057822c6cc28471c05dc47ad9adfde505a8c101ce910f382b8

OEIS A401670, revision nine, lines two through seven, the numerical comparison on line ten, and the example on line eleven. The offset on line nineteen is zero.

%S A401670 1,24,17552,1393836408,10460530355843328,7259829482503772231361024,
%T A401670 464778919849879305868191391185324176,
%U A401670 2743949253453878323721620757393919402021091285528,1493818604384654177402428232647033968399591852459255168583663616
%N A401670 Number of domicule tilings of a 2n X 2n toroidal grid.
%C A401670 For n > 1, a(n) is the number of perfect matchings of the strong product C_2n X C_2n, which is the king's graph on the 2n X 2n torus. For n = 1 the torus has multiple edges, and each of them counts as a separate piece, as in A335586.
%C A401670 Terms a(0)-a(6) agree between two transfer-matrix programs, one by rows in exact integers and one by cells modulo primes. Only the modular program computed a(7) and a(8). It checks them with one more prime than the Chinese remainder theorem needs.
%H A401670 Dawid Ryłko, <a href="https://dawidrylko.github.io/lattice-dimers/notes/domicules/tori.html">Domicules: tilings of tori</a>.
%F A401670 a(n) = trace(M_{2n}^(2n)), where M_w is the row transfer matrix of domicule tilings of the cylinder of circumference w (see PARI program).
%F A401670 Conjecture: a(n) ~ 2*exp(4*s*n^2), where s = A401669; log(a(8)/2)/256 - s = 4.5*10^-10.
%e A401670 a(1) = 24: on the 2 X 2 torus each cell is joined to its row neighbor by 2 edges, to its column neighbor by 2 edges and to the diagonal cell by 4 edges, so a(1) = 2*2 + 2*2 + 4*4 = 24.
