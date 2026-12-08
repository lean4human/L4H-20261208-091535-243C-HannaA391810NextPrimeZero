import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.Data.Nat.Prime.Basic

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let monomial (j : ℤ) : LaurentSeries ℚ := HahnSeries.single j 1
  let T (n k : ℕ) : ℚ :=
    ∑ᶠ j : ℤ, (monomial j * (1 - monomial j) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))
  ∀ n q : ℕ, 5 ≤ n → Nat.Prime q → n < q →
    (∀ p : ℕ, n < p → p < q → ¬ Nat.Prime p) → T n q = 0
