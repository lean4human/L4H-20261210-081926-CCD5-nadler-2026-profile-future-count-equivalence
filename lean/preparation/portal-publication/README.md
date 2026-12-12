# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Future-count equivalence of Nadler’s active profiles

## Original statement

    For every positive integer adjacency radius $m$, are two realizable active profiles $\omega,\eta\in\Omega_m$ equal whenever they have the same number of legal insertion walks of every length? Equivalently, writing $W_m(t,\omega)$ for the number of length-$t$ walks from $\omega$, does
    $$
    \bigl(\forall t\in\mathbb Z_{\ge 0},\ W_m(t,\omega)=W_m(t,\eta)\bigr)
    \quad\Longleftrightarrow\quad \omega=\eta
    $$
    hold for every $\omega,\eta\in\Omega_m$?

## Source or original work

    Nathaniel Nadler, 123-Avoiding Permutations with an Adjacency Constraint, arXiv:2610.02526v1, 1 October 2026. DOI 10.48550/arXiv.2610.02526. Section Nine, subsection One, second paragraph on page forty-seven, and Remark One on page fifteen.

## Definitions and assumptions

    Nadler considers permutations that avoid $123$ and satisfy $|\pi_{i+1}-\pi_i|\le m$ at every adjacent pair. The active profile records the deficits $n-\pi_i$ of the initial entries corresponding to sites where a new maximum can legally be inserted. By Theorem 2 and Definition 6, $\Omega_m$ contains the dead state $\dagger$ (represented by the empty list) and the nonempty profiles $\omega=(d_1,\ldots,d_\ell)$ with each $d_i\in\{0,\ldots,m-1\}$ that satisfy one of the following conditions.
    
    - The entire list is strictly increasing.
    - The length $\ell$ is at least $2$, the first $\ell-1$ entries are strictly increasing, and $d_\ell<d_{\ell-1}$ with $d_\ell=\operatorname{mex}\{d_1,\ldots,d_{\ell-1}\}$. Here $\operatorname{mex}$ is the least nonnegative integer absent from the set.
    
    A nonempty profile of length $\ell$ has legal insertion sites indexed by $0\le j<\ell$. At $j=0$, prepend $0$ to the list obtained by adding $1$ to every deficit. At $j>0$, add $1$ to the first $j$ deficits and append $0$ to that list. In each case, discard the first entry equal to $m$ and every entry after it, if such an entry occurs. The resulting list is the child profile. The dead state has no legal sites.
    
    Each sequence of legal insertion sites contributes one walk. There is exactly one length-zero walk from each profile, including the dead state.

## Source attribution

Authors: Nathaniel Nadler

Location: Section Nine, subsection One, “Minimality of the profile representation,” second paragraph, page forty-seven in print and in the PDF. Remark One on page fifteen asks whether distinct profiles can have identical future counts.

Nathaniel Nadler posed the profile merging question in Section Nine, subsection One, and characterized the states and their transitions in Section Three. Trureturing proved that agreement of the walk counts from length zero through the adjacency radius forces two realizable profiles to be equal. Agreement at every length supplies those counts, and equal profiles have equal counts at every length.

Previous manuscript commit: `605c286f1168699add907e65688cd3f78dd0f004`

## 中文题面

对每个正整数邻接半径 $m$，若两个可实现的活跃剖面 $\omega,\eta\in\Omega_m$ 在每个步数下的合法插入游走数都相同，它们是否必定相等？等价地，记 $W_m(t,\omega)$ 为从 $\omega$ 出发的 $t$ 步游走数，问下列等价关系是否对所有 $\omega,\eta\in\Omega_m$ 成立。
$$
\bigl(\forall t\in\mathbb Z_{\ge 0},\ W_m(t,\omega)=W_m(t,\eta)\bigr)
\quad\Longleftrightarrow\quad \omega=\eta
$$

## 中文来源说明

Nathaniel Nadler，《123-Avoiding Permutations with an Adjacency Constraint》，arXiv:2610.02526v1，2026 年 10 月 1 日。DOI 10.48550/arXiv.2610.02526。第九节第一小节第四十七页第二段，另见第十五页评注一。

## Mathematical value

Grouping Nadler’s realizable transfer states by identical future walk counts gives one state per class. At each positive adjacency radius, the number of classes is two raised to the power of one more than the radius, minus the radius and minus one.

## 中文价值说明

按全部后续游走计数相同归并纳德勒的可实现转移状态，每个等价类恰含一个状态。对每个正整数邻接半径，等价类数等于二的幂减去邻接半径再减一，其中指数为邻接半径加一。
