import Mathlib

/-!
# Panyushev's conjectured duality for root poset antichains

Source: https://mathoverflow.net/questions/331431
Credit: @King-ty

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_mo_331431

open Set

universe u v w

variable {ι : Type u} {M : Type v} {N : Type w}
variable [AddCommGroup M] [Module ℝ M] [AddCommGroup N] [Module ℝ N]
variable (P : RootPairing ι ℝ M N) (b : P.Base)
variable [Finite ι] [P.IsRootSystem] [P.IsCrystallographic] [P.IsReduced] [P.IsIrreducible]

/-- The positive roots of the root system relative to the chosen base. -/
def PositiveRoot := {i : ι // b.IsPos i}

/-- The root order: `x ≤ y` when their difference is a nonnegative integral
combination of simple roots. -/
def RootLE (x y : PositiveRoot P b) : Prop :=
  P.root y.1 - P.root x.1 ∈ AddSubmonoid.closure (P.root '' (b.support : Set ι))

/-- A finite antichain in the positive-root poset. -/
structure Antichain where
  carrier : Finset (PositiveRoot P b)
  incomparable : ∀ x ∈ carrier, ∀ y ∈ carrier, x ≠ y →
    ¬ RootLE P b x y ∧ ¬ RootLE P b y x

/-- Panyushev's conjecture: for every irreducible crystallographic root
system, the positive-root poset admits an involution on antichains sending
size `k` to size `n-k`, where `n` is the number of simple roots. -/
theorem main :
    ∃ f : Antichain P b → Antichain P b, Function.Involutive f ∧
      ∀ A, ((f A).carrier.card : ℤ) = (b.support.card : ℤ) - A.carrier.card := by
  sorry

end OMA.S_mo_331431
