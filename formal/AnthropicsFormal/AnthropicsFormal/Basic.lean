import Mathlib

/-!
# Finite self-location models

Statement file for the anthropics project (see `docs/problem.md`, notes 001/002).

* `Model`: finite worlds, prior, number of observers with my evidence `nE`,
  reference-class size `nR`.
* Unnormalised posterior weights for SIA, SSA and existence-only conditioning.
* `sia_eq_ssa_tilted`: SIA = SSA run on a prior tilted by reference-class size.
* Multiverse Bayes factors (Isaacs–Hawthorne–Russell 2022): the SSA / existence-only
  factor `(1 - (1-p)^n)/p` lies in `[1, n]`, so it never exceeds SIA's factor `n`,
  and it is bounded by `1/p` (saturation).
* `brier_minimizer`: for any aggregation weights, the credence minimising the
  weighted Brier loss is the normalised weight. SIA and SSA are the two
  calibrated answers for two different aggregation rules (definitional split).
* `kbridge`: the description-length bridge of note 002 §4.
-/

namespace Anthropics

open Finset

/-- A finite anthropic model over a finite set of worlds `W`. -/
structure Model (W : Type*) where
  prior : W → ℝ
  prior_nonneg : ∀ w, 0 ≤ prior w
  /-- observers (or observer-moments) with exactly my evidence -/
  nE : W → ℕ
  /-- size of the reference class -/
  nR : W → ℕ
  nE_le_nR : ∀ w, nE w ≤ nR w

variable {W : Type*}

/-- SIA weight: prior × number of observers with my evidence. -/
def siaW (M : Model W) (w : W) : ℝ := M.prior w * M.nE w

/-- SSA weight: prior × fraction of the reference class that has my evidence. -/
noncomputable def ssaW (M : Model W) (w : W) : ℝ := M.prior w * ((M.nE w : ℝ) / M.nR w)

/-- Existence-only weight (SSA with narrow reference class; deterministic FNC). -/
noncomputable def existW (M : Model W) (w : W) : ℝ :=
  if 0 < M.nE w then M.prior w else 0

/-- Posterior probability of a hypothesis `G` (a set of worlds) under weight `f`. -/
noncomputable def post [Fintype W] (f : W → ℝ) (G : Finset W) : ℝ :=
  (∑ w ∈ G, f w) / ∑ w, f w

/-- **SIA is SSA applied to a population-tilted prior.**
The SIA weight equals the SSA weight computed with prior `prior w * nR w`. -/
theorem sia_eq_ssa_tilted (M : Model W) (w : W) :
    siaW M w = (M.prior w * M.nR w) * ((M.nE w : ℝ) / M.nR w) := by
  unfold siaW
  rcases Nat.eq_zero_or_pos (M.nR w) with h | h
  · have hE : M.nE w = 0 := by have := M.nE_le_nR w; omega
    simp [h, hE]
  · have : (M.nR w : ℝ) ≠ 0 := by exact_mod_cast h.ne'
    field_simp

/-- With the narrow reference class (`nR = nE`), SSA is existence-only conditioning. -/
theorem ssa_narrow_eq_exist (M : Model W) (h : ∀ w, M.nR w = M.nE w) (w : W) :
    ssaW M w = existW M w := by
  unfold ssaW existW
  rw [h w]
  split_ifs with hpos
  · have : (M.nE w : ℝ) ≠ 0 := by exact_mod_cast hpos.ne'
    rw [div_self this, mul_one]
  · have : M.nE w = 0 := by omega
    simp [this]

/-! ## Multiverse Bayes factors -/

/-- Chance that at least one of `n` independent universes is life-permitting,
each with chance `p`. -/
def atLeastOne (p : ℝ) (n : ℕ) : ℝ := 1 - (1 - p) ^ n

/-- Bernoulli: `1 - (1-p)^n ≤ n p`. -/
theorem atLeastOne_le_mul (p : ℝ) (_hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℕ) :
    atLeastOne p n ≤ n * p := by
  unfold atLeastOne
  have h := one_add_mul_le_pow (a := -p) (by linarith) n
  rw [← sub_eq_add_neg] at h
  nlinarith

