# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Simonovits’s asymptotic triangle-forcing threshold via bipartite vertex deletion

## Original statement

    For each fixed positive integer $r$, let $g(r)$ be the largest integer $m$ such that deleting vertices from any finite triangle-free graph $G$ with $\chi(G)\ge r$ to obtain a bipartite induced subgraph always requires at least $m$ deletions. Graphs of every finite order are considered in this definition.
    
    Simonovits’s reduction gives
    $$f_r(n)=\frac{n^2}{4}-\frac{g(r)n}{2}+O_r(1)\qquad(n\to\infty).$$
    For each fixed $r$, the absolute difference between the threshold and the two displayed polynomial terms is bounded by a constant depending on $r$ for all sufficiently large $n$.

## Source or original work

    Miklós Simonovits, Extremal graph problems with symmetrical extremal graphs. Additional chromatic conditions, 1974, Theorem 2.7, equation (9), page 358.

## Definitions and assumptions

    Graphs are finite, simple and undirected. The order $n$ is the number of vertices and $|E(G)|$ is the number of edges. For a positive integer $r$, let $f_r(n)$ be the least nonnegative integer $m$ such that every graph $G$ on $n$ vertices with $|E(G)|\ge m$ and $\chi(G)\ge r$ contains a triangle. If the class of triangle-free graphs of this order and chromatic number is empty, the threshold is $0$. This includes $n<r$. If the class is nonempty, the threshold is one more than its maximum edge count.
