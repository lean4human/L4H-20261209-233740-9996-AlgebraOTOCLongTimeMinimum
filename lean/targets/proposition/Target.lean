import Mathlib

open Matrix
open scoped Kronecker BigOperators

variable {r : ℕ} (n d : Fin r → ℕ)

/-- Basis indices for the direct sum of the sector tensor products. -/
abbrev AlgebraOTOC.Idx := Σ J : Fin r, Fin (n J) × Fin (d J)

/-- Trace out the first factor of a sector. -/
noncomputable def AlgebraOTOC.partialTraceLeft {A B : Type*} [Fintype A]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b b' => ∑ a, joint (a, b) (a, b')

/-- Trace out the second factor of a sector. -/
noncomputable def AlgebraOTOC.partialTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a a' => ∑ b, joint (a, b) (a', b)

/-- Hilbert–Schmidt projection onto the algebra in Eq. (3). -/
noncomputable def AlgebraOTOC.projA (X : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ) :
    Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ :=
  blockDiagonal' fun J => ((n J : ℂ)⁻¹) •
    ((1 : Matrix (Fin (n J)) (Fin (n J)) ℂ) ⊗ₖ
      AlgebraOTOC.partialTraceLeft (blockDiag' X J))

/-- Hilbert–Schmidt projection onto the commutant in Eq. (3). -/
noncomputable def AlgebraOTOC.projAc (X : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ) :
    Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ :=
  blockDiagonal' fun J => ((d J : ℂ)⁻¹) •
    (AlgebraOTOC.partialTraceRight (blockDiag' X J) ⊗ₖ
      (1 : Matrix (Fin (d J)) (Fin (d J)) ℂ))

variable {n d}

/-- The rank-one operator formed from columns k and l of U. -/
def AlgebraOTOC.ketBra (U : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ)
    (k l : AlgebraOTOC.Idx n d) : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ :=
  vecMulVec (fun i => U i k) (fun j => star (U j l))

/-- The squared Hilbert–Schmidt norm of the projected ket-bra, at entry (l, k). -/
noncomputable def AlgebraOTOC.R0
    (P : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ →
      Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ)
    (U : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ) :
    Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℝ :=
  fun l k =>
    (trace ((P (AlgebraOTOC.ketBra U k l))ᴴ * P (AlgebraOTOC.ketBra U k l))).re

/-- The Hilbert–Schmidt Gram matrix of projected eigenprojectors. -/
noncomputable def AlgebraOTOC.R1
    (P : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ →
      Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ)
    (U : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ) :
    Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℝ :=
  fun k l =>
    (trace ((P (AlgebraOTOC.ketBra U k k))ᴴ * P (AlgebraOTOC.ketBra U l l))).re

/-- One cross term of Eq. (6), with the diagonal correction of Appendix Eq. (A.6). -/
noncomputable def AlgebraOTOC.term
    (R0X R1X' : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℝ) : ℝ :=
  trace (R0X * R1X') - 1 / 2 * trace (diagonal (diag R0X) * diagonal (diag R1X'))

variable (n d)

/-- The NRC long-time average of Eq. (6) for the eigenbasis given by U. -/
noncomputable def AlgebraOTOC.lta (U : Matrix (AlgebraOTOC.Idx n d) (AlgebraOTOC.Idx n d) ℂ) : ℝ :=
  1 - 1 / ((∑ J, n J * d J : ℕ) : ℝ) *
    (AlgebraOTOC.term (AlgebraOTOC.R0 (AlgebraOTOC.projA n d) U)
        (AlgebraOTOC.R1 (AlgebraOTOC.projAc n d) U) +
      AlgebraOTOC.term (AlgebraOTOC.R0 (AlgebraOTOC.projAc n d) U)
        (AlgebraOTOC.R1 (AlgebraOTOC.projA n d) U))

/-- The value of Eq. (10) is attained and bounds Eq. (6) below over every eigenbasis. -/
def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (n d : Fin r → ℕ), 0 < r → (∀ J, 0 < n J) → (∀ J, 0 < d J) →
    IsLeast (Set.range fun U : unitaryGroup (AlgebraOTOC.Idx n d) ℂ => AlgebraOTOC.lta n d U)
      (1 - (((∑ J, d J : ℕ) : ℝ) + ((∑ J, n J : ℕ) : ℝ) - r) / ((∑ J, n J * d J : ℕ) : ℝ))
