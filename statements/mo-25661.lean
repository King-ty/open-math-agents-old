import Mathlib

/-!
# The Erdős–Moser conjecture

Source: https://mathoverflow.net/questions/25661
Credit: @King-ty

The source states that the Erdős–Moser equation conjecturally has no solutions
in integers with `k > 1`. We use positive natural `m`, as required by the sum
from `1` to `m - 1`, and leave the theorem unproved for human review.
-/

namespace OMA.S_mo_25661

/-- The Erdős–Moser conjecture: for positive `m` and `k > 1`, the sum of the
`k`-th powers from `1` through `m - 1` is not equal to `m ^ k`. -/
theorem main : ∀ k m : ℕ, 1 < k → 0 < m →
    (∑ i ∈ Finset.range (m - 1), (i + 1) ^ k) ≠ m ^ k := by
  sorry

end OMA.S_mo_25661
