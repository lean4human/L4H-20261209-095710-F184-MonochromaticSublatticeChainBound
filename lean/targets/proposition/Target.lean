import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset

open Finset

/-- A sublattice of the Boolean lattice is a nonempty family closed under union and intersection. -/
def SublatticeChainBound.IsSublattice {n : ℕ} (L : Finset (Finset (Fin n))) : Prop :=
  L.Nonempty ∧ ∀ A ∈ L, ∀ B ∈ L, A ∪ B ∈ L ∧ A ∩ B ∈ L

/-- All elements in the family receive the same colour. -/
def SublatticeChainBound.Monochromatic {n : ℕ} (χ : Finset (Fin n) → Bool)
    (L : Finset (Finset (Fin n))) : Prop :=
  ∃ b, ∀ A ∈ L, χ A = b

/-- Minimize the maximum size of a monochromatic sublattice over all two-colourings. -/
noncomputable def SublatticeChainBound.f (n : ℕ) : ℕ := by
  classical
  exact (univ : Finset (Finset (Fin n) → Bool)).inf' univ_nonempty
    (fun χ => (univ : Finset (Finset (Finset (Fin n)))).sup
      (fun L => if SublatticeChainBound.IsSublattice L ∧
        SublatticeChainBound.Monochromatic χ L then L.card else 0))

/-- Question 9.3, second part. Natural division gives the value of the ceiling. -/
def wishpool_target_prop : Prop := ∀ n : ℕ, SublatticeChainBound.f n = (n + 2) / 2
