import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ x : ℝ, (4040389 : ℝ) ≤ x →
    x / 11 <
      (((Finset.Icc 1 ⌊x⌋₊).filter
        (fun k : ℕ => (11 : ℤ) ∣ (k : ℤ) - (k.primeFactorsList.length : ℤ))).card : ℝ)
