# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The rank vector (3₂, 2₆)₇ of an extreme POVM (Haapasalo–Pellonpää)

## Original statement

    Is it impossible for an extreme positive operator-valued measure (POVM) with finitely many outcomes on $\mathbb C^7$ to have the rank vector $(3_2,2_6)_7$? A POVM realizes this vector if exactly two effects have rank $3$, exactly six effects have rank $2$, and all other effects have rank at most $1$. A single extreme POVM realizing the vector refutes the proposed exclusion.

## Source or original work

    Erkka Haapasalo and Juha-Pekka Pellonpää, Effective methods for constructing extreme quantum observables, arXiv:1809.09935v1 (26 September 2018). Journal version in J. Phys. A: Math. Theor. 53, 245301 (2020), DOI 10.1088/1751-8121/ab8d52. arXiv:1809.09935v1, §4, p. 6, last sentence of the d = 7 paragraph. §2, p. 2 defines finite POVMs and midpoint extremality. §3, p. 4, paragraph immediately before Theorem 2, gives the rank-vector convention.

## Definitions and assumptions

    For any finite outcome count $N$, write $M=(M_j)_{j=1}^N$. Each $M_j$ is a positive semidefinite complex $7\times7$ matrix and $\sum_{j=1}^N M_j=I_7$. Extremality means that for every pair of POVMs $A,B$ on the same space with the same outcome labels, the identities
    $$
    M_j=\tfrac12(A_j+B_j)\qquad (1\le j\le N)
    $$
    imply $A=B=M$. The rank vector records multiplicities and omits rank-one effects. The Lean multiset retains ranks at least two. Zero effects may be deleted, since any midpoint decomposition at a zero effect forces both corresponding positive effects to be zero.
