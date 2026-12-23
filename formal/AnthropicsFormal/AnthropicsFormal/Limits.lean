import Mathlib

/-!
# Limitation theorems for anthropic reasoning

Lean companion to `notes/original/003_impossibility_theorems.md` (labels I1, I2, I4, I7)
and `notes/debates/ssa_vs_sia/verdict.md` (§2.1 trilemma, §3.4 Q5d).

* `posterior`: Bayes on a finite hypothesis space (prior × likelihood / normaliser).
* I1 `count_profile_invariance`: count-based likelihoods see a hypothesis only through
  the distribution it induces on count profiles. Corollaries: `mechanism_blind_posterior`,
  `accompanying_likelihood_eq`, `accompanying_factor_one`.
* I2 `mimic_likelihood_eq`, `mimic_posterior_cross`, `mimic_posterior_ratio`,
  `mimic_ceiling`: no evidence moves God against God's mimic.
* Trilemma `count_rule_trilemma` (+ tightness: SIA, SSA, CC each satisfy exactly two).
* Q5d sign lemmas.
* I4 `aim_without_aimer`: under a `2^(-K)` prior the personal God is dominated by
  `K_A - c` bits, *given* the description-length inequality as a hypothesis.
* I7 `rearrangement`: for every `r ∈ [0,1]` there is an enumeration of two disjoint
  countably infinite sets whose limiting fraction of the first is `r`.
-/

namespace Anthropics.Limits

open Finset

/-! ## Bayes on a finite hypothesis space -/

section Bayes

variable {ι : Type*} [Fintype ι]

/-- Posterior of hypothesis `i` from prior weights `π` and likelihoods `L`:
`π i * L i / Σ_j π j * L j`. (Prior need not be normalised.) -/
noncomputable def posterior (π L : ι → ℝ) (i : ι) : ℝ :=
  π i * L i / ∑ j, π j * L j

/-- Equal likelihoods ⇒ posterior odds = prior odds, in cross-multiplied form
(`post i · π j = post j · π i`). Needs no positivity assumptions. -/
theorem posterior_cross_of_lik_eq (π L : ι → ℝ) {i j : ι} (h : L i = L j) :
    posterior π L i * π j = posterior π L j * π i := by
  unfold posterior
  rw [h]
  ring

/-- Equal likelihoods ⇒ posterior ratio = prior ratio (division form). -/
theorem posterior_ratio_of_lik_eq (π L : ι → ℝ) {i j : ι} (h : L i = L j)
    (hπ : π j ≠ 0) (hL : L j ≠ 0) (hZ : ∑ k, π k * L k ≠ 0) :
    posterior π L i / posterior π L j = π i / π j := by
  unfold posterior
  rw [h, div_div_div_cancel_right₀ hZ, mul_div_mul_right _ _ hL]

/-- **Ceiling.** If `g ≠ m` have equal likelihoods (all priors and likelihoods
nonnegative), then `post g ≤ π g / (π g + π m)`, whatever the likelihoods are. -/
theorem posterior_le_ceiling (π L : ι → ℝ) (hπ : ∀ i, 0 ≤ π i) (hL : ∀ i, 0 ≤ L i)
    {g m : ι} (hgm : g ≠ m) (h : L g = L m) (hpos : 0 < π g + π m) :
    posterior π L g ≤ π g / (π g + π m) := by
  unfold posterior
  have hpair : π g * L g + π m * L m ≤ ∑ j, π j * L j := by
    have := Finset.sum_le_sum_of_subset_of_nonneg (s := {g, m}) (t := univ)
      (f := fun j => π j * L j) (subset_univ _) (fun j _ _ => mul_nonneg (hπ j) (hL j))
    rwa [Finset.sum_pair hgm] at this
  have hbound : (π g + π m) * L g ≤ ∑ j, π j * L j := by
    rw [h] at hpair ⊢; nlinarith
  rcases (hL g).eq_or_lt with h0 | h0
  · rw [← h0, mul_zero, zero_div]; exact div_nonneg (hπ g) hpos.le
  · have hZ : 0 < ∑ j, π j * L j := lt_of_lt_of_le (mul_pos hpos h0) hbound
    rw [div_le_div_iff₀ hZ hpos]
    nlinarith [mul_le_mul_of_nonneg_left hbound (hπ g)]

end Bayes

/-! ## I1. Count-profile invariance (mechanism-blindness) -/

section CountProfile

variable {α : Type*} [DecidableEq α]

/-- Pushforward of world weights `D` along the count map `c`, evaluated at profile `x`:
total weight of worlds with count profile `x`. -/
def pushforward {W : Type*} [Fintype W] (D : W → ℝ) (c : W → α) (x : α) : ℝ :=
  ∑ w ∈ univ.filter (fun w => c w = x), D w

/-- Count-based-rule likelihood `L_f(H) = E_{w∼D_H}[f(c w)] = Σ_w D w · f (c w)`.
SIA: `f = n_E`; SSA_R: `f = n_E / n_R`; CC: `f = 1[n_E > 0]`; FNC: `f = 1 - (1-ε)^{n_E}`. -/
def cbrLik {W : Type*} [Fintype W] (D : W → ℝ) (c : W → α) (f : α → ℝ) : ℝ :=
  ∑ w, D w * f (c w)

