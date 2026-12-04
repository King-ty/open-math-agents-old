import Mathlib

/-!
# A259672: Number k such that the greatest prime divisor of k+1 is the smallest prime that is larger than the greatest prime divisor of k.

Source: https://oeis.org/A259672
Credit: @King-ty

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a259672

/-- The greatest prime factor, with the finite supremum returning `0` on
numbers without prime factors. -/
def gpf (n : ℕ) : ℕ := n.primeFactors.sup id

/-- `k` belongs to A259672 when the greatest prime factor of `k + 1` is
exactly the next prime after the greatest prime factor of `k`. -/
def member (k : ℕ) : Prop :=
  2 ≤ k ∧ IsLeast {q : ℕ | q.Prime ∧ gpf k < q} (gpf (k + 1))

/-- The conjectured subsequence of consecutive members is infinite. -/
theorem main : {k : ℕ | member k ∧ member (k + 1)}.Infinite := by
  sorry

end OMA.S_oeis_a259672

