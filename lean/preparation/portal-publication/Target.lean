import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Order.Ring.Abs

open Finset

/-- The physicists' Hermite polynomial of order `k` over the rationals. -/
noncomputable def a381737Hermite (k : ℕ) : Polynomial ℚ :=
  ∑ r ∈ range (k / 2 + 1), Polynomial.monomial (k - 2 * r)
    ((-1 : ℚ) ^ r * k.factorial * 2 ^ (k - 2 * r) /
      (r.factorial * (k - 2 * r).factorial))

/-- The coefficient at exponent `j` attains the absolute maximum in the full row. -/
def a381737IsAbsMax (k j : ℕ) : Prop :=
  j ≤ k ∧ ∀ i : ℕ, i ≤ k →
    |(a381737Hermite k).coeff i| ≤ |(a381737Hermite k).coeff j|

/-- Exactly two distinct exponents attain that maximum. -/
def a381737HasExactlyTwo (k : ℕ) : Prop :=
  ∃ u v : ℕ, u < v ∧ ∀ j : ℕ, a381737IsAbsMax k j ↔ j = u ∨ j = v

/-- OEIS A381737 Conjecture 2 for the increasing, exhaustive enumeration from index 1. -/
def wishpool_target_prop : Prop :=
  ∃ a : ℤ → ℕ,
    (∀ n : ℤ, 1 ≤ n → 0 < a n) ∧
    (∀ n m : ℤ, 1 ≤ n → n < m → a n < a m) ∧
    (∀ k : ℕ, a381737HasExactlyTwo k ↔ ∃! n : ℤ, 1 ≤ n ∧ k = a n) ∧
    ∀ n : ℤ, 6 ≤ n →
      (a n : ℤ) = (a (n - 1) : ℤ) + 2 * (a (n - 2) : ℤ) -
        2 * (a (n - 3) : ℤ) - (a (n - 4) : ℤ) + (a (n - 5) : ℤ)