/-- A CBR likelihood is a sum over count profiles of pushforward weight × `f`. -/
theorem cbrLik_eq_sum_pushforward {W : Type*} [Fintype W] (D : W → ℝ) (c : W → α)
    (f : α → ℝ) (S : Finset α) (hS : ∀ w, c w ∈ S) :
    cbrLik D c f = ∑ x ∈ S, pushforward D c x * f x := by
  unfold cbrLik pushforward
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ) (t := S) (g := c) (fun w _ => hS w)]
  refine Finset.sum_congr rfl (fun x _ => ?_)
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl (fun w hw => ?_)
  rw [(Finset.mem_filter.1 hw).2]

/-- **I1, count-profile invariance.** Two hypotheses (possibly over different world
types) that induce the same distribution over count profiles get the same likelihood
under *every* count-based rule `f`. Teleology vs selection, God vs multiverse: if the
count distributions agree, no anthropic principle separates them. -/
theorem count_profile_invariance {W₁ W₂ : Type*} [Fintype W₁] [Fintype W₂]
    (D₁ : W₁ → ℝ) (D₂ : W₂ → ℝ) (c₁ : W₁ → α) (c₂ : W₂ → α)
    (h : ∀ x, pushforward D₁ c₁ x = pushforward D₂ c₂ x) (f : α → ℝ) :
    cbrLik D₁ c₁ f = cbrLik D₂ c₂ f := by
  rw [cbrLik_eq_sum_pushforward D₁ c₁ f (univ.image c₁ ∪ univ.image c₂) (by intro w; simp),
    cbrLik_eq_sum_pushforward D₂ c₂ f (univ.image c₁ ∪ univ.image c₂) (by intro w; simp)]
  exact Finset.sum_congr rfl (fun x _ => by rw [h x])

/-- **I1, posterior form (mechanism-blindness).** Finite hypothesis space, hypothesis
`i` has world distribution `D i`, count profile `c w = (n_E w, n_R w)` (or anything).
If `i` and `j` push forward to the same count-profile distribution, then for every
count-based rule their posterior odds equal their prior odds. -/
theorem mechanism_blind_posterior {ι W : Type*} [Fintype ι] [Fintype W]
    (π : ι → ℝ) (D : ι → W → ℝ) (c : W → α) (f : α → ℝ) {i j : ι}
    (h : ∀ x, pushforward (D i) c x = pushforward (D j) c x) :
    posterior π (fun k => cbrLik (D k) c f) i * π j =
      posterior π (fun k => cbrLik (D k) c f) j * π i :=
  posterior_cross_of_lik_eq π _ (count_profile_invariance _ _ _ _ h f)

