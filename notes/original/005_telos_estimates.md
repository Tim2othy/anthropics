# 005: Telos estimates. First quantitative pass at R1, R2 and the superfluous-structure test

Status: draft v1, 2026-12-09, Opus 5.5. Responds to 004 §4–§5 (R1, R2, R5, R6). Feeds BQW3. K(φ) (R3) is note 006's job; here only I(L : φ).
Arithmetic script: own, Python, numbers below reproducible from the stated inputs. Values of SM parameters are PDG ~2022–24 from memory unless tagged otherwise [memory]; they affect totals by ±10%, not conclusions.

## 0. Headline (for agents skimming)

- **H1 (R1).** K(L | QFT+GR library) ≈ 0.5–2 kbit: law-form 10²–10³ bits + parameter precision ≈ 290 bits + order-of-magnitude bits 150–300 (universal prior) or ≈ 1–1.5 kbit (uniform prior). The library itself (QFT semantics from scratch) is 10⁴–10⁶ bits and machine-dependent; it is shared by L and every φ, so it cancels only if K(φ) is also measured relative to it. Prior art: Nielsen–Surlykke–Rugh 1994 count ≈ 270 bits, ≈ 176 "unexplained".
- **H2 (R2, the main result).** I(L : φ_obs) swings by **more than an order of magnitude with the prior**:
  - P1 uniform (flat in the parameter, physicists' default, Weinberg/BHKP): **≈ 200–900 bits**, of which Λ is 135–400.
  - P2 log-uniform: **≈ 25–50 bits**. Λ contributes only 1–5 bits, because every Λ *below* the window is also life-permitting.
  - P3 universal prior (the measure 004 itself adopts, R6): **≈ 20–60 bits**. Small numbers like 10⁻¹²³ are cheap to describe (≈ K(123) ≈ 12 bits), so Λ again gives ≈ 4 bits.
  - ⇒ The "≈ 400-bit Λ budget" in 002 §4 / `big_questions.md` holds **only under P1**, i.e. only if the description language must specify Λ as a UV output (discretuum / bare-parameter cancellation), not as an IR primitive. This is R5 (machine-dependence) in its sharpest form: same L, 4 bits vs 400 bits.
- **H3 (CEP vs life on Λ).** CEP beats φ_obs on Λ under every prior by ≈ 4–7 bits: φ_obs only bounds Λ from above, CEP brackets it (observed value inside its 1σ band; observers-per-baryon puts it 1.8–3.5σ low). Equivalent: the observed Λ sits 8–11 bits "too low" in the φ_obs window.
- **H4 (θ_QCD test).** Life needs |θ̄| ≲ 0.1 (Lee–Meißner–Olive–Shifman–Vonk 2020); observed |θ̄| ≲ 10⁻¹⁰. **≈ 30 bits unexplained by φ_obs**, under the canonical (Haar, uniform-on-angle) prior, so this number is prior-robust, unlike Λ. Explained instead by simplicity (θ̄ = 0 exactly is cheap under P3) or by an axion (extra law-form).
- **H5 (superfluous structure).** 2nd+3rd generations: ≈ 94 precision bits + ≈ 27 neutrino-mixing bits + 2–63 law-form bits not needed by observers (as far as known). Weak force: contested (HKP 2006 vs Clavelli–White 2006, GJP 2011). These refute **φ_obs-minimal** ("simplest observer-permitting law") outright, but are neutral between φ_obs-permit and rivals (every telos pays them).
- **Verdict.** Under P2/P3 no telos plausibly pays for itself: total I ≤ ~60 bits, less than any honest K(φ_obs) and comparable to the 30-bit θ deficit. Under P1, φ_obs, φ_BH and φ_CEP can all pay if K(φ) ≲ a few hundred bits; ranking then depends on K(φ), where φ_BH and φ_CEP are likely much shorter than φ_obs. **Life is not the leading candidate on current numbers.** CEP leads on Λ; nobody leads overall; "none" is the default under the prior 004 itself uses.

## 1. Conventions

- I_P(L : φ) := −log₂ P(φ-allowed region), P = prior over parameters, assuming the actual value is typical inside the region. If it isn't, subtract the surprise −log₂ P(actual | allowed) (used for Λ in §3.3).
- This is the codelength reading of K(L) − K(L | φ) (004 §2) with P as the code. Under P3 it is the literal algorithmic quantity up to O(1).
- Priors:
  - **P1 uniform** on [0, X_max] in the parameter (or Yukawa in [0,1], angle in [0, π), mass in [0, M_Pl], ρ_Λ in [−ρ_cut, ρ_cut]).
  - **P2 log-uniform** in the parameter over N decades below a cutoff. Not normalisable without the arbitrary N (McGrew–Vestrup); results quoted for a range of N.
  - **P3 universal**: m(x) ≈ 2^{−K(x)}. For x = mantissa × 10^{−n}: cost ≈ precision bits + K(n), K(n) ≈ log₂n + 2 log₂log₂n (Elias-type). Normalisable, but the exponent prior has a fat tail ∝ 1/(n log²n).
- Precision bits of a measured parameter: log₂(value/σ) (Nielsen et al. 1994 eq. 2.3 convention [verified: https://ar5iv.labs.arxiv.org/html/hep-th/9407012]).

## 2. R1: K(L)

### 2.1 Law-form F

- Compact formal spec (own; given a library that knows Lie groups, Weyl spinors, "all renormalisable invariant terms", Einstein–Hilbert):
  ```
  G = (SU3×SU2×U1)/Z6 ; 3×[ Q(3,2,1/6) ū(3̄,1,−2/3) d̄(3̄,1,1/3) L(1,2,−1/2) ē(1,1,1) ] left-Weyl ;
  H(1,2,1/2) ; S = ∫√−g [ (R − 2Λ)/16πG + all renormalisable G×Lorentz-invariant terms ] (+ (LH)²/M for ν masses)
  ```
  ≈ 180–200 symbols. At 5–6 bits/symbol ≈ 0.9–1.2 kbit naive; with a choice-based code much less.
- Choice-based code (Nielsen, Surlykke & Rugh 1994, "Seeking inspiration from the Standard Model in order to go beyond it", hep-th/9407012) [verified: ar5iv URL above]:
  - gauge group 8 bits (algebra 6);
  - Weyl representations 15 · log₂78 ≈ 93 bits (15 reps, 78 candidates each);
  - discrete total ≈ 115 bits; four postulates (mass protection, anomaly freedom, charge quantisation, small reps) reduce it to ≈ 21 bits.
- "All renormalisable terms" is itself a big compressor: it turns ~30 Lagrangian terms into one clause. Renormalisability, anomaly cancellation and charge quantisation are consistency conditions, not teloi: they compress F for free relative to every φ.
- 3+1 dimensions, Lorentzian signature, quantum (not classical) dynamics: a few bits each given the library.
- **Estimate K(F | library) ≈ 10² –10³ bits.** Lower end = Nielsen-style choice code; upper end = literal symbol string.

### 2.2 The library (framework) cost

- No formalisation of interacting 4d QFT exists (not in mathlib; constructive QFT unfinished) [memory]. Measured as compressed source of a formal system defining manifolds, Lie groups, spinors, path integrals, renormalisation: 10⁴–10⁶ bits [own guess, order of magnitude only].
- This is the R5 translation constant, and it is ≫ every I(L : φ) below. Consequence: **the telos criterion is only meaningful relative to a library that already contains physics**. Then K(φ) must be measured relative to the same library (004 R3 already says this). Fine, but the choice of library is a choice of what counts as "simple". §3.3 shows it decides Λ.

### 2.3 Parameters: precision bits

Basis: dimensionless, low-energy, 19 SM + 7 ν + G + 5 cosmological ≈ Tegmark–Aguirre–Rees–Wilczek's 31 (26 particle + 5 cosmological: ρ_Λ, ξ_b, ξ_c, ξ_ν, Q) [verified: https://arxiv.org/abs/astro-ph/0511774 and ar5iv Table 1].

| group | parameters (value ± σ) [memory unless noted] | bits each | Σ bits |
|---|---|---|---|
| gauge | α⁻¹ = 137.035999(2·10⁻¹⁰ rel); sin²θ_W(M_Z) = 0.23121(4); α_s(M_Z) = 0.1180(9) | 32.6, 12.5, 7.0 | 52 |
| Higgs | v via G_F (5·10⁻⁷ rel); m_H = 125.20(11) GeV | 20.9, 10.2 | 31 |
| 1st gen | m_e/m_p (6·10⁻¹¹ rel); m_u = 2.16(38) MeV; m_d = 4.7(3) MeV | 34.0, 2.5, 3.8 | 40 |
| 2nd+3rd gen | m_μ/m_e (2·10⁻⁸); m_τ = 1776.86(12); m_s ≈ 93.5(4.0) MeV; m_c = 1.273(5); m_b = 4.183(7); m_t = 172.57(29) GeV | 25.4, 13.9, 4.5, 8.1, 9.2, 9.2 | 70 |
| CKM | λ = 0.2250(7); A = 0.826(16); ρ̄ = 0.159(9); η̄ = 0.352(7) | 8.4, 5.7, 4.1, 5.6 | 24 |
| θ̄_QCD | < 10⁻¹⁰ (only bound) | 0 precision; see §4.1 | 0 (+35 under uniform-angle prior) |
| ν | Δm²₂₁, Δm²₃₁, sin²θ₁₂, sin²θ₂₃, sin²θ₁₃, δ_CP, m_lightest | 5.1, 6.4, 4.6, 4.7, 5.0, ~1, ~0 | 27 |
| gravity | α_G = Gm_p²/ħc (G to 2.2·10⁻⁵) | 15.5 | 15 |
| cosmo | ρ_Λ (~8%, H₀ tension); Ω_b h² (η); Ω_c h² (ξ_c); A_s (Q); n_s | 3.6, 7.2, 6.6, 6.1, 7.8 | 31 |
| **total** | | | **≈ 290 ± 20** |

- Precision bits measure experimental skill (α, m_e/m_p, m_μ/m_e, G_F supply 113 of 290), not nature. They grow with time. No telos explains digits beyond the window; they are paid by every φ equally and drop out of comparisons.

### 2.4 Parameters: order-of-magnitude ("hierarchy") bits

- P1 (mass uniform in [0, M_Pl]): log₂(M_Pl/m): e 74, u 72, d 71, s 67, μ 67, c 63, τ 63, b 61, H 56, t 56, v 56; Σ(11 masses) ≈ **706 bits**; + ρ_Λ: log₂(10¹²³) ≈ **408 bits**; + α_G ≈ 127 (but see dimensional transmutation below). Order-of-magnitude total ≈ 1.1–1.2 kbit.
- P3: each exponent costs K(n) ≈ 8–13 bits; ~30 parameters ⇒ ≈ **150–300 bits**. (Nielsen et al.'s own "order-of-magnitude information" convention gives 27–39 bits [verified: ar5iv].)
- Basis dependence is not just prior dependence: α_G ≈ 10⁻³⁸ costs 127 bits as a low-energy primitive but ≈ 5–8 bits if specified as α_s(M_Pl) and generated by dimensional transmutation, m_p ∝ M_Pl exp(−2π/(b₀ α_s(M_Pl))) [standard; memory]. Physics (RG running) already compresses that hierarchy; no telos needed.

### 2.5 R1 total

- K(L | library) ≈ K(F) 10²–10³ + precision ≈ 290 + magnitudes 150–1200 ⇒ **≈ 0.5–2.5 kbit**. Confirms 004 R1 "a few kilobits" as an upper bound.
- Tegmark 2008: a Lagrangian with generic real parameters has infinite complexity, so a finite-complexity (computable) universe must have computable/finite-precision parameters [verified via search snippet: https://arxiv.org/abs/0704.0646]. Here L is always "to precision δ"; δ = current error bars.
- No other published "bits in the SM" figure found (search 2026-12-09). Hutter 2010 discusses ToE complexity without an SM bit count [memory] [check].

## 3. R2: I(L : φ) per telos

### 3.1 φ_obs (permit observers): per-parameter windows

| param | life window (source) | P1 uniform | P2 log-uniform | P3 universal |
|---|---|---|---|---|
| ρ_Λ | −ρ_m ≲ ρ_Λ ≲ 240–2200 ρ_Λ,obs (Weinberg bound ρ_Λ/ρ_m < 550, or < 5000 with z_gal ≈ 10, as quoted in BHKP 2007 [verified: https://ar5iv.labs.arxiv.org/html/hep-th/0702115]); ×10⁶ if Q co-varies (Adams 2019 [verified: https://ar5iv.labs.arxiv.org/html/1902.03928 §1.1]) | 135 (cutoff Λ_QCD⁴) – 176 (EW⁴) – 185 (TeV⁴) – 401 (M_Pl⁴) | 1.0 (N = 240) – 4.5 (N = 125) | ≈ 4 (3.9 + ≤1 sign) |
| m_u, m_d, m_e (light fermions) | m_d − m_u band ≈ 29 MeV (Jaffe–Jenkins–Kimchi 2009 [verified: https://arxiv.org/abs/0809.1647]); 0.40 ≲ m_d/m_d0 ≲ 2.7 (Adams eq. 21 [verified]); m_e ≲ ~1 MeV (H stability) [memory] | 43 (Yukawas in [0,1], v fixed) – 214 (masses in [0, M_Pl]) | ≈ 10 (N = 30: 1.8 + 5.1 + 2.9) | ≈ 8–20 [own guess] |
| v (Higgs vev, Yukawas fixed) | 0.5 ≲ v/v₀ ≲ 5 (n↔p stability); 0.99–1.01 for C/O (Tegmark et al. 2006 list [verified: ar5iv]; C/O window contested [check: Epelbaum et al. 2013 lattice]); **but** weakless branch habitable (HKP 2006) | 0 (weakless branch counts) – 53 – 61 | 0 – 4 – 10 | 0 – ~8 |
| α | α ≲ 1/3 (Adams); 1/180 ≲ α ≲ 1/85 only if GUT assumed (Adams: "undetermined") | 2 – 7 | 1 – 3 | 1 – 3 |
| α_s | diproton bound at +6–17%, deuteron unbound at −4–6%; Adams: neither fatal, viable region ~10³ | 1 – 6 | 1 – 2 | 1 – 2 |
| α_G | stars need α_G/α small; lifetime limits α_G ≲ 10² × ours (Adams §7 [verified]) | 120 (low-energy primitive) / 5 (transmutation basis) | 1 – 3 | 1 – 3 |
| Q | 10⁻⁶ ≲ Q ≲ 10⁻⁴ (Tegmark et al. 2006 Table 4 [verified], Tegmark–Rees 1998 [memory]) | 13 | 2.6 (N = 12) | 2 – 4 |
| ξ_b, ξ_c | 1/3 ≲ ξ/ξ₀ ≲ 20; ξ_c/ξ_b ≲ 10² (Table 4 [verified]) | ≈ 87 per-photon-in-Planck-units (meaningless but that's P1) / ~8 | 4 – 8 | 4 – 8 |
| dimensions | 3+1 only (Tegmark 1997, lit note [verified]) | 3–6 (discrete) | 3–6 | 3–6 |
| **Σ φ_obs** | | **≈ 200–900** | **≈ 25–50** | **≈ 20–60** |

- Ranges are not independent: Λ–Q degeneracy, v–Yukawa trade-off, α–β plane. Joint windows are larger than products ⇒ sums above are upper-biased by perhaps 10–30%.
- The P1 column is dominated by three hierarchy items (Λ, light masses, α_G). All three shrink to ≲ 10 bits each under P2/P3. **The fine-tuning "bits" are almost entirely bits of hierarchy, and hierarchies are exactly what log-type priors make cheap.**

### 3.2 Why P2/P3 kill the Λ budget

- Life window is one-sided: everything from 0 up to ~10³ ρ_Λ,obs works. Under P1 that's a fraction 10⁻¹²⁰ of [0, ρ_Pl] ⇒ 400 bits. Under P2 it's every decade from −N to −119.6, a fraction (N − 119.6)/N ⇒ 1–4.5 bits.
- Under P3: P(n ≥ 120) ≈ 2^{−3.9} with p(n) ∝ 1/(n log₂²n) (computed numerically, own). Fat tail ⇒ "very small" is not improbable.
- Corollary: under P2/P3, φ_obs does not even predict the *observed* Λ well. It predicts Λ ≪ observed (most allowed decades are far below). See §3.3.
- **When does 400 bits come back?** When ρ_Λ is not a primitive of the description but an output: ρ_Λ = ρ_bare + Σ (vacuum contributions ~ M⁴). Specifying the vacuum (or the bare term) that cancels to 10⁻¹²³ needs ≈ 400 bits whatever prior governs the UV inputs. Bousso–Polchinski discretuum: need ≳ 10¹²⁰ vacua for one to land in the window [memory]. So:
  - IR-primitive language (Λ a free coupling of the EFT): I(Λ : φ_obs) ≈ 1–5 bits.
  - UV-output language (Λ computed from a landscape vacuum / bare parameters at the cutoff): ≈ 135–400 bits.
  - Which language is "the" universal machine is exactly R5. **R5 is not a small O(1) caveat here; it is a 100× swing on the single biggest term.**
  - Partial argument for UV-output: QFT really does generate the vacuum contributions; an EFT with Λ as a free primitive is "cheating" by hiding a cancellation. Counter: by the same logic α_G is a UV output too, and there the UV language makes it *cheaper* (transmutation). Need: what the actual UV theory does with Λ. Unknown.

### 3.3 Λ: φ_obs vs CEP vs observers-per-baryon

- BHKP 2007 (Bousso, Harnik, Kribs, Perez, PRD 76:043513) [verified: ar5iv hep-th/0702115]:
  - prior flat in ρ_Λ (P1), other parameters fixed, ρ_Λ > 0 only;
  - CEP weight ∝ entropy produced in causal diamond (dominated by dust re-radiating starlight);
  - median ρ_Λ = 5.6·10⁻¹²³ (Nagamine SFR) or 2.1·10⁻¹²³ (Hopkins–Beacom); 1σ band 2.4·10⁻¹²⁴ – 1.4·10⁻¹²² (H) / 4.2·10⁻¹²⁴ – 5.8·10⁻¹²² (N); observed (1.25 ± 0.25)·10⁻¹²³ inside 1σ;
  - observers-per-baryon with min galaxy mass M* = 10⁷, 10⁹, 10¹² M☉: observed value 3.5σ, 2.9σ, 1.8σ below median.
- In bits:
  - CEP window ≈ 1.5 decades. P1: −log₂(1.4·10⁻¹²²) ≈ 405 bits vs φ_obs ≤ 401 ⇒ CEP +4. P2: log₂(N/1.5) = 6.4–7.3 bits vs φ_obs 1–4.5 ⇒ CEP +3 to +6. P3: −log₂ P(n ∈ [122,124]) ≈ 10.9 vs 3.9 ⇒ CEP +7.
  - Equivalently: within the φ_obs window (P1), observed ρ_Λ sits 240–2200× below the upper edge ⇒ surprise log₂(240…2200) ≈ **8–11 bits not explained by φ_obs** (the BHKP σ-tensions).
- CEP extension: Bousso–Harnik 2010 (arXiv 1001.1155; "The entropic landscape" [title/venue memory]) claims flatness and observers at onset of vacuum domination [verified: abstract]. No published CEP treatment of microphysical parameters found. CEP entropy needs stars and dust, so it *inherits* some stellar/chemical windows, but whether entropy production is *maximised* near our values of α, m_q, Q is uncomputed [check].
- Caveat: BHKP hold everything else fixed. Varying Q jointly with Λ is known to loosen windows (Adams ×10⁶). CEP's Λ success may not survive a joint Λ–Q–η analysis [check].

### 3.4 Other teloi

- **φ_max-obs (maximise observers).**
  - Must encode L's displacement from the optimum. Adams 2019: universe not maximally habitable [via lit note, SEP-verified; §10.4 not read this session]. Observers-per-baryon puts observed Λ 1.8–3.5σ off the observer-weighted median (BHKP), and max observer count prefers Λ → 0⁺ or slightly negative, not 10⁻¹²³.
  - I(L : φ_max) ≤ I(L : φ_obs) − (displacement cost, ≳ 8 bits on Λ alone), and K(φ_max) ≥ K(φ_obs) + K("maximise"). **Dominated by φ_obs.**
- **φ_BH (Smolin CNS).**
  - Claims: "most parameters cannot be varied to increase the number of black holes"; G_F in the narrow range for supernovae; m_s sets the neutron-star mass limit ≈ 1.6 M☉ (kaon condensate) [verified: https://ar5iv.labs.arxiv.org/html/hep-th/0612185]. No parameter list or count in Smolin 2006. *Life of the Cosmos* lists ~8 parameters [memory] [check].
  - Inherits stellar/chemistry windows (needs CO/dust cooling for massive-star formation) ⇒ plausibly most of φ_obs's microphysics bits: P1 ≈ 50–300, P2 ≈ 10–25.
  - Failures cost bits: (i) observed ~2 M☉ neutron stars (PSR J1614−2230 ≈ 1.9–2.0, PSR J0740+6620 ≈ 2.1 M☉ [memory]) vs ≤ 1.6 M☉ ⇒ m_s not at the BH-max if the kaon premise holds; (ii) Q: primordial-BH production rises with Q (bound Q ≲ 10⁻¹, Tegmark et al. Table 4) ⇒ BH-max prefers Q ≫ 10⁻⁵ unless inflation ties Q to e-folds (Smolin's escape) ⇒ −3 to −13 bits; (iii) Λ: Vilenkin 2006 larger Λ ⇒ more BHs via nucleation (Smolin disputes) [lit note, verified].
  - Net: **I(L : φ_BH) ≈ 0–250 (P1), 0–20 (P2/P3), sign uncertain** because the local-max claim has never been computed globally (Rothman–Ellis 1993 counter-examples, lit note).
  - But K(φ_BH) is probably small: "count trapped surfaces" given a GR library ≈ tens of bits [own guess]. So φ_BH could beat φ_obs on I − K even at lower I.
- **φ_CEP.** Λ: +4 to +7 over φ_obs (§3.3). Curvature: claimed. Microphysics: uncomputed. **I ≈ 140–410 (P1; Λ-dominated), 7–15 (P2/P3).** K(φ_CEP) = "entropy produced in causal diamond" given a library with entropy and causal structure ≈ tens of bits [own guess].
- **φ_Collins (discoverability).** No quantitative windows in the literature (lit note). Cannot assign I. Some data are anti-discoverability-neutral (θ̄, generations). **I unquantified, ≈ 0 ± ?**
- **φ_none.** I = 0, K = 0 by definition. With "prefer simple values" folded into P3 it explains θ̄ ≈ 0 (§4.1) and nothing else.
- **φ_obs-minimal (Select-first: L = shortest observer-permitting law-set).** Predicts no superfluous structure. §4 shows ≥ 100 bits of apparently superfluous structure ⇒ **refuted** (likelihood ≈ 0), unless 1-generation, weakless, etc. worlds fail for unknown reasons.
- Multiple comparisons (004 O5): choosing among ~7 candidate teloi costs log₂7 ≈ 3 bits. Small relative to everything else.

## 4. Superfluous-structure test

### 4.1 θ̄_QCD (the clean case)

- Observation: |d_n| < 1.8·10⁻²⁶ e·cm (Abel et al. 2020, PRL 124:081803) [verified: https://jila.colorado.edu/node/14364; https://physicsworld.com/?p=86046] ⇒ |θ̄| ≲ 10⁻¹⁰ (d_n ≈ 10⁻¹⁶ θ̄ e·cm, conversion [memory]).
- Life requirement:
  - Ubaldi 2010 (PRD 81:025011): deuteron/diproton shifts ≲ 10%; triple-alpha resonance requires θ < 11°; C and O ×10 for θ ≈ 2–3°; "anthropic bound" ≈ 2° (or 4.5° if ×1000 tolerable) [verified: https://ar5iv.labs.arxiv.org/html/0811.1599].
  - Lee, Meißner, Olive, Shifman, Vonk 2020 (Phys. Rev. Research 2:033392): oxygen survival limits θ ≲ 0.11–0.12; "a universe with 0 < θ ≲ 0.1 will most probably look (almost) the same as a universe with θ = 0"; θ ~ 10⁻⁹ or 10⁻⁵ would not change life [verified: https://ar5iv.labs.arxiv.org/html/2006.12321].
  - Dine, Haskins, Ubaldi, Xu 2018 (JHEP 05:171): small θ is "a challenge" for anthropic landscapes; selection via Λ–θ correlation only under "quite stringent" conditions [verified: https://arxiv.org/abs/1801.03466].
- Bits (prior uniform on θ̄ ∈ [0, π): the Haar measure on the U(1) angle, the *canonical* prior, no normalisation issue):
  - total information in |θ̄| < 10⁻¹⁰: log₂(π/10⁻¹⁰) ≈ **34.9 bits**;
  - explained by φ_obs (|θ̄| < 0.1): log₂(π/0.1) ≈ **5.0 bits**;
  - **unexplained by φ_obs: log₂(0.1/10⁻¹⁰) ≈ 29.9 bits** (28.4 with Ubaldi's 2°).
- Who explains the 30 bits:
  - φ_none + P3: "θ̄ = 0 exactly" costs ~1–3 bits. (CKM-phase radiative corrections to θ̄ are ~10⁻¹⁶ or smaller [memory], so θ̄_tree = 0 is consistent.) Cheap but requires θ̄ (an invariant combination of θ and arg det M_q) to be the primitive.
  - Axion / Peccei–Quinn: dynamical relaxation. Costs law-form bits (extra field, U(1)_PQ, f_a) ≈ 10–60 [own guess]; pays back 30 bits + possibly ξ_c (axion DM, Tegmark et al. 2006 [verified abstract]).
  - Nelson–Barr (spontaneous CP) [memory].
  - φ_BH, φ_CEP: no known role for θ̄. φ_Collins: no.
- **Verdict θ̄:** 30 prior-robust bits that the life-telos cannot explain. Under P2/P3 that alone ≈ the whole φ_obs compression (25–60). Strongest single datum against "life is the best compressor".

### 4.2 Item table

| feature | needed for observers? | evidence | bits unexplained by φ_obs | discriminates? |
|---|---|---|---|---|
| θ̄ < 10⁻¹⁰ | no (θ̄ ≲ 0.1 suffices) | Lee et al. 2020; Ubaldi 2010; Dine et al. 2018 [verified] | ≈ 30 (prior-robust) | yes: φ_obs vs simplicity/axion |
| Λ position in window | no (any Λ below the edge works) | BHKP 2007 [verified] | 8–11 (P1) | yes: φ_obs vs CEP |
| 2nd+3rd generation masses (μ, τ, s, c, b, t) | apparently no [memory: no known biological/stellar role for μ, τ; c, b, t decouple at low energy] | — | 70 precision + exponents (P3 ≈ 60–80; P1 ≈ 380) | only vs φ_obs-minimal |
| CKM (4) | 3 gens needed for KM CP violation, but SM CPV far too small for baryogenesis [memory: standard] ⇒ not via this route | — | 24 precision | only vs minimal |
| ν mixing + masses | upper bound on Σm_ν (structure formation) plausibly anthropic [memory: Tegmark–Vilenkin–Pogosian 2005] [check]; mixing angles no | — | ≈ 27 precision − few | only vs minimal |
| generation multiplicity 3 (law-form) | no | — | 2 (code "×3") – 63 (Nielsen code, 10 extra reps × log₂78) | only vs minimal |
| strange quark | minor (nucleon σ-term, hyperons) [memory]; φ_BH via NS mass (failed) | Smolin 2006 [verified] | ≈ 4.5 | φ_BH (negatively) |
| weak force / SU(2)×Higgs | contested: not needed (HKP 2006, PRD 74:035006 [verified: lit note]); weakless world makes too little oxygen (Clavelli–White 2006, hep-ph/0609050, unpublished preprint [verified: abstract]); weakless hospitable universes may be *more* common once flavour is included (Gedalia–Jenkins–Perez 2011, PRD 83:115020 [verified: https://arxiv.org/abs/1010.2626]) | — | 0–61 (v hierarchy, if HKP right; bits migrate to light Yukawas, see §3.1) + few law-form bits | contested |
| top mass / Higgs quartic near-criticality (metastable EW vacuum) | only need lifetime ≫ 10¹⁰ yr [memory] | — | ≈ 9 + 10 precision + few bits of "criticality" | possibly a different principle (Froggatt–Nielsen multiple-point principle predicted m_t, m_H ~1995 [memory] [check]) |
| 3+1 dimensions | yes | Tegmark 1997 [verified] | 0 | explained |
| Q ~ 10⁻⁵, ξ_c/ξ_b ~ 5, η ~ 10⁻⁹ | yes, to within 1–2 decades | Tegmark et al. 2006 [verified] | precision only | explained |

- Totals unexplained by φ_obs:
  - prior-robust, not shared with rivals: θ̄ ≈ 30 bits; Λ position ≈ 8–11 (P1 only; CEP explains it).
  - shared with every telos (precision of superfluous parameters): ≈ 120 bits (70 + 24 + 27) + law-form 2–63 + exponents. These count against φ_obs-minimal only.
  - contested: weak sector 0–61.
- Basis caveat (important): "heavy quarks decouple" holds in the low-energy basis (Λ_QCD or m_p fixed, as in Jaffe et al.). If the description fixes α_s at a high scale, m_c, m_b, m_t enter α_s running and thus m_p, so they become "needed" in the sense of fixing m_p/M_Pl. Superfluousness is itself basis-dependent (another face of R5).

## 5. Output table (R2 + test)

Bits are I(L : φ), or for the last two columns parameter lists. "Range" spans priors and source choices. K(φ) not included (note 006).

| telos φ | I(L:φ) P1 uniform | I(L:φ) P2 log | I(L:φ) P3 universal | explains | fails to explain | verdict |
|---|---|---|---|---|---|---|
| none | 0 | 0 | 0 (+~30 on θ̄ via "simple value") | θ̄ ≈ 0 (P3 only) | all windows | default; wins under P2/P3 unless some K(φ) < ~20–60 bits |
| permit observers (φ_obs) | 200–900 | 25–50 | 20–60 | Λ upper bound, light masses, α, α_s, α_G (low-E basis), Q, ξ, dimensions, v (unless weakless) | θ̄ (30), Λ position (8–11), generations/CKM/ν mixing (~120, shared), near-criticality, possibly weak sector | pays only under P1 / UV-output Λ, and only if K(φ_obs) < 200–900. Fails under the measure 004 adopts |
| φ_obs-minimal (Select-first) | — | — | — | as φ_obs | ≥ 100 bits superfluous structure | refuted |
| maximise observers | ≤ φ_obs − ≳8 | ≤ φ_obs | ≤ φ_obs | as φ_obs, worse fit | Λ not at optimum (BHKP 1.8–3.5σ), Adams not-maximal | dominated by φ_obs |
| Smolin BH production | 0–250, sign uncertain | 0–20 | 0–20 | stellar/chemical windows (claimed); G_F | Q (PBH), m_s (2 M☉ NS), Λ (Vilenkin), θ̄, generations | unestablished; failures on record; cheap K could still make it competitive |
| Bousso CEP | 140–410 (Λ) + microphysics unknown | 7–15 | 10–15 | Λ incl. its position in window; flatness | θ̄, generations, everything micro (uncomputed) | best on Λ under every prior (+4–7 bits vs φ_obs); untested elsewhere |
| Collins discoverability | ? | ? | ? | anecdotes | no quantitative windows | not yet a hypothesis with an I |

## 6. Assessment

- **Does any predicate pay for itself?**
  - Under P3 (the universal prior, which 004 adopts to answer normalisability, R6): all I(L : φ) ≤ ~60 bits. 60 bits ≈ 10 ASCII characters. No serious candidate for K(φ_obs) is that short even relative to a physics library. φ_CEP and φ_BH (~10–20 bits of I) would need K(φ) ≲ 15 bits. **Most likely answer: no telos; L is explained (to the extent it is) by its own simplicity plus brute digits.**
  - Under P1, or under P3 with a UV-output language for Λ: φ_obs has 200–900 bits, φ_CEP ≈ 140–410 on Λ alone, φ_BH unknown. φ_obs pays if K(φ_obs) ≲ 200–900 bits; CEP pays if K(φ_CEP) ≲ ~140. Since K(φ_CEP), K(φ_BH) ≪ K(φ_obs) is plausible, **I − K likely ranks CEP ≥ BH > obs even here**, unless note 006 finds a very short φ_obs or CEP/BH fail on microphysics.
- **Is life the leading candidate?** No, on current numbers:
  - On the biggest term (Λ) CEP fits better under every prior.
  - The θ̄ test gives a prior-robust 30-bit deficit for φ_obs.
  - Life's one advantage: its windows on microphysics are actually computed; CEP's and BH's mostly are not. If CEP's maximum lands far from our α, m_q, Q, CEP loses those bits and φ_obs could lead under P1.
- **Is the result prior-driven?** Yes, massively. The P1 → P3 swing is ≈ 10–20× in total I and ≈ 100× on Λ. The only prior-robust numbers in this note are angles (θ̄: 30 bits unexplained) and *relative* comparisons on the same parameter (CEP − obs on Λ ≈ +4–7 in all three priors).
- **Consequence for 004.** The reduction "God-question ⇔ Telos(L) = life?" survives, but its answer is hostage to R5 in a specific, nameable way: **is ρ_Λ an IR primitive or a UV output in the reference language?** That is a physics question (what the UV theory is), not a philosophy question. Sufficiency condition (candidate for 003 §9): if the true UV theory makes ρ_Λ an output requiring ~400 bits of vacuum selection, φ_obs and φ_CEP each get ~400 bits on Λ; otherwise neither gets more than ~11.
- Consequence for 002 §4 / `big_questions.md` ("~400-bit budget"): should be restated as "≈ 400 bits under a flat prior / UV-output language; ≈ 4 bits under the universal prior with Λ primitive." Not edited here (one file only); flag for next session.

## 7. Objections to this note

- O1. Windows from one-parameter-at-a-time studies overstate I. True; joint variation (Adams; Aguirre's cold big bang) widens windows. Direction: lowers all I, strengthens the "no telos" verdict.
- O2. P3 as implemented (exponent prior 1/(n log²n)) presumes Λ is coded as mantissa × 10^{−n}. Any universal machine codes small *simple* numbers cheaply, but the constant depends on representation. The 3.9-bit figure is ± a few bits; the qualitative point (tens, not hundreds) is robust for any IR-primitive code.
- O3. φ_obs might also constrain the superfluous items in unknown ways (e.g. the muon's role in something). Then the "unexplained" counts drop. θ̄ is safe: Lee et al. explicitly say θ̄ ~ 10⁻⁵ changes nothing.
- O4. Precision bits are counted at today's error bars. They grow; windows don't. Over time any fixed I becomes a smaller fraction of K(L), irrelevant to the I > K(φ) criterion (which doesn't involve K(L)).
- O5. I treat parameter windows as independent and sum. Correlations (Λ–Q, v–Yukawas) could make sums too large (if degenerate) or too small (if anti-correlated). Factor ~1.3 [guess].
- O6. CEP results hold everything but Λ fixed. If φ_obs were also restricted to Λ alone, the comparison is apples-to-apples (+4–7 bits for CEP). On the other parameters CEP is simply unknown, not zero.

## 8. Next

- N1. Note 006: K(φ_obs), K(φ_BH), K(φ_CEP) relative to a fixed physics library. Now the needed thresholds are known: ≲ 15–60 bits (P3) or ≲ 140–900 (P1).
- N2. Decide R5 for Λ: survey whether string-landscape / discretuum proposals make ρ_Λ an output requiring ~400 bits of selection. Literature: Bousso–Polchinski 2000, Weinberg 1987 (PRL 59:2607) [memory], Martel–Shapiro–Weinberg 1998 [memory].
- N3. Compute CEP on microphysics (α, m_q, Q, η) or find who has [check: Bousso–Harnik 2010; Cline–Frey–Holder 2008 critique of CEP [memory]].
- N4. Lean / toy model: show I_P(Λ : φ_obs) → 400 under flat, → O(log n) under any computable universal code with Λ primitive. Simple lemma: m(10^{−n}) ≥ 2^{−K(n)−c}.
- N5. Update `big_questions.md` and `status.md` with H2–H4 (not done here by instruction).
- N6. Verify [memory]/[check] items: PDG values; θ̄–d_n conversion; 2 M☉ pulsars and Smolin's response; Epelbaum 2013 C/O window; Tegmark–Vilenkin–Pogosian neutrino bound; Adams §10.4 not-maximally-habitable wording.

## Sources verified this session

- Tegmark, Aguirre, Rees, Wilczek 2006, PRD 73:023505. https://arxiv.org/abs/astro-ph/0511774 ; Table 1, Table 4 via https://ar5iv.labs.arxiv.org/html/astro-ph/0511774
- Bousso, Harnik, Kribs, Perez 2007, PRD 76:043513. https://ar5iv.labs.arxiv.org/html/hep-th/0702115
- Bousso, Harnik 2010, arXiv 1001.1155 (abstract only). https://arxiv.org/abs/1001.1155
- Nielsen, Surlykke, Rugh 1994, hep-th/9407012. https://ar5iv.labs.arxiv.org/html/hep-th/9407012
- Ubaldi 2010, PRD 81:025011. https://ar5iv.labs.arxiv.org/html/0811.1599
- Lee, Meißner, Olive, Shifman, Vonk 2020, Phys. Rev. Research 2:033392. https://ar5iv.labs.arxiv.org/html/2006.12321
- Dine, Haskins, Ubaldi, Xu 2018, JHEP 05:171. https://arxiv.org/abs/1801.03466
- Clavelli, White 2006, hep-ph/0609050 (preprint). https://arxiv.org/abs/hep-ph/0609050
- Gedalia, Jenkins, Perez 2011, PRD 83:115020. https://arxiv.org/abs/1010.2626
- Jaffe, Jenkins, Kimchi 2009, PRD 79:065014. https://arxiv.org/abs/0809.1647
- Adams 2019, Phys. Rep. 807 (§1–2, §7 read). https://ar5iv.labs.arxiv.org/html/1902.03928
- Smolin 2006, hep-th/0612185. https://ar5iv.labs.arxiv.org/html/hep-th/0612185
- Hogan 2000, RMP 72:1149: basic structure depends mainly on 5 parameters (m_e, m_u, m_d, α, α_G) [verified via search snippet: https://arxiv.org/abs/astro-ph/9909295]. Consistent with §3.1's choice of constrained set.
- Abel et al. 2020 nEDM limit. https://jila.colorado.edu/node/14364
