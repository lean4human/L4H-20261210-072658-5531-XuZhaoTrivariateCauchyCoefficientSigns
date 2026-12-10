import Mathlib

open Filter
open scoped BigOperators Topology

/-- The sum of reciprocal weights over strict positive tuples with largest index at most N. -/
noncomputable def xuZhaoHarmonic : List ℕ+ → ℕ → ℝ
  | [], _ => 1
  | k :: ks, N =>
      ∑ m ∈ Finset.range N, xuZhaoHarmonic ks m / ((m + 1 : ℕ) : ℝ) ^ (k : ℕ)

def xuZhaoDepth (tail : List ℕ+) : ℕ := tail.length + 1

/-- The coefficient of x^(n+d) in the multiple polylogarithm of depth d. -/
noncomputable def xuZhaoNormalizedCoeff (head : ℕ+) (tail : List ℕ+) (n : ℕ) : ℝ :=
  xuZhaoHarmonic tail (n + tail.length) / ((n + xuZhaoDepth tail : ℕ) : ℝ) ^ (head : ℕ)

/-- The reciprocal power of the series after removing x^d. -/
noncomputable def xuZhaoReciprocal (head : ℕ+) (tail : List ℕ+) (ell : ℕ+) :
    PowerSeries ℝ :=
  ((PowerSeries.mk (xuZhaoNormalizedCoeff head tail)) ^ (ell : ℕ))⁻¹

/-- Ordinary coefficient after multiplication by (1-x)^(-j). -/
noncomputable def xuZhaoSmoothedCoeff (p : PowerSeries ℝ) (j n : ℕ) : ℝ :=
  PowerSeries.coeff n ((PowerSeries.invOneSubPow ℝ j).val * p)

/-- The strict multiple zeta sum for an admissible composition, grouped by largest index. -/
noncomputable def xuZhaoZeta (head : ℕ+) (tail : List ℕ+) : ℝ :=
  ∑' n : ℕ, xuZhaoNormalizedCoeff head tail n

/-- Xu and Zhao, arXiv:2609.11072v1, Conjecture 1.3. -/
def wishpool_target_prop : Prop :=
  ∀ (head : ℕ+) (tail : List ℕ+) (ell : ℕ+),
    (∀ᶠ n : ℕ in atTop, PowerSeries.coeff n (xuZhaoReciprocal head tail ell) < 0) ∧
    (∀ j : ℕ, 1 ≤ j → ∀ᶠ n : ℕ in atTop,
      0 < xuZhaoSmoothedCoeff (xuZhaoReciprocal head tail ell) j n) ∧
    (1 < (head : ℕ) → ∀ j : ℕ, 1 ≤ j → ∀ᶠ n : ℕ in atTop,
      (xuZhaoZeta head tail)⁻¹ ^ (ell : ℕ) * (Nat.choose (n + j - 1) n : ℝ) <
        xuZhaoSmoothedCoeff (xuZhaoReciprocal head tail ell) j n)
