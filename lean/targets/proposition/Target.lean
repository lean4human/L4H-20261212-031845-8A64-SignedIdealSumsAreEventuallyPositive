import Mathlib

open scoped BigOperators

/-- Sun's extended hypothesis on signed sums of integral ideals. -/
def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (K : Type*) [Field K] [NumberField K],
      let O := NumberField.RingOfIntegers K
      let idealNorm : Ideal O → ℕ := fun A => Nat.card (O ⧸ A)
      -- A prime ideal of multiplicity e contributes the e positive powers dividing A.
      let primeFactorCount : Ideal O → ℕ := fun A =>
        Set.ncard {pk : Ideal O × ℕ |
          pk.1 ≠ ⊥ ∧ Ideal.IsPrime pk.1 ∧ 0 < pk.2 ∧ A ≤ pk.1 ^ pk.2}
      ∃ X : ℝ, ∀ x : ℝ, X ≤ x →
        0 < (∑ᶠ A : Ideal O,
          if A ≠ ⊥ ∧ (idealNorm A : ℝ) ≤ x then
            -- Adding or subtracting the multiplicity gives the same parity.
            (-1 : ℤ) ^ (idealNorm A + primeFactorCount A)
          else 0)
