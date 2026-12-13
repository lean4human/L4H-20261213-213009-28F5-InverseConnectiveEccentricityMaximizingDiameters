# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximizing diameters for the inverse connective eccentricity index

## Original statement

    For each order $n$ and exact maximum degree $\Delta$ in the specified range, determine every diameter attained by a tree that maximizes the inverse connective eccentricity index
    $$\xi_{ce}^{-1}(T)=\sum_{v\in V(T)}\frac{\operatorname{ecc}_T(v)}{\deg_T(v)}.$$
    Give a rule in terms of $n$ and $\Delta$ and prove both directions of the classification, including every tie.
    
    The formal target uses the following residue-class rule. Put $c=\Delta-2$. Feasible integer diameters lie in the interval
    $$\left[\left\lceil\frac{n+c-1}{c+1}\right\rceil,\ n-c-1\right].$$
    For a feasible diameter $D$, write $K=n-1-D=qc+r$ with $0\le r<c$, set $A(k)=k+\frac{1}{k+2}-\frac12$, and let $\varepsilon_D=D\bmod 2$. The canonical caterpillar score is
    $$\begin{aligned}
    S(D)={}&\frac{3D^2}{8}+\frac{3D}{2}+\frac{\varepsilon_D}{8}+K\\
    &+A(c)\left(qD-\left\lfloor\frac{(q+1)^2}{4}\right\rfloor\right)
     +A(r)\left(D-\left\lceil\frac{q+1}{2}\right\rceil\right).
    \end{aligned}$$
    
    For each residue $s\in\{0,\ldots,2c-1\}$ with feasible diameters, write $D=s+2ck$. Substituting this expression in the score gives a strictly concave quadratic in $k$ within that residue class. Take the floor and ceiling of its vertex coordinate and clamp each to the interval of feasible integer $k$. Map both integers back to diameters and combine the candidates from all classes. Prove that an integer $D$ is the diameter of some maximizing tree if and only if it is a candidate and its score is at least every candidate's score.

## Source or original work

    Darja Rupnik Poklukar, Extremal Trees for Degree-Eccentricity Indices (2026), Section Seven, final paragraph.

## Definitions and assumptions

    Let $n,\Delta\in\mathbb N$ satisfy $4\le\Delta\le n-1$. All trees considered are finite simple undirected trees with $n$ vertices and maximum degree exactly $\Delta$. The eccentricity $\operatorname{ecc}_T(v)$ is the greatest distance from $v$ to another vertex, with distance measured in edges. The competing trees have the same order and exact maximum degree.
