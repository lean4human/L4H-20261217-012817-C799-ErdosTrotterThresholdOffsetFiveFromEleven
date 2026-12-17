import Mathlib

def wishpool_target_prop : Prop :=
  let admissible := fun (n r : ℕ) (F : Finset (Finset (Fin n))) =>
    (∀ A ∈ F, ∀ B ∈ F, A ≠ B → ¬ (A ⊆ B)) ∧
      ∀ t : ℕ, t ∈ F.image Finset.card → r ≤ (F.filter (fun A => A.card = t)).card
  let attainsMaximum := fun (n r : ℕ) =>
    (∃ F : Finset (Finset (Fin n)),
      admissible n r F ∧ (F.image Finset.card).card = n - 3) ∧
    (∀ F : Finset (Finset (Fin n)),
      admissible n r F → (F.image Finset.card).card ≤ n - 3)
  let isThreshold := fun (r N : ℕ) =>
    (∀ n : ℕ, N < n → attainsMaximum n r) ∧
    (∀ M : ℕ, (∀ n : ℕ, M < n → attainsMaximum n r) → N ≤ M)
  ∀ r : ℕ, 11 ≤ r → isThreshold r (2 * r + 5)
