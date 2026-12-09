import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Powerset

/-- The translates of `S` by `T` partition the integers. For a given `z`,
    the translation associated with a tile point `s` is `z - s`. -/
def BKTTileCount.Tiles (S : Finset ℤ) : Prop :=
  ∃ T : Set ℤ, ∀ z : ℤ, ∃! s : ℤ, s ∈ S ∧ z - s ∈ T

/-- Each subset of `M` that tiles the integers contributes once. -/
noncomputable def BKTTileCount.count (M : Finset ℤ) : ℕ := by
  classical
  exact (M.powerset.filter BKTTileCount.Tiles).card

/-- Benjamini–Kozma–Tzalik, arXiv:2303.07956v2, Question 8, first subquestion.
    The threshold for the bound is uniform over all ambient sets of size `n`. -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ M : Finset ℤ, M.card = n →
      (BKTTileCount.count M : ℝ) ≤ (Real.rpow 3 (1 / 3) + ε) ^ n