/-- **I1 corollary, accompanying G.** Worlds `W'` describe physics *and* whether `G`
holds; `proj : W' → W` forgets `G`. Counts depend only on the physics (`c ∘ proj`).
If hypothesis `G` (distribution `DG` on `W'`) has the same physical marginal as `H`
(distribution `DH` on `W`), every count-based likelihood is the same. -/
theorem accompanying_likelihood_eq {W W' : Type*} [Fintype W] [Fintype W'] [DecidableEq W]
    (proj : W' → W) (DG : W' → ℝ) (DH : W → ℝ)
    (hmarg : ∀ w, ∑ w' ∈ univ.filter (fun w' => proj w' = w), DG w' = DH w)
    (c : W → α) (f : α → ℝ) :
    cbrLik DG (c ∘ proj) f = cbrLik DH c f := by
  unfold cbrLik
  rw [← Finset.sum_fiberwise (s := univ) (g := proj)]
  refine Finset.sum_congr rfl (fun w _ => ?_)
  rw [← hmarg w, Finset.sum_mul]
  refine Finset.sum_congr rfl (fun w' hw' => ?_)
  rw [Function.comp_apply, (Finset.mem_filter.1 hw').2]

/-- **I1 corollary (verdict R3): an accompanying G gets Bayes factor exactly 1**
under every count-based rule. -/
theorem accompanying_factor_one {W W' : Type*} [Fintype W] [Fintype W'] [DecidableEq W]
    (proj : W' → W) (DG : W' → ℝ) (DH : W → ℝ)
    (hmarg : ∀ w, ∑ w' ∈ univ.filter (fun w' => proj w' = w), DG w' = DH w)
    (c : W → α) (f : α → ℝ) (hH : cbrLik DH c f ≠ 0) :
    cbrLik DG (c ∘ proj) f / cbrLik DH c f = 1 := by
  rw [accompanying_likelihood_eq proj DG DH hmarg c f]
  exact div_self hH

end CountProfile

/-! ## I2. The mimic theorem -/

section Mimic

variable {ι W : Type*} [Fintype ι] [Fintype W]

/-- General-evidential-rule likelihood `L(H) = Σ_w D_H w · g w` for an arbitrary
evidence function `g : W → ℝ` (counts, experiential content, physics: anything). -/
def gerLik (D : W → ℝ) (g : W → ℝ) : ℝ := ∑ w, D w * g w

/-- Every count-based rule is a general evidential rule with `g = f ∘ c`. -/
theorem cbrLik_eq_gerLik {α : Type*} (D : W → ℝ) (c : W → α) (f : α → ℝ) :
    cbrLik D c f = gerLik D (f ∘ c) := rfl

/-- **I2, mimic: equal likelihood.** If God-hypothesis `G` and its mimic `M`
(same world distribution, read as brute law) have `D G = D M`, then every possible
evidence function gives them the same likelihood. -/
theorem mimic_likelihood_eq (D : ι → W → ℝ) {G M : ι} (h : D G = D M) (g : W → ℝ) :
    gerLik (D G) g = gerLik (D M) g := by
  rw [h]

/-- **I2, mimic: posterior odds = prior odds** (cross-multiplied, no side conditions),
for any evidence whatsoever. -/
theorem mimic_posterior_cross (π : ι → ℝ) (D : ι → W → ℝ) (g : W → ℝ) {G M : ι}
    (h : D G = D M) :
    posterior π (fun i => gerLik (D i) g) G * π M =
      posterior π (fun i => gerLik (D i) g) M * π G :=
  posterior_cross_of_lik_eq π _ (mimic_likelihood_eq D h g)

/-- **I2, mimic: `P(G|E) / P(M_G|E) = P(G) / P(M_G)`** (division form). -/
theorem mimic_posterior_ratio (π : ι → ℝ) (D : ι → W → ℝ) (g : W → ℝ) {G M : ι}
    (h : D G = D M) (hπ : π M ≠ 0) (hL : gerLik (D M) g ≠ 0)
    (hZ : ∑ k, π k * gerLik (D k) g ≠ 0) :
    posterior π (fun i => gerLik (D i) g) G / posterior π (fun i => gerLik (D i) g) M =
      π G / π M :=
  posterior_ratio_of_lik_eq π _ (mimic_likelihood_eq D h g) hπ hL hZ

/-- **I2, ceiling.** If the hypothesis space contains both `G` and its mimic `M`, then
for any nonnegative evidence function, `P(G | E) ≤ P(G) / (P(G) + P(M))`. No evidence,
anthropic or otherwise, pushes God above its prior share against its mimic. -/
theorem mimic_ceiling (π : ι → ℝ) (hπ : ∀ i, 0 ≤ π i) (D : ι → W → ℝ)
    (hD : ∀ i w, 0 ≤ D i w) (g : W → ℝ) (hg : ∀ w, 0 ≤ g w) {G M : ι} (hGM : G ≠ M)
    (h : D G = D M) (hpos : 0 < π G + π M) :
    posterior π (fun i => gerLik (D i) g) G ≤ π G / (π G + π M) :=
  posterior_le_ceiling π _ hπ
    (fun i => Finset.sum_nonneg (fun w _ => mul_nonneg (hD i w) (hg w))) hGM
    (mimic_likelihood_eq D h g) hpos

end Mimic

/-! ## Trilemma (verdict §2.1)

Faithful formalisation choices (documented):
* A count rule is `f : ℕ → ℕ → ℝ`, `f a b` = weight of a world with `n_E = a`, `n_R = b`.
  Only arguments with `a ≤ b` are constrained.
* (i) `NoHeadCountBoost`: some natural `k > 1` and threshold `a₀` with
  `f (k a) (k b) = f a b` for all `a₀ ≤ a ≤ b`. (Counts are naturals, so `k ∈ ℕ`.)
* (ii) `Locality`: `f a b = f a b'` whenever `a ≤ b` and `a ≤ b'`.
* (iii) `BigWorldDiscrimination`: some `N₀` with `a ↦ f a N` strictly increasing on
  `[0, N]` for every `N ≥ N₀`.
The proof only uses (i) at one diagonal point `(a, a)`, (ii) twice, and (iii) at one
pair, so the impossibility is robust to weakening each desideratum.
-/

section Trilemma

/-- (i) No head-count boost: scaling both counts by some `k > 1` leaves the weight
unchanged for all large `a ≤ b`. -/
def NoHeadCountBoost (f : ℕ → ℕ → ℝ) : Prop :=
  ∃ k : ℕ, 1 < k ∧ ∃ a₀ : ℕ, ∀ a b, a₀ ≤ a → a ≤ b → f (k * a) (k * b) = f a b

/-- (ii) Locality: adding dead centers (raising `n_R`) never changes the weight. -/
def Locality (f : ℕ → ℕ → ℝ) : Prop :=
  ∀ a b b', a ≤ b → a ≤ b' → f a b = f a b'

/-- (iii) Big-world discrimination: at fixed large `n_R = N`, the weight is strictly
increasing in `n_E` on `[0, N]`. -/
def BigWorldDiscrimination (f : ℕ → ℕ → ℝ) : Prop :=
  ∃ N₀ : ℕ, ∀ N, N₀ ≤ N → StrictMonoOn (fun a => f a N) (Set.Icc 0 N)

/-- **Count-rule trilemma (verdict §2.1).** No count-based rule has all three of
(i) no head-count boost, (ii) locality, (iii) big-world discrimination.
SIA drops (i), SSA-broad drops (ii), CC / SSA-narrow drops (iii). -/
theorem count_rule_trilemma (f : ℕ → ℕ → ℝ) :
    ¬ (NoHeadCountBoost f ∧ Locality f ∧ BigWorldDiscrimination f) := by
  rintro ⟨⟨k, hk, a₀, hi⟩, hii, ⟨N₀, hiii⟩⟩
  set a := max a₀ 1 with ha
  set N := max N₀ (k * a) with hN
  have ha1 : 1 ≤ a := le_max_right _ _
  have hlt : a < k * a := lt_mul_left (by omega) hk
  have hkaN : k * a ≤ N := le_max_right _ _
  have h1 : f (k * a) (k * a) = f a a := hi a a (le_max_left _ _) le_rfl
  have h2 : f a a = f a N := hii a a N le_rfl (by omega)
  have h3 : f (k * a) (k * a) = f (k * a) N := hii _ _ _ le_rfl hkaN
  have h4 : f a N < f (k * a) N :=
    hiii N (le_max_left _ _) ⟨Nat.zero_le _, by omega⟩ ⟨Nat.zero_le _, hkaN⟩ hlt
  linarith

/-- SIA weight `f a b = a`. -/
def siaRule (a _b : ℕ) : ℝ := a

/-- SSA weight `f a b = a / b`. -/
noncomputable def ssaRule (a b : ℕ) : ℝ := (a : ℝ) / b

/-- CC / SSA-narrow / existence-only weight `f a b = 1[a > 0]`. -/
noncomputable def ccRule (a _b : ℕ) : ℝ := if 0 < a then 1 else 0

/-- **Trilemma tightness, SIA**: satisfies (ii) and (iii), violates (i). -/
theorem sia_trilemma_profile :
    ¬ NoHeadCountBoost siaRule ∧ Locality siaRule ∧ BigWorldDiscrimination siaRule := by
  refine ⟨?_, fun _ _ _ _ _ => rfl, ⟨0, fun N _ => ?_⟩⟩
  · rintro ⟨k, hk, a₀, hi⟩
    have h := hi (max a₀ 1) (max a₀ 1) (le_max_left _ _) le_rfl
    simp only [siaRule, Nat.cast_mul] at h
    have h1 : (1 : ℝ) ≤ (max a₀ 1 : ℕ) := by exact_mod_cast le_max_right a₀ 1
    have hk' : (1 : ℝ) < k := by exact_mod_cast hk
    nlinarith
  · intro x _ y _ hxy
    simp only [siaRule]
    exact_mod_cast hxy

/-- **Trilemma tightness, SSA**: satisfies (i) and (iii), violates (ii). -/
theorem ssa_trilemma_profile :
    NoHeadCountBoost ssaRule ∧ ¬ Locality ssaRule ∧ BigWorldDiscrimination ssaRule := by
  refine ⟨⟨2, by norm_num, 0, fun a b _ _ => ?_⟩, fun h => ?_, ⟨1, fun N hN => ?_⟩⟩
  · simp only [ssaRule, Nat.cast_mul]
    exact mul_div_mul_left _ _ (by norm_num)
  · have := h 1 1 2 le_rfl (by norm_num)
    simp [ssaRule] at this
    norm_num at this
  · intro x _ y _ hxy
    simp only [ssaRule]
    have : (0 : ℝ) < N := by exact_mod_cast hN
    exact div_lt_div_of_pos_right (by exact_mod_cast hxy) this

/-- **Trilemma tightness, CC**: satisfies (i) and (ii), violates (iii). -/
theorem cc_trilemma_profile :
    NoHeadCountBoost ccRule ∧ Locality ccRule ∧ ¬ BigWorldDiscrimination ccRule := by
  refine ⟨⟨2, by norm_num, 1, fun a b ha _ => ?_⟩, fun _ _ _ _ _ => rfl, ?_⟩
  · simp only [ccRule]
    rw [if_pos (by omega), if_pos (by omega)]
  · rintro ⟨N₀, h⟩
    have := h (max N₀ 2) (le_max_left _ _) (a := 1) (b := 2)
      ⟨Nat.zero_le _, by omega⟩ ⟨Nat.zero_le _, by omega⟩ (by norm_num)
    simp [ccRule] at this

end Trilemma

/-! ## Q5d sign lemmas (verdict §3.4)

Same physical world, theories differ in which centers exist.
`b` biological E-copies, `o` other non-E centers in R, `s` non-biological E-copies
(functionalism F only), `d` non-E digital minds (F only), `m` micro-subjects
(panpsychism Π only). Baseline B (biological naturalism): `n_E = b`, `n_R = b + o`.
SSA-broad likelihood ratio = `(n_E/n_R)_T / (n_E/n_R)_B`; SIA ratio = `n_E,T / n_E,B`.
Counts are taken as deterministic (not expectations over a physical prior).
-/

section Q5d

/-- **Q5d, SSA-broad vs functionalism (verdict §3.4).** With `n_E,F = b + s`,
`n_R,F = b + s + d + o`: the SSA-broad likelihood ratio F : B exceeds 1 iff `b d < s o`. -/
theorem q5d_ssa_functionalism_gt_one (b o s d : ℝ) (hb : 0 < b) (ho : 0 ≤ o)
    (hs : 0 ≤ s) (hd : 0 ≤ d) :
    1 < ((b + s) / (b + s + d + o)) / (b / (b + o)) ↔ b * d < s * o := by
  have h1 : 0 < b + o := by linarith
  have h2 : 0 < b + s + d + o := by linarith
  rw [one_lt_div (div_pos hb h1), div_lt_div_iff₀ h1 h2]
  constructor <;> intro h <;> nlinarith

/-- **Q5d, SSA-broad disfavours functionalism iff `s o < b d`.** -/
theorem q5d_ssa_functionalism_lt_one (b o s d : ℝ) (hb : 0 < b) (ho : 0 ≤ o)
    (hs : 0 ≤ s) (hd : 0 ≤ d) :
    ((b + s) / (b + s + d + o)) / (b / (b + o)) < 1 ↔ s * o < b * d := by
  have h1 : 0 < b + o := by linarith
  have h2 : 0 < b + s + d + o := by linarith
  rw [div_lt_one (div_pos hb h1), div_lt_div_iff₀ h2 h1]
  constructor <;> intro h <;> nlinarith

/-- The sign condition in ratio form: `b d < s o ↔ d / o < s / b` (for `b, o > 0`).
"Sim-copies of me outnumber bio copies by more than extra non-E digital minds outnumber
baseline non-E minds." -/
theorem q5d_sign_ratio_form (b o s d : ℝ) (hb : 0 < b) (ho : 0 < o) :
    b * d < s * o ↔ d / o < s / b := by
  rw [div_lt_div_iff₀ ho hb]
  constructor <;> intro h <;> linarith

/-- **Q5d corollary.** If the reference class is human-like only (`o = 0`) and F adds
any non-E digital minds (`d > 0`), SSA disfavours functionalism. -/
theorem q5d_ssa_functionalism_human_R (b s d : ℝ) (hb : 0 < b) (hs : 0 ≤ s) (hd : 0 < d) :
    ((b + s) / (b + s + d + 0)) / (b / (b + 0)) < 1 :=
  (q5d_ssa_functionalism_lt_one b 0 s d hb le_rfl hs hd.le).2 (by nlinarith)

/-- **Q5d, SIA vs functionalism.** SIA ratio `(b + s) / b ≥ 1`, strictly iff `s > 0`. -/
theorem q5d_sia_functionalism (b s : ℝ) (hb : 0 < b) (hs : 0 ≤ s) :
    1 ≤ (b + s) / b ∧ (1 < (b + s) / b ↔ 0 < s) := by
  refine ⟨by rw [le_div_iff₀ hb]; linarith, ?_⟩
  rw [one_lt_div hb]
  constructor <;> intro h <;> linarith

/-- **Q5d, SSA-broad vs panpsychism.** With micro-subjects in R:
LR(Π : B) = `(b + o) / (b + o + m) < 1` iff `m > 0`. -/
theorem q5d_ssa_panpsychism (b o m : ℝ) (hbo : 0 < b + o) (hm : 0 ≤ m) :
    (b + o) / (b + o + m) < 1 ↔ 0 < m := by
  rw [div_lt_one (by linarith)]
  constructor <;> intro h <;> linarith

/-- The panpsychism LR is exactly the ratio of SSA fractions `(b/(b+o+m)) / (b/(b+o))`. -/
theorem q5d_ssa_panpsychism_eq (b o m : ℝ) (hb : 0 < b) (ho : 0 ≤ o) (hm : 0 ≤ m) :
    (b / (b + o + m)) / (b / (b + o)) = (b + o) / (b + o + m) := by
  have h1 : b + o ≠ 0 := by linarith
  have h2 : b + o + m ≠ 0 := by linarith
  field_simp

/-- **Q5d, liberal functionalism** (extra non-E minds `x > 0` in R, no new E-copies):
SSA-broad ratio `< 1`. -/
theorem q5d_ssa_liberal_functionalism (b o x : ℝ) (hb : 0 < b) (ho : 0 ≤ o) (hx : 0 < x) :
    (b / (b + o + x)) / (b / (b + o)) < 1 := by
  rw [div_lt_one (div_pos hb (by linarith))]
  exact div_lt_div_of_pos_left hb (by linarith) (by linarith)

end Q5d

/-! ## I4. The aim without the aimer (abstract) -/

section AimWithoutAimer

/-- **I4 bookkeeping: where the inequality comes from.** Suppose, in some description
language with complexity `K`,
* personal God: `K_P ≥ K_A + K_V + K(L | V, A) − c₁` (agent, values, then laws);
* impersonal telos: `K_I ≤ K_V + K(L | V) + c₂` (values, then laws);
* the agent chooses as a function of `V`: `K(L | V, A) ≥ K(L | V) − c₃`.
Then `K_P ≥ K_I + K_A − (c₁ + c₂ + c₃)`. Pure linear arithmetic: all content is in the
three hypotheses, which are *not* theorems of algorithmic information theory here. -/
theorem personal_ge_impersonal (KP KI KA KV KLVA KLV c₁ c₂ c₃ : ℝ)
    (hP : KA + KV + KLVA - c₁ ≤ KP) (hI : KI ≤ KV + KLV + c₂)
    (hchoice : KLV - c₃ ≤ KLVA) :
    KI + KA - (c₁ + c₂ + c₃) ≤ KP := by
  linarith

/-- **I4, aim without aimer (abstract).** Finite hypothesis space, description-length
prior `π i = 2^(−K i)`, nonnegative likelihoods. If the personal-God hypothesis `p` is
at least `K_A − c` bits longer than the impersonal-telos hypothesis `q`
(`K q + K_A − c ≤ K p`) and predicts the data no better (`L p ≤ L q`), then
`P(p | E) ≤ 2^(c − K_A) · P(q | E)`.
Honesty note: the theorem is a two-line consequence of its hypotheses. The real claim
of I4 is the hypothesis `hK` (see `personal_ge_impersonal`), which depends on the agent
choosing as a function of its values and on `K` behaving like Kolmogorov complexity. -/
theorem aim_without_aimer {ι : Type*} [Fintype ι] (K L : ι → ℝ) (hL : ∀ i, 0 ≤ L i)
    {p q : ι} (KA c : ℝ) (hK : K q + KA - c ≤ K p) (hlik : L p ≤ L q) :
    posterior (fun i => (2 : ℝ) ^ (-K i)) L p ≤
      (2 : ℝ) ^ (c - KA) * posterior (fun i => (2 : ℝ) ^ (-K i)) L q := by
  unfold posterior
  have hZ : 0 ≤ ∑ j, (2 : ℝ) ^ (-K j) * L j :=
    Finset.sum_nonneg (fun j _ => mul_nonneg (Real.rpow_nonneg (by norm_num) _) (hL j))
  rw [← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ hZ
  have hexp : (2 : ℝ) ^ (-K p) ≤ (2 : ℝ) ^ (c - KA) * (2 : ℝ) ^ (-K q) := by
    rw [← Real.rpow_add (by norm_num)]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
  rw [← mul_assoc]
  exact mul_le_mul hexp hlik (hL p)
    (mul_nonneg (Real.rpow_nonneg (by norm_num) _) (Real.rpow_nonneg (by norm_num) _))

/-- **I4, strict form.** If the agent machinery costs more than the slack (`c < K_A`)
and the impersonal telos has positive posterior, the personal God has strictly smaller
posterior. -/
theorem aim_without_aimer_strict {ι : Type*} [Fintype ι] (K L : ι → ℝ) (hL : ∀ i, 0 ≤ L i)
    {p q : ι} (KA c : ℝ) (hK : K q + KA - c ≤ K p) (hlik : L p ≤ L q) (hc : c < KA)
    (hq : 0 < posterior (fun i => (2 : ℝ) ^ (-K i)) L q) :
    posterior (fun i => (2 : ℝ) ^ (-K i)) L p < posterior (fun i => (2 : ℝ) ^ (-K i)) L q := by
  have h1 := aim_without_aimer K L hL KA c hK hlik
  have h2 : (2 : ℝ) ^ (c - KA) < 1 :=
    Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by linarith)
  calc _ ≤ _ := h1
    _ < 1 * posterior (fun i => (2 : ℝ) ^ (-K i)) L q := mul_lt_mul_of_pos_right h2 hq
    _ = _ := one_mul _

end AimWithoutAimer

/-! ## I7. Rearrangement: limiting fractions depend on the enumeration

Setting: the two classes of observer-moments (`A_E`, `B_E`) are modelled as the two
summands of `ℕ ⊕ ℕ` (any two disjoint countably infinite sets are in bijection with this,
see `rearrangement_denumerable`). An enumeration is a bijection `e : ℕ ≃ ℕ ⊕ ℕ`; the
fraction of `A` among the first `n` is `#{i < n | e i ∈ A} / n`.
Construction: a 0/1 pattern `p` on positions with count function `g`, then put the
`A`-elements in order at the `p`-positions and the `B`-elements at the others.
-/

section Rearrangement

open Filter Topology

/-- Interleave: the `k`-th `A`-element goes to the `k`-th position satisfying `p`, the
`k`-th `B`-element to the `k`-th position not satisfying `p`. -/
noncomputable def interleave (p : ℕ → Prop) [DecidablePred p] : ℕ ⊕ ℕ → ℕ
  | .inl k => Nat.nth p k
  | .inr k => Nat.nth (fun i => ¬ p i) k

theorem interleave_bijective (p : ℕ → Prop) [DecidablePred p] (hp : {i | p i}.Infinite)
    (hnp : {i | ¬ p i}.Infinite) : Function.Bijective (interleave p) := by
  constructor
  · rintro (k | k) (l | l) h
    · simp only [interleave] at h; rw [Nat.nth_injective hp h]
    · simp only [interleave] at h
      exact absurd (h ▸ Nat.nth_mem_of_infinite hp k) (Nat.nth_mem_of_infinite hnp l)
    · simp only [interleave] at h
      exact absurd (h ▸ Nat.nth_mem_of_infinite hp l) (Nat.nth_mem_of_infinite hnp k)
    · simp only [interleave] at h; rw [Nat.nth_injective hnp h]
  · intro n
    by_cases h : p n
    · exact ⟨.inl (Nat.count p n), Nat.nth_count h⟩
    · exact ⟨.inr (Nat.count (fun i => ¬ p i) n), Nat.nth_count (p := fun i => ¬ p i) h⟩

/-- The enumeration `ℕ ≃ ℕ ⊕ ℕ` built from a pattern `p`. -/
noncomputable def enumOf (p : ℕ → Prop) [DecidablePred p] (hp : {i | p i}.Infinite)
    (hnp : {i | ¬ p i}.Infinite) : ℕ ≃ ℕ ⊕ ℕ :=
  (Equiv.ofBijective _ (interleave_bijective p hp hnp)).symm

theorem enumOf_isLeft_iff (p : ℕ → Prop) [DecidablePred p] (hp : {i | p i}.Infinite)
    (hnp : {i | ¬ p i}.Infinite) (n : ℕ) : (enumOf p hp hnp n).isLeft ↔ p n := by
  have hx : interleave p (enumOf p hp hnp n) = n :=
    (Equiv.ofBijective _ (interleave_bijective p hp hnp)).apply_symm_apply n
  rcases hcase : enumOf p hp hnp n with k | k
  · rw [hcase] at hx
    simp only [interleave] at hx
    simp only [Sum.isLeft_inl, true_iff]
    rw [← hx]; exact Nat.nth_mem_of_infinite hp k
  · rw [hcase] at hx
    simp only [interleave] at hx
    simp only [Sum.isLeft_inr, Bool.false_eq_true, false_iff]
    rw [← hx]; exact Nat.nth_mem_of_infinite hnp k

/-- Fraction of `A`-elements among the first `n` positions of an enumeration. -/
noncomputable def leftFrac {β γ : Type*} (e : ℕ ≃ β ⊕ γ) (n : ℕ) : ℝ :=
  (((Finset.range n).filter (fun i => (e i).isLeft)).card : ℝ) / n

theorem leftFrac_enumOf (p : ℕ → Prop) [DecidablePred p] (hp : {i | p i}.Infinite)
    (hnp : {i | ¬ p i}.Infinite) (n : ℕ) :
    leftFrac (enumOf p hp hnp) n = (Nat.count p n : ℝ) / n := by
  unfold leftFrac
  rw [Nat.count_eq_card_filter_range]
  congr 3
  exact Finset.filter_congr (fun i _ => enumOf_isLeft_iff p hp hnp i)

/-- An unbounded count function forces infinitely many hits. -/
theorem infinite_of_count_unbounded (p : ℕ → Prop) [DecidablePred p]
    (h : ∀ C, ∃ n, C < Nat.count p n) : {i | p i}.Infinite := by
  intro hfin
  obtain ⟨n, hn⟩ := h hfin.toFinset.card
  exact absurd (Nat.count_le_card hfin n) (not_le.2 hn)

/-- If `h n / n → s > 0` then `h` is unbounded. -/
theorem unbounded_of_tendsto_div_pos (h : ℕ → ℕ) {s : ℝ} (hs : 0 < s)
    (hlim : Tendsto (fun n : ℕ => (h n : ℝ) / n) atTop (𝓝 s)) : ∀ C, ∃ n, C < h n := by
  intro C
  by_contra hcon
  push_neg at hcon
  have hle : ∀ n : ℕ, (h n : ℝ) / n ≤ (C : ℝ) / n := fun n =>
    div_le_div_of_nonneg_right (by exact_mod_cast hcon n) (Nat.cast_nonneg n)
  have := le_of_tendsto_of_tendsto' hlim (tendsto_const_div_atTop_nhds_zero_nat (C : ℝ)) hle
  linarith

/-- Complement limit: if `g ≤ id` and `g n / n → r` then `(n − g n) / n → 1 − r`. -/
theorem tendsto_complement (g : ℕ → ℕ) (hle : ∀ n, g n ≤ n) {r : ℝ}
    (hlim : Tendsto (fun n : ℕ => (g n : ℝ) / n) atTop (𝓝 r)) :
    Tendsto (fun n : ℕ => ((n - g n : ℕ) : ℝ) / n) atTop (𝓝 (1 - r)) := by
  have h1 : Tendsto (fun n : ℕ => 1 - (g n : ℝ) / n) atTop (𝓝 (1 - r)) :=
    tendsto_const_nhds.sub hlim
  refine h1.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  rw [Nat.cast_sub (hle n), sub_div, div_self hn']

/-- Pattern from a count function: if `g 0 = 0` and `g` rises by 0 or 1 at each step,
positions `i` with `g (i+1) = g i + 1` have count function exactly `g`. -/
theorem count_pattern (g : ℕ → ℕ) (h0 : g 0 = 0)
    (hstep : ∀ n, g (n + 1) = g n ∨ g (n + 1) = g n + 1) (n : ℕ) :
    Nat.count (fun i => g (i + 1) = g i + 1) n = g n ∧
      Nat.count (fun i => ¬ g (i + 1) = g i + 1) n = n - g n ∧ g n ≤ n := by
  induction n with
  | zero => simp [h0]
  | succ n ih =>
    obtain ⟨ih1, ih2, ih3⟩ := ih
    rw [Nat.count_succ, Nat.count_succ, ih1, ih2]
    rcases hstep n with h | h
    · have : ¬ g (n + 1) = g n + 1 := by omega
      simp only [this, if_false, not_false_eq_true, if_true]
      omega
    · simp only [h, if_true, not_true_eq_false, if_false]
      omega

/-- **Rearrangement from a count function.** Given `g` with `g 0 = 0`, unit steps,
`g` and `n − g n` unbounded, and `g n / n → r`, some enumeration of `ℕ ⊕ ℕ` has
limiting `A`-fraction `r`. -/
theorem rearrangement_of_count (g : ℕ → ℕ) (h0 : g 0 = 0)
    (hstep : ∀ n, g (n + 1) = g n ∨ g (n + 1) = g n + 1)
    (hg : ∀ C, ∃ n, C < g n) (hng : ∀ C, ∃ n, C < n - g n) {r : ℝ}
    (hlim : Tendsto (fun n : ℕ => (g n : ℝ) / n) atTop (𝓝 r)) :
    ∃ e : ℕ ≃ ℕ ⊕ ℕ, Tendsto (leftFrac e) atTop (𝓝 r) := by
  classical
  set p : ℕ → Prop := fun i => g (i + 1) = g i + 1 with hpdef
  have hp : {i | p i}.Infinite := infinite_of_count_unbounded p (fun C => by
    obtain ⟨n, hn⟩ := hg C
    exact ⟨n, by rw [(count_pattern g h0 hstep n).1]; exact hn⟩)
  have hnp : {i | ¬ p i}.Infinite := infinite_of_count_unbounded (fun i => ¬ p i) (fun C => by
    obtain ⟨n, hn⟩ := hng C
    exact ⟨n, by rw [(count_pattern g h0 hstep n).2.1]; exact hn⟩)
  refine ⟨enumOf p hp hnp, ?_⟩
  have : leftFrac (enumOf p hp hnp) = fun n : ℕ => (g n : ℝ) / n := by
    funext n
    rw [leftFrac_enumOf, (count_pattern g h0 hstep n).1]
  rw [this]
  exact hlim

theorem floor_step (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (n : ℕ) :
    ⌊r * ((n + 1 : ℕ) : ℝ)⌋₊ = ⌊r * n⌋₊ ∨ ⌊r * ((n + 1 : ℕ) : ℝ)⌋₊ = ⌊r * n⌋₊ + 1 := by
  have hn : (0 : ℝ) ≤ r * n := mul_nonneg hr0 (Nat.cast_nonneg n)
  have hlo : ⌊r * n⌋₊ ≤ ⌊r * ((n + 1 : ℕ) : ℝ)⌋₊ :=
    Nat.floor_le_floor (by push_cast; nlinarith)
  have hhi : ⌊r * ((n + 1 : ℕ) : ℝ)⌋₊ ≤ ⌊r * n⌋₊ + 1 := by
    rw [← Nat.floor_add_one hn]
    exact Nat.floor_le_floor (by push_cast; nlinarith)
  omega

theorem tendsto_sqrt_div : Tendsto (fun n : ℕ => (Nat.sqrt n : ℝ) / n) atTop (𝓝 0) := by
  have hsq : Tendsto Nat.sqrt atTop atTop :=
    tendsto_atTop_atTop.2 fun b => ⟨b ^ 2, fun n hn => Nat.le_sqrt'.2 hn⟩
  have hinv : Tendsto (fun n : ℕ => ((Nat.sqrt n : ℝ))⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp hsq)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hinv
    (Eventually.of_forall fun n => div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hs : 0 < Nat.sqrt n := Nat.sqrt_pos.2 hn
  have hs' : (0 : ℝ) < Nat.sqrt n := by exact_mod_cast hs
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hle : (Nat.sqrt n : ℝ) * Nat.sqrt n ≤ n := by exact_mod_cast Nat.sqrt_le n
  rw [div_le_iff₀ hn']
  calc (Nat.sqrt n : ℝ) = (Nat.sqrt n : ℝ)⁻¹ * (Nat.sqrt n * Nat.sqrt n) := by
        field_simp
    _ ≤ (Nat.sqrt n : ℝ)⁻¹ * n := mul_le_mul_of_nonneg_left hle (inv_nonneg.2 hs'.le)

/-- **I7, rearrangement.** For every `r ∈ [0, 1]` there is an enumeration of `ℕ ⊕ ℕ`
(two disjoint countably infinite classes `A`, `B`) whose limiting fraction of
`A`-elements is exactly `r`. In an infinite world, "what fraction of my copies are in
`A`" is fixed by the choice of ordering/measure, not by the world. -/
theorem rearrangement (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    ∃ e : ℕ ≃ ℕ ⊕ ℕ, Tendsto (leftFrac e) atTop (𝓝 r) := by
  rcases hr0.eq_or_lt with rfl | hr0'
  · -- r = 0: g = Nat.sqrt
    have hle : ∀ n, Nat.sqrt n ≤ n := Nat.sqrt_le_self
    refine rearrangement_of_count Nat.sqrt (by simp) (fun n => ?_)
      (fun C => ⟨(C + 1) ^ 2, by rw [Nat.sqrt_eq']; omega⟩)
      (unbounded_of_tendsto_div_pos _ (by norm_num : (0 : ℝ) < 1)
        (by simpa using tendsto_complement Nat.sqrt hle tendsto_sqrt_div))
      tendsto_sqrt_div
    have h1 := Nat.sqrt_le_sqrt (Nat.le_succ n)
    have h2 := Nat.sqrt_succ_le_succ_sqrt n
    omega
  rcases hr1.eq_or_lt with rfl | hr1'
  · -- r = 1: g n = n - Nat.sqrt n
    have hle : ∀ n, Nat.sqrt n ≤ n := Nat.sqrt_le_self
    have hc := tendsto_complement Nat.sqrt hle tendsto_sqrt_div
    rw [sub_zero] at hc
    refine rearrangement_of_count (fun n => n - Nat.sqrt n) (by simp) (fun n => ?_)
      (unbounded_of_tendsto_div_pos _ (by norm_num : (0 : ℝ) < 1) hc)
      (fun C => ⟨(C + 1) ^ 2, by
        have := hle ((C + 1) ^ 2)
        rw [Nat.sub_sub_self this, Nat.sqrt_eq']; omega⟩)
      hc
    have h1 := Nat.sqrt_le_sqrt (Nat.le_succ n)
    have h2 := Nat.sqrt_succ_le_succ_sqrt n
    have h3 := hle n
    have h4 := hle (n + 1)
    simp only [Nat.succ_eq_add_one] at h2
    omega
  · -- 0 < r < 1: Beatty pattern g n = ⌊r n⌋
    set g : ℕ → ℕ := fun n => ⌊r * n⌋₊ with hgdef
    have hlim : Tendsto (fun n : ℕ => (g n : ℝ) / n) atTop (𝓝 r) := by
      have := (tendsto_nat_floor_mul_div_atTop (R := ℝ) hr0).comp
        tendsto_natCast_atTop_atTop
      exact this
    have hle : ∀ n, g n ≤ n := fun n => by
      simp only [hgdef]
      apply Nat.floor_le_of_le
      nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    refine rearrangement_of_count g (by simp [hgdef]) (floor_step r hr0 hr1)
      (unbounded_of_tendsto_div_pos g hr0' hlim)
      (unbounded_of_tendsto_div_pos _ (by linarith) (tendsto_complement g hle hlim)) hlim

/-- **I7, abstract types.** Same statement for any two countably infinite types `α`
(the `A_E` copies) and `β` (the `B_E` copies). -/
theorem rearrangement_denumerable (α β : Type*) [Denumerable α] [Denumerable β]
    (r : ℝ) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    ∃ e : ℕ ≃ α ⊕ β, Tendsto (leftFrac e) atTop (𝓝 r) := by
  obtain ⟨e, he⟩ := rearrangement r hr0 hr1
  refine ⟨e.trans (Equiv.sumCongr (Denumerable.eqv α).symm (Denumerable.eqv β).symm), ?_⟩
  have : leftFrac (e.trans (Equiv.sumCongr (Denumerable.eqv α).symm
      (Denumerable.eqv β).symm)) = leftFrac e := by
    funext n
    unfold leftFrac
    congr 3
    refine Finset.filter_congr (fun i _ => ?_)
    rw [Equiv.trans_apply]
    rcases e i with k | k <;> simp
  rw [this]
  exact he

end Rearrangement

end Anthropics.Limits
