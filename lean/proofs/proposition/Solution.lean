-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ArithSums.HannaLaurentDivisorFormula

open scoped BigOperators
open D5.S3.ArithSums.HannaLaurentRowSums
open D5.S3.ArithSums.HannaLaurentDivisorFormula

private theorem coeff_eq_zero_of_prime_gt (n q : ℕ) (hn : 0 < n)
    (hq : Nat.Prime q) (hnq : n < q) : (series n hn).coeff (-(q : ℤ)) = 0 := by
  have hchoose : (n - 1).choose (q - 1) = 0 := Nat.choose_eq_zero_of_lt (by omega)
  rw [(divisor_formula n hn).2.1 q hq.pos, hq.divisors, Finset.filter_insert,
    Finset.filter_singleton]
  simp [Nat.not_le_of_gt hnq, Nat.one_le_of_lt hn, hchoose]

theorem wishpool_solution : wishpool_target_prop := by
  intro n q hn hq hnq _
  simpa only [series, HahnSeries.SummableFamily.coeff_hsum, family,
    HahnSeries.SummableFamily.coe_mk, summand, z] using
    coeff_eq_zero_of_prime_gt n q (by omega) hq hnq