/-- For `n ≥ 1`, `p ≤ 1 - (1-p)^n`. -/
theorem le_atLeastOne (p : ℝ) (_hp0 : 0 ≤ p) (hp1 : p ≤ 1) {n : ℕ} (hn : 1 ≤ n) :
    p ≤ atLeastOne p n := by
  unfold atLeastOne
  have h : (1 - p) ^ n ≤ (1 - p) ^ 1 :=
    pow_le_pow_of_le_one (by linarith) (by linarith) hn
  simp at h
  linarith

theorem atLeastOne_le_one (p : ℝ) (_hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℕ) :
    atLeastOne p n ≤ 1 := by
  unfold atLeastOne
  have : 0 ≤ (1 - p) ^ n := pow_nonneg (by linarith) n
  linarith

/-- **SSA / existence-only multiverse factor lies in `[1, n]`.**
Multiverse support from fine-tuned life under SSA never exceeds SIA's factor `n`,
and is at least 1 (fine-tuning never disconfirms the multiverse). -/
theorem ssa_factor_bounds (p : ℝ) (hp0 : 0 < p) (hp1 : p ≤ 1) {n : ℕ} (hn : 1 ≤ n) :
    1 ≤ atLeastOne p n / p ∧ atLeastOne p n / p ≤ n := by
  constructor
  · rw [le_div_iff₀ hp0]; simpa using le_atLeastOne p hp0.le hp1 hn
  · rw [div_le_iff₀ hp0]; exact atLeastOne_le_mul p hp0.le hp1 n

/-- **Saturation**: the SSA / existence-only factor is bounded by `1/p`
however many universes there are. -/
theorem ssa_factor_saturates (p : ℝ) (hp0 : 0 < p) (hp1 : p ≤ 1) (n : ℕ) :
    atLeastOne p n / p ≤ 1 / p :=
  div_le_div_of_nonneg_right (atLeastOne_le_one p hp0.le hp1 n) hp0.le

/-! ## Calibration: which credence minimises aggregated Brier loss -/

/-- **Weighted Brier minimiser.** If observers in `H`-worlds carry total weight `A`
and observers in non-`H` worlds carry total weight `B`, the credence in `H`
minimising `A (1-q)^2 + B q^2` is `A / (A + B)`.
With weights `prior × nE` this is the SIA posterior (sum the loss over every
observer with my evidence); with weights `prior × nE / nR` it is the SSA
posterior (average the loss within each world). Each principle is the
calibrated answer to a different question. -/
theorem brier_minimizer (A B q : ℝ) (hAB : 0 < A + B) :
    A * (1 - A / (A + B)) ^ 2 + B * (A / (A + B)) ^ 2 ≤ A * (1 - q) ^ 2 + B * q ^ 2 := by
  have key : A * (1 - q) ^ 2 + B * q ^ 2 =
      (A + B) * (q - A / (A + B)) ^ 2 +
        (A * (1 - A / (A + B)) ^ 2 + B * (A / (A + B)) ^ 2) := by
    field_simp
    ring
  rw [key]
  have : 0 ≤ (A + B) * (q - A / (A + B)) ^ 2 := mul_nonneg hAB.le (sq_nonneg _)
  linarith

/-! ## Description-length bridge (note 002 §4) -/

/-- **K-bridge.** Hypothesis `Ind` (indifferent laws) has prior `2^(-k0)` and gives
life-permitting physics with chance `p`. Hypothesis `G` (life-directed law) costs
`kobs + c` extra bits and gives it with chance 1. Then `G` has higher posterior
iff `kobs + c < log₂ (1/p)`. -/
theorem kbridge (k0 kobs c p : ℝ) (hp0 : 0 < p) :
    (2 : ℝ) ^ (-k0) * p < (2 : ℝ) ^ (-(k0 + kobs + c)) * 1 ↔
      kobs + c < Real.logb 2 (1 / p) := by
  have hp : (2 : ℝ) ^ (Real.logb 2 p) = p := Real.rpow_logb (by norm_num) (by norm_num) hp0
  have hl : (2 : ℝ) ^ (-k0) * p = (2 : ℝ) ^ (-k0 + Real.logb 2 p) := by
    rw [Real.rpow_add (by norm_num), hp]
  rw [mul_one, hl, Real.rpow_lt_rpow_left_iff (by norm_num : (1:ℝ) < 2), one_div, Real.logb_inv]
  constructor <;> intro h <;> linarith

end Anthropics
