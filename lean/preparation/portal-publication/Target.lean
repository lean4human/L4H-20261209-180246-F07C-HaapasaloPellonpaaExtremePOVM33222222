import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- A finite POVM has positive semidefinite effects summing to the identity. -/
def HaapasaloPellonpaaPOVM.IsPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ j, (M j).PosSemidef) ∧ ∑ j, M j = 1

open HaapasaloPellonpaaPOVM

/-- Extremality in the convex set of POVMs with the same outcome labels. -/
def HaapasaloPellonpaaPOVM.IsExtreme {n : ℕ}
    (M : Fin n → Matrix (Fin 7) (Fin 7) ℂ) : Prop :=
  IsPOVM M ∧
    ∀ A B : Fin n → Matrix (Fin 7) (Fin 7) ℂ,
      IsPOVM A → IsPOVM B →
      (∀ j, M j = (1 / 2 : ℂ) • (A j + B j)) → A = M ∧ B = M

/-- The multiset of effect ranks of at least two. -/
noncomputable def HaapasaloPellonpaaPOVM.bigRanks {n : ℕ}
    (M : Fin n → Matrix (Fin 7) (Fin 7) ℂ) : Multiset ℕ :=
  (Finset.univ.val.map (fun j => (M j).rank)).filter (fun r => 2 ≤ r)

/-- The proposed exclusion of the rank vector (3₂, 2₆)₇. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (M : Fin n → Matrix (Fin 7) (Fin 7) ℂ),
    IsPOVM M → IsExtreme M →
      bigRanks M ≠ ({3, 3, 2, 2, 2, 2, 2, 2} : Multiset ℕ)
