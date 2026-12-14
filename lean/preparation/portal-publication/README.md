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

## Source attribution

Authors: Darja Rupnik Poklukar

Location: Section Seven, final paragraph, the question on classifying the maximizing diameters for the inverse connective eccentricity index

Poklukar established the reduction to canonical caterpillars and gave the score at each feasible diameter. Trureturing formalized the residue-class criterion and proved that it gives all maximizing diameters in the requested range.

Previous manuscript commit: `4444f175587892f0525b7017b3e7ed410b70ba58`

## 中文题面

对给定范围内的每个顶点数 $n$ 和恰好为 $\Delta$ 的最大度，确定使反连通偏心指数
$$\xi_{ce}^{-1}(T)=\sum_{v\in V(T)}\frac{\operatorname{ecc}_T(v)}{\deg_T(v)}$$
达到最大的树所能取到的全部直径。给出由 $n$ 和 $\Delta$ 决定的明确判据，并证明其充分性和必要性，保留所有并列最优的直径。

形式化目标采用以下余数类判据。设 $c=\Delta-2$。可行的整数直径位于区间
$$\left[\left\lceil\frac{n+c-1}{c+1}\right\rceil,\ n-c-1\right].$$
对可行直径 $D$，写 $K=n-1-D=qc+r$，其中 $0\le r<c$，并令 $A(k)=k+\frac{1}{k+2}-\frac12$、$\varepsilon_D=D\bmod 2$。标准毛虫树的得分为
$$\begin{aligned}
S(D)={}&\frac{3D^2}{8}+\frac{3D}{2}+\frac{\varepsilon_D}{8}+K\\
&+A(c)\left(qD-\left\lfloor\frac{(q+1)^2}{4}\right\rfloor\right)
 +A(r)\left(D-\left\lceil\frac{q+1}{2}\right\rceil\right).
\end{aligned}$$

对于每个含可行直径的余数类 $s\in\{0,\ldots,2c-1\}$，写 $D=s+2ck$。代入得分后，在该余数类内得到关于 $k$ 的严格凹二次函数。将其顶点坐标向下和向上取整，再分别截到可行整数 $k$ 的区间。将所得整数换回直径，合并所有余数类的候选。证明整数 $D$ 是某棵最优树的直径，当且仅当 $D$ 是候选直径，且其得分不低于每个候选直径的得分。
