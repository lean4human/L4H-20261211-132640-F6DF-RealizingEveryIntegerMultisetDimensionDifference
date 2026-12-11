# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Realizing every integer difference between vertex and edge multiset dimensions

## Original statement

    Show that for every integer $k$ there is a finite connected simple graph $G$ whose vertex multiset dimension $\operatorname{dim}_m(G)$ and edge multiset dimension $\operatorname{edim}_m(G)$ are both finite and satisfy
    
    $$
    \operatorname{dim}_m(G)-\operatorname{edim}_m(G)=k.
    $$

## Source or original work

    Mohammad Farhan, Sandi Klavžar, Dorota Kuziak, and Ismael G. Yero, Multiset resolvability parameters in graphs: A survey with new results and open problems, arXiv:2607.10311v1 (2026). Section Seven, subsection Four, Problem Twenty-Two, page twenty-seven.

## Definitions and assumptions

    Let $d_G$ be the shortest-path distance in $G$. For a landmark set $S\subseteq V(G)$, the vertex profile of $v\in V(G)$ and the edge profile of $e=\{a,b\}\in E(G)$ are the multisets
    
    $$
    M_S(v)=\{\!\{d_G(v,s)\mid s\in S\}\!\},
    \qquad
    M_S(e)=\{\!\{\min(d_G(s,a),d_G(s,b))\mid s\in S\}\!\}.
    $$
    
    Each landmark contributes one entry, with repeated distances counted with multiplicity. A vertex multiset resolving set gives distinct profiles to every pair of distinct vertices, including vertices in $S$. An edge multiset resolving set gives distinct profiles to every pair of distinct edges. Each dimension is the minimum cardinality of a resolving set of the corresponding kind, or infinity if no such set exists.
