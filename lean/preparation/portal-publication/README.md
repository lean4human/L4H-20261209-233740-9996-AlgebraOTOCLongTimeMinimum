# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Andreadakis–Dallas–Zanardi conjecture on the minimum long-time algebraic out-of-time-order correlator

## Original statement

    Fix a nonempty sector type $(n_J,d_J)_{J=1}^{r}$ and let $D=\sum_{J=1}^{r}n_Jd_J$. For any Hamiltonian with nondegenerate energy levels and nondegenerate nonzero energy gaps, consider the long-time average of the algebraic out-of-time-order correlator (A-OTOC) over the unitary conjugates of
    $$
    \mathcal A=\bigoplus_{J=1}^{r} I_{n_J}\otimes\mathcal L(\mathbb C^{d_J}).
    $$
    Is its least value
    $$
    m=1-\frac{\sum_{J=1}^{r}d_J+\sum_{J=1}^{r}n_J-r}{D},
    $$
    attained by aligning the Hamiltonian eigenbasis with the union of the tensor products of the two local orthonormal bases in each sector?
    
    Equivalently, fix $\mathcal A$ and vary the unitary matrix $U$ whose columns are the Hamiltonian eigenbasis. Show that $m$ is the least value of $G(U)$, the average in Eq. (6) described below, over all such $U$. Proposition 2(i) and Appendix Eq. (A.15) give $G(I)=m$ for the distinguished sectorwise tensor-product basis.

## Source or original work

    Faidon Andreadakis, Emanuel Dallas, and Paolo Zanardi, Long-time Quantum Scrambling and Generalized Tensor Product Structures, Phys. Rev. A 109, 052424 (2024), doi:10.1103/PhysRevA.109.052424, arXiv:2312.13386v2. arXiv:2312.13386v2, §IV, Conjecture (printed and PDF pp. 4–5), Eq. (10) on p. 5. The equivalent Hamiltonian formulation precedes the Conjecture on p. 4. §IV.A, p. 7, describes the reformulation over all unitary eigenbases.

## Definitions and assumptions

    Each $n_J,d_J$ is a positive integer. The Hilbert space is $\mathcal H=\bigoplus_{J=1}^{r}\mathbb C^{n_J}\otimes\mathbb C^{d_J}$, and the commutant is $\mathcal A'=\bigoplus_{J=1}^{r}\mathcal L(\mathbb C^{n_J})\otimes I_{d_J}$. The sector count $r$ equals the center dimension $d_{\mathcal Z}$. The algebra and its conjugates have the same sector dimensions and multiplicities.
    
    The full non-resonance condition (NRC) makes the long-time average depend only on the orthonormal eigenbasis. Any such basis can be given a spectrum satisfying NRC, for example by taking distinct powers of two as the energies. Let $\phi_k$ be the $k$-th column of $U$ in the distinguished basis of $\mathcal H$ and set $\Pi_k=|\phi_k\rangle\langle\phi_k|$. For $\mathcal X\in\{\mathcal A,\mathcal A'\}$, let $P_{\mathcal X}$ be the Hilbert–Schmidt projection onto $\mathcal X$. On the diagonal sector block $X_J$ of an operator $X$, the two projections are
    $$
    \begin{aligned}
    P_{\mathcal A}(X)&=\bigoplus_J (I_{n_J}/n_J)\otimes\operatorname{Tr}_{n_J}(X_J),\\
    P_{\mathcal A'}(X)&=\bigoplus_J \operatorname{Tr}_{d_J}(X_J)\otimes (I_{d_J}/d_J).
    \end{aligned}
    $$
    Define
    $$
    \begin{aligned}
    R^{(0),\mathcal X}_{lk}&=\|P_{\mathcal X}(|\phi_k\rangle\langle\phi_l|)\|_{\mathrm{HS}}^2,\\
    R^{(1),\mathcal X}_{kl}&=\langle P_{\mathcal X}(\Pi_k),P_{\mathcal X}(\Pi_l)\rangle_{\mathrm{HS}} .
    \end{aligned}
    $$
    Write $M_{\mathrm{diag}}$ for the diagonal part of $M$, and $\mathcal X'$ for the other member of the pair. Eq. (6), with the diagonal subtraction from Appendix Eq. (A.6), gives
    $$
    G(U)=1-\frac{1}{D}\sum_{\mathcal X\in\{\mathcal A,\mathcal A'\}}
    \left(\operatorname{Tr}(R^{(0),\mathcal X}R^{(1),\mathcal X'})
    -\frac12\operatorname{Tr}\!\left(R^{(0),\mathcal X}_{\mathrm{diag}}R^{(1),\mathcal X'}_{\mathrm{diag}}\right)\right).
    $$
