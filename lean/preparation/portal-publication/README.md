# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cao–Chen–Miller Conjecture 1 on the multidimensional egg-drop bound

## Original statement

    Let $d\ge 1$, $k\ge d$, and $N_1,\ldots,N_d\ge 1$ be integers. An unknown critical point $x=(x_1,\ldots,x_d)$ satisfies $x_i\in\{1,\ldots,N_i\}$ for every $i$. A drop at $a\in\prod_{i=1}^d[0,N_i]$ leaves the egg intact exactly when $a_i<x_i$ for every $i$. An intact egg can be reused, and a broken egg is discarded.
    
    Conjecture 1 asserts that the paper's recursive search, starting with $k$ eggs, can recover $x$ in at most $B$ drops in the worst case.
    
    $$
    B=\left\lceil (k-d+1)\left(\sum_{i=1}^d N_i\right)^{1/(k-d+1)}\right\rceil.
    $$
    
    Does there exist, for every choice of $d,k,N_1,\ldots,N_d$, a deterministic adaptive strategy starting with $k$ eggs that recovers every possible $x$ using at most $B$ drops? This is the weaker existence assertion formalized here. A disproof also refutes the conjecture for the paper's strategy.

## Source or original work

    Xiangwen Cao, Zongyun Chen, Steven J. Miller, Egg Drop Problems: They Are All They Are Cracked Up To Be!, arXiv:2511.18330v2 (1 December 2025). §5, Conjecture 1, printed p. 10 (PDF p. 10). The critical-point rule and real-valued queries appear on p. 8 and in Appendix B, pp. 18–19.

## Definitions and assumptions

    The side lengths and the critical coordinates are integers. Queries may use real coordinates in the box. Since $x_i$ is integral, $a_i<x_i$ holds exactly when $\lfloor a_i\rfloor<x_i$, so Lean uses integer queries. Each drop uses one remaining trial and loses one egg on a break. A strategy may stop as soon as it can identify the point.
