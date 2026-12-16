import Mathlib

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    ∃ cutoff : ℕ, 0 < cutoff ∧
      ∀ n : ℕ, cutoff ≤ n →
        ∃ summands : List ℕ,
          summands.length ≤ r + 1 ∧
          (∀ a ∈ summands, 0 < a ∧ ∀ p : ℕ, Nat.Prime p → p ∣ a → p ^ r ∣ a) ∧
          summands.sum = n
