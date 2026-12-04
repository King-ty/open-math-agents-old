import Mathlib

/-!
# A393840: Number of prime factors of the form k*2^A228845(n) + 1 (with k odd) that divide the Fermat number 2^(2^n) + 1.

Source: https://oeis.org/A393840
Credit: @King-ty

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a393840

noncomputable section

/-- The `n`-th Fermat number. -/
def fermat (n : ℕ) : ℕ := 2 ^ (2 ^ n) + 1

/-- A228845: the least `m` for which some prime factor of the Fermat
number has the form `(2*k+1)*2^m+1`. -/
def leastFactorExponent (n : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ k : ℕ,
    ((2 * k + 1) * 2 ^ m + 1).Prime ∧
    ((2 * k + 1) * 2 ^ m + 1) ∣ fermat n}

/-- The number of distinct prime divisors of the Fermat number which have
an odd multiplier `k` and the exponent from A228845. -/
def specialFactorCount (n : ℕ) : ℕ :=
  {p : ℕ | p.Prime ∧ p ∣ fermat n ∧ ∃ k : ℕ, Odd k ∧
    p = k * 2 ^ leastFactorExponent n + 1}.ncard

/-- A046052, with prime factors counted with multiplicity. -/
def primeFactorCount (n : ℕ) : ℕ := (fermat n).primeFactorsList.length

/-- Both conjectures recorded in A393840. -/
theorem main :
    (∃ n : ℕ, specialFactorCount (n + 1) < specialFactorCount n) ∧
      (∀ n m : ℕ, 1 < m → primeFactorCount n = 2 * m →
        specialFactorCount n + 1 < primeFactorCount n) := by
  sorry

end

end OMA.S_oeis_a393840

