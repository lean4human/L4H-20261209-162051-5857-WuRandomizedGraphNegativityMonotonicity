# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu et al.’s monotonicity question for the negativity of randomized graph states

## Original statement

    Let $G=(V,E)$ be a finite simple graph, with one qubit at each vertex. For an edge set $F\subseteq E$, let $|F\rangle$ be the graph state of the spanning subgraph $(V,F)$ given by
    $$
    |F\rangle=\left(\prod_{\{a,b\}\in F}\mathrm{CZ}_{ab}\right)|+\rangle^{\otimes |V|},
    \qquad |+\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}.
    $$
    For $p\in[0,1]$, define its randomized graph state by
    $$
    \rho_G^p=\sum_{F\subseteq E} p^{|F|}(1-p)^{|E\setminus F|}|F\rangle\langle F|.
    $$
    For a bipartition $A\mid(V\setminus A)$, write $\Gamma_A$ for partial transposition on $A$ in the computational basis. The negativity is
    $$
    N_A(\rho)=\frac{\|\rho^{\Gamma_A}\|_1-1}{2},
    \qquad \|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}.
    $$
    For every such graph, every bipartition, and all real $0\le p\le q\le 1$, does the inequality
    $$
    N_A(\rho_G^p)\le N_A(\rho_G^q)
    $$
    hold?

## Source or original work

    J.-Y. Wu, M. Rossi, H. Kampermann, S. Severini, L. C. Kwek, C. Macchiavello, and D. Bruß, Randomized Graph States and their Entanglement Properties, Phys. Rev. A 89, 052335 (2014), DOI 10.1103/PhysRevA.89.052335, arXiv:1403.3828v3. p. 5, §V, final paragraph in the right column, after Eq. (11) and the discussion of Fig. 2. “However, even though this conjecture is supported by numerical evidence, it is an open question whether the monotonic behavior of the negativity in terms of the randomness p is a common feature to all RG states.” p. 3, §II.C, Eq. (1) for the graph state and §III, Definition III.1 and Eq. (4) for its randomization.

## Definitions and assumptions

    The controlled-Z gate is $\mathrm{CZ}=\operatorname{diag}(1,1,1,-1)$. Each edge of $G$ is retained independently with the same probability. The cut and the graph are held fixed when comparing the two states. The parameters $p$ and $q$ are real and the comparison includes both endpoints.
