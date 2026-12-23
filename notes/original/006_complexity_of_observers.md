# 006: How many bits is an observer? Estimating K(φ_obs) (BQW4, 004 R3)

Status: draft v1, 2026-12-09, Opus 5.5 (research agent). Red-team pending. All bit counts below marked "est." are my own order-of-magnitude estimates, with arithmetic shown. None comes from the literature: no prior estimate of K(φ_obs) was found (§7).
Depends on: 002 §4 (K-bridge), 003 (I6, I8, S3), 004 (telos criterion, §5 R3, §6).

## 0. Bottom line first

- The crux of 004: telos = life iff some life-predicate φ satisfies I(L : φ) − K(φ) > 0 and beats every rival predicate. Budget: I(L : φ) ≈ 400 bits from Λ alone, plus tens per other constant.
- **Main finding (F1, proxy dominance).** The ~400 Λ-bits are information about *structure formation* (Weinberg-type bound: galaxies must form), not about life. A predicate φ_struct ("bound structures above mass M form before time t") captures them at est. K ≈ 10²–10^2.6 bits. φ_obs proper (non-Boltzmann, replicating, predicting observers) costs est. K ≈ 10³–10⁴ bits. Unless life-specific fine-tuning beyond structure and chemistry exceeds ~10³ bits, which is unmeasured and plausibly ≈ 0, the telos criterion returns **φ_struct / φ_complex, not φ_life**.
- **F2, extensional collapse.** K(φ) is the complexity of the predicate's *extension* (a set of law-sets), not of any definition of it. If, on the parameter family F, "permits observers" and "permits long-lived complex chemistry in bound structures" pick out the same set, then K(φ_obs) = K(φ_complex) exactly. Then the telos criterion can say "the telos-set is the observer-permitting set" but not "the telos is life rather than chemistry." Life wins only in this deflationary, extensional sense.
- **F3, Boltzmann-brain tax (via I8).** A naive "∃ observer somewhere, sometime" predicate is satisfied by Boltzmann brains in any de Sitter phase whose horizon exceeds a brain. That window is Λ ≲ 10^−70 (Planck units), worth only ≈ 231 bits vs ≈ 400 for galaxy formation. The ~170-bit difference is earned only by an "ordinary observer" clause, and that clause is in effect φ_struct.
- **F4, I6 lifted to teloi.** φ_conscious can never beat its own physical extension: same I, and K at least as large. So "the universe is for *consciousness*" is never the output of the criterion, only "for {systems that are in fact conscious}."
- **F5, speed-prior variant.** If description length is charged log(runtime) (Levin Kt, Schmidhuber speed prior), deciding φ_obs costs ≈ 480–820 extra bits of simulation (atomic to Planck resolution, observable universe). That alone exceeds the budget. φ_struct costs ≈ 90 bits (kpc / Myr grid). Under time-sensitive priors only φ_struct-type teloi survive.
- **Verdict vs the ~400-bit budget:** telos = structure (and maybe chemistry) plausibly pays. Telos = life in the intensional sense plausibly doesn't, by 1–1.5 orders of magnitude. Telos = life in the extensional sense is undecided and hinges on one empirical number: Δ_life = log₂ μ(φ_complex)/μ(φ_obs) in law-space (§5).

## 1. What exactly is being estimated

- F = law-form (SM + GR) with free parameters θ ∈ Θ ⊂ ℝ^~26 at precision δ. A law-set L = (F, θ). (Varying the law-form itself: §6.4.)
- Reference machine U_phys = small universal language (e.g. binary lambda calculus, BLC) **plus library** Lib = {Sim_F(θ, x₀, t) → state; arithmetic; quantifiers over finite objects, implemented by dovetailing}. Lib does *not* include "pattern," "copy," "agent," "brain."
- φ ⊆ Θ (a set of parameter cells). K(φ) := min{|p| : U_phys^Lib(p, θ) decides / semi-decides / scores membership of θ in φ}.
- Accounting identity (heuristic, est.):
  - K(φ) ≈ K_logic + K_iface + K_thr + K_init
  - K_logic: quantifiers and connectives of the definition.
  - K_iface: map from Sim's raw output (quantum fields on a manifold) to the objects the definition talks about (patterns, molecules, subsystems, branches).
  - K_thr: numeric thresholds (each ≈ 5–30 bits: an exponent ≈ 5–8 bits, a 2-digit mantissa ≈ 7 more).
  - K_init: initial conditions (Sim needs x₀). Either Lib supplies a canonical x₀ (hot big bang), cost 0 here, or φ quantifies "for typical x₀," cost ≈ 10–50 bits [est.].
- Token-cost calibration:
  - BLC self-interpreter ≈ 206 bits (2022 version of Tromp's paper; 210 in the 2006 version) [verified (snippet): https://drops.dagstuhl.de/entities/document/10.4230/DagSemProc.06051.4]. So a whole interpreter costs ~200 bits. Any predicate with a few quantifiers and library calls sits at ≥ 10² bits.
  - Rule of thumb used below: a token = one primitive or variable reference, drawn from ~30–100 options ⇒ ≈ 5–7 bits/token. **N tokens ≈ 6N bits.** Machine-dependence (004 R5) is ≈ ±a factor 2 on these numbers, so only gaps of ≥ 1 order of magnitude count.

### 1.1 Three structural lemmas (used throughout)

- **L1 (extension, not intension).** K(φ) depends only on the set φ ⊆ Θ. For any two correct definitions D₁, D₂ of the same set, K(φ) ≤ min(|D₁|, |D₂|) + O(1). So K(φ_obs) ≤ K(any cheap proxy coextensive with φ_obs on Θ) + K(the symmetric difference).
- **L2 (predicate size ≠ replicator size).** "∃ a self-replicator" quantifies existentially over patterns. Its K doesn't grow with the size of the smallest replicator. Replicator size enters I(L : φ) (how much of Θ permits replicators), never K(φ). Contrast: a template predicate ("contains something like a DNA cell") pays K(template), and works only where our chemistry exists.
- **L3 (false positives only count in law-space).** The classic objections ("a thermostat / crystal / candle satisfies your definition") matter for the telos criterion only if there are law-sets θ with thermostats but no observers. A false positive inside a world that also contains observers costs nothing. A false positive *law-set* (φ true, no observers) inflates μ(φ) and so cuts I(L : φ) = log₂ μ(Θ)/μ(φ) (004 R2 convention). A false negative *on our own L* is fatal: φ then doesn't describe L.
- **L4 (arithmetical level).** The two-part code [φ][index of θ in φ] needs an enumeration of φ. For Σ₁ (semi-decidable) φ, dovetailing works, but the index is in halting order, not measure order, so K(L | φ) ≈ log₂ |φ| holds only up to an overhead [check: size of overhead]. For Π₁ or Σ₂ predicates ("persists forever," "Υ > θ") there's no such code on U. One needs U with a halting oracle, i.e. a *different* universal prior. So predicates above Σ₁ carry a hidden cost: they change S2 (the measure).

## 2. The predicate hierarchy (definition split, per CLAUDE.md "don't get stuck on words")

| label | informal content | nesting (extensions on Θ, conjectural) |
|---|---|---|
| φ_struct | long-lived gravitationally bound structures (galaxies, stars) form | widest |
| φ_complex | φ_struct ∧ many stable bound species (nuclei, atoms, molecules ≥ k atoms) for ≥ τ | ⊆ φ_struct |
| φ_life | ∃ non-trivial self-replicator with heritable variation | ⊆ φ_complex? (only if replicators need chemistry) |
| φ_agent | ∃ subsystem that predicts its environment and uses this to persist / act | ⊆ φ_life for *ordinary* agents (I8) |
| φ_obs | φ_agent restricted to ordinary (non-Boltzmann, coupled, I8) observers | ⊆ φ_agent |
| φ_conscious | ∃ phenomenally conscious subject | extension = ? (theory-relative, I6) |

- Physicists' fine-tuning arguments almost always check φ_struct or φ_complex proxies: galaxies form, stars burn long enough, stable deuterium/carbon/oxygen, chemistry exists, universe old enough [memory; e.g. Barnes 2012 review, Tegmark–Aguirre–Rees–Wilczek 2006, Weinberg 1987 on Λ via galaxy formation]. So the *measured* I(L : φ) is I(L : φ_complex). Nobody has computed I(L : φ_life | φ_complex). §5.

## 3. Candidate definitions, one by one

Format per candidate: definition sketch → K estimate with arithmetic → decidability → false positives (FP) / false negatives (FN) → literature facts.

### 3.0 Baselines: φ_struct, φ_complex

- φ_struct(θ) := ∃t ≤ t_max: the coarse-grained matter density field at scale ℓ has a connected region with mass ≥ M and density contrast ≥ Δ_c, persisting ≥ τ.
  - Tokens: ∃t, Sim, coarse(ℓ), region, mass, ≥ M, contrast ≥ Δ_c, persist τ, connectives ≈ 20–35 tokens ⇒ 120–210 bits. Thresholds M, Δ_c, τ, t_max, ℓ: 5 × (5–15) ≈ 25–75 bits. Interface is cheap: T^{00} is native to a cosmological simulator.
  - **est. K(φ_struct) ≈ 150–400 bits.** Thresholds can be relative to Planck units or to each other (e.g. Δ_c ≈ 200 is a property of collapse, ≈ 8 bits).
  - Decidable given t_max (bounded simulation). FP for life: worlds with galaxies but no chemistry. FN: none for us.
- φ_complex := φ_struct ∧ (≥ N stable bound species with lifetime ≥ τ) ∧ (bound aggregates of ≥ k species) ∧ (stellar lifetimes ≥ τ_*).
  - Needs a bound-state interface: spectrum of the Hamiltonian, or "localised excitations stable ≥ τ." That has to work uniformly across θ (can't hardcode "carbon," since the spectrum moves with θ). est. +20–80 tokens ⇒ +120–500 bits.
  - **est. K(φ_complex) ≈ 300–1000 bits.**

### 3.1 (a) Self-replication: von Neumann, CA loops, Life replicators

- Data on minimal replicators (sizes of *instances*; by L2 these bound I, not K):

| system | year | states | cells (body) | other | source |
|---|---|---|---|---|---|
| von Neumann UC, Nobili–Pesavento impl. | 1995 | 32 (vN: 29) | 6,329 | tape 145,315 cells; period 6.34×10¹⁰ | [verified: https://en.wikipedia.org/wiki/Von_Neumann_universal_constructor] |
| vN UC, Goucher & Buckley "phi9" | 2012 | 32 | 3,957 | tape 8,920; period 1.8×10⁸ | same |
| vN UC, Buckley codon5 (smallest body) | 2008 | 32 | 3,343 | tape 44,155 | same |
| Langton loop | 1984 | 8 | 86 | period 151 | [verified: https://en.wikipedia.org/wiki/Langton%27s_loops] |
| Byl loop | 1989 | 7 (some sources 6) | 12 | period 25 | same; state count disputed |
| Chou–Reggia loop | 1993 | 8 | 5 | period 15 | same |
| Evoloop (Sayama) | 1999 | 9 | 149 | period 363; evolves | same |
| Gemini (Life, Wade) | 2010 | 2 | 846,278 | bbox ≈ 4.2×10⁶ × 4.2×10⁶; period 33,699,586; a spaceship (self-constructing), not a fecund replicator | [verified (snippet): https://conwaylife.njohnston.ca/wiki/Gemini] |
| Life "linear propagator" (Greene) | 2013 | 2 | ≈ 290,096 (snippet) | first Life replicator; parent destroyed, bounded fecundity, so "replicator" status disputed | [verified (snippet): https://conwaylife.njohnston.ca/wiki/9hd] |
| Avida minimal replicator | 2017 | 26-instr. | 8 instructions | 914 of 26⁸ ≈ 2.09×10¹¹ length-8 genomes replicate ⇒ info ≈ 5.9 mers ≈ 27.7 bits | [verified: https://arxiv.org/abs/1701.03993] |
| Avida, random length-15 | 2015 | 26 | 15 | 58 replicators per 10⁹ samples ⇒ ≈ log₂(10⁹/58) ≈ 24 bits | [verified (snippet): https://arxiv.org/abs/1506.06988] |

- Lesson 1 (Langton/Chou–Reggia): replicator size can be traded into the rule table. A 5-cell loop needs an 8-state rule table built for it; in B1357/S1357 or Rule 90 *every* pattern replicates [verified: https://en.wikipedia.org/wiki/Replicator_(cellular_automaton)]. Inside a fixed law-form (Θ) this trade is unavailable. Across law-forms (§6.4) it makes trivial φ_rep almost vacuous.
- Lesson 2 (Avida): the *information* of a minimal replicator is ≈ 25–30 bits in a substrate built for replication, far below its raw length (8 × 4.7 = 37.6 bits). Relevant to how fecund L is (I side), not to K(φ).
- φ_rep-trivial(θ) := ∃x₀∃t∃P (|P| ≥ n, P bounded) ∃t′ > t: #disjoint ε-copies of P at t′ ≥ 2 · #copies at t ≥ 2, and the copies at t′ lie in the forward light-cone of those at t.
  - K_logic: ≈ 30–45 tokens ⇒ 180–270 bits.
  - K_iface: "pattern" and "ε-copy" over a quantum field state need (i) a coarse-graining (scale ℓ, observable, quantisation), ≈ 15–30 tokens; (ii) a branch decomposition, since the universal state is a superposition and "contains a replicator" is a branch-relative fact (decoherent / consistent histories, e.g. Riedel–Zurek–Zwolak redundant-records proposal [memory][check]), ≈ 20–100 tokens. Total ≈ 200–800 bits.
  - Option: quantify over coarse-grainings instead of fixing one. That's cheap in bits but wrecks specificity: Putnam/Searle-style triviality (any sufficiently rich dynamics implements any finite automaton under a gerrymandered map; Chalmers' reply restricts the maps) [memory]. Every law-set with enough degrees of freedom then becomes a false positive (L3).
  - **est. K(φ_rep-trivial) ≈ 400–1,100 bits.**
  - FP (law-space): crystal growth, fire, autocatalytic reaction fronts all copy patterns. Any θ with stable chemistry would pass, so μ(φ_rep-trivial) ≈ μ(φ_complex): it adds ≈ 0 bits of I over φ_complex at a higher K.
- φ_rep-vN (non-trivial, von Neumann architecture): replicator = constructor A + copier B + controller C + description d, with d copied *uninterpreted* and A builds from d *interpreted* (Langton's tape criterion [memory]). Cheap proxy: P has incompressible size ≥ k (e.g. LZ length ≥ k bits) *and* heritable variation (mutants of P also replicate and differ in rate).
  - Extra: functional decomposition, ≈ 50–300 tokens (300–1,800 bits); or the compression proxy plus heredity clause, ≈ 25–60 tokens (150–360 bits), plus a compressor in Lib, ≈ 100–300 bits if not free.
  - **est. K(φ_rep-vN) ≈ 600–3,000 bits.**
  - Decidability: Σ₁ (search for P, t, t′). Deciding "this θ *never* yields a replicator" is undecidable, since the law-form is computationally universal (Rice-type) [standard; check the reduction for continuous Sim].
  - FP: computer viruses, memes, prions (no heritable variation → fails proxy), mineral templating (Cairns-Smith clays) [memory]. FN: observers that don't replicate (a lone AI, Boltzmann brains, a sterile mule); post-biological minds.

### 3.2 (b) Autopoiesis

- Varela–Maturana–Uribe 1974 (BioSystems 5): a 2D lattice chemistry with substrate S, catalyst K, link L. Composition 2S + K → L + K, bonding L–L, disintegration L → 2S. A minimal case "satisfying the conditions for autopoietic organization": a self-repairing membrane of bonded links around a catalyst [verified (snippet): https://apice.unibo.it/xwiki/bin/view/Publication/AutopoiesisBiosystems5]. The paper gives a six-point key for deciding whether a unity is autopoietic [memory].
- McMullin 1997 (SFI WP 97-01-001) re-implemented it and "rediscovered" a crucial interaction absent from all previous descriptions [verified (snippet): https://ideas.repec.org/p/wop/safiwp/97-01-001.html]. That interaction is chain-based bond inhibition [memory]. Lesson: the published verbal definition *under-specified* even the toy model, so the true K of "autopoietic" is above what the prose suggests.
- φ_auto(θ) := ∃ a region R and a reaction network N (components, production relations) such that (1) N's components produce N's components, (2) N produces a boundary B ⊂ R, (3) B constrains N's reactions, (4) R persists while its material turns over (component identity ≠ material identity).
  - Needs: "component," "production relation," "boundary," "material turnover," each an interface notion over field states. ≈ 150–1,500 tokens.
  - **est. K(φ_auto) ≈ 10³–10⁴ bits.**
  - Decidability: not well-defined until "component" and "production" are fixed. With them fixed it's Σ₁ for finite witnesses.
  - FP: arguably hurricanes, flames, cities, economies (debated). FN: viruses; uploads / digital minds; any observer without metabolism.
  - Doesn't entail observerhood: a bacterium is autopoietic, so φ_auto ≈ φ_life, not φ_obs.

### 3.3 (c) FEP / Markov blankets

- φ_FEP(θ) := ∃ a partition of (coarse-grained) states into internal μ, sensory s, active a, external η such that μ ⊥ η | (s, a) under the NESS density, and μ parametrises a density q_μ(η) whose flow descends a free-energy bound (Friston 2013, "Life as we know it") [verified via repo lit note: https://pmc.ncbi.nlm.nih.gov/articles/PMC3730701].
  - K_logic small given a probability library: partition ∃, conditional-independence test, NESS, KL ≈ 40–120 tokens ⇒ 250–700 bits. Plus interface (which variables) ≈ 100–800.
  - **est. K(φ_FEP) ≈ 300–1,500 bits.**
  - But: "any system that exists will appear to minimize free energy" (Friston, same source). So extension ≈ "contains persistent, partly isolated structures" ≈ φ_struct/φ_complex. **Low K, low specificity:** I(L : φ_FEP) ≈ I(L : φ_struct) and K(φ_FEP) > K(φ_struct). It never wins.
  - Critiques: Bruineberg, Dołęga, Dewhurst & Baltieri 2022 (BBS 45, e183) distinguish "Pearl blankets" (an epistemic tool, relative to a model) from "Friston blankets" (metaphysical boundaries), and argue the latter need extra premises [verified (snippet): https://philsci-archive.pitt.edu/18467/]. Aguilera, Millidge, Tschantz & Buckley 2022 (Phys. Life Rev. 40) find blanket + solenoidal-flow conditions hard to satisfy even in weakly coupled linear systems [verified (snippet): https://arxiv.org/abs/2105.11203]. For us, Pearl-blanket model-relativity means the partition must be supplied: that's K_iface again.
  - Decidability: NESS needs a stationary density. A cosmology isn't stationary or ergodic, so this is a score at best, ill-defined at worst.
  - FP: rocks, candles, planets (law-space: every φ_struct world). FN: none, probably (too broad).

### 3.4 (d) Assembly theory

- Assembly index a(m) = minimum number of joining steps that build object m from basic units, reusing intermediates. Claim: abundant molecules (copy number ≫ 1) with a ≳ 15 are biosignatures, since abiotic production becomes astronomically improbable near MA 15 under Earth-like conditions (Marshall et al. 2021, Nat. Commun.) [verified (snippet): https://pmc.ncbi.nlm.nih.gov/articles/PMC8144626]. Authors note the threshold may differ elsewhere [same snippet].
- Counter-evidence: Hazen et al. 2024 (J. R. Soc. Interface) report mineral heteropolyanions with indices up to 21 (ewingite, ilmajokite) and conclude MA ≥ 15 is no unambiguous biosignature [verified (snippet): https://pubmed.ncbi.nlm.nih.gov/38378136/]. Reply by Walker, Mathis, Marshall & Cronin calls it a category error (preprint) [verified (snippet): https://arxiv.org/abs/2406.06826].
- φ_AT(θ) := ∃ object type m with a(m) ≥ a* and copy number ≥ n* in a bounded region.
  - a(·) over bond graphs ≈ 30–60 tokens (shortest-addition-chain-like search). The "molecule as bond graph" interface across θ ≈ 30–150 tokens. Thresholds a* (≈ 4 bits), n* (≈ 10 bits).
  - **est. K(φ_AT) ≈ 400–1,500 bits.**
  - Problem for the telos criterion: a* = 15 is calibrated on Earth chemistry. A θ-uniform threshold needs a* as a function of the chemistry's combinatorics (more bits), or a ratio test (observed abundance vs abiotic expectation, which needs an abiotic null model: many more bits).
  - Decidability: a(m) is computable by brute force (finite search). Hardness [check: claims it's NP-hard]. Σ₁ overall.
  - FP: minerals (Hazen; contested), polymers grown by templating. FN: life with low-a building blocks; non-molecular minds.
  - Tracks φ_life (selection/history), not φ_agent.

### 3.5 (e) Legg–Hutter universal intelligence / AIXI

- Υ(π) := Σ_μ 2^{−K(μ)} V_μ^π: expected reward of policy π summed over computable environments, weighted by simplicity (Legg & Hutter 2007, Minds & Machines) [memory]. AIXI maximises Υ, is incomputable [memory].
- φ_LH(θ) := ∃ an embedded subsystem π with I/O channels (o, r ↦ a) such that Υ(π) ≥ Υ*.
  - The Υ formula itself, given U and a reward channel: ≈ 50–150 tokens ⇒ 300–900 bits.
  - Interface: the agent/environment cut plus the reward channel. Physical subsystems have no labelled reward. Supplying one is a theory of goals: ≈ 10³–10⁴ bits [est.]. Embedded variants (Orseau & Ring 2012, space-time embedded intelligence) [memory] drop the dualist I/O assumption but need a utility over world-states (same cost).
  - **est. K(φ_LH) ≈ 10³–10⁴ bits.**
  - Decidability: Υ is not computable. "Υ ≥ Υ*" is at best limit-computable (Δ₂). By L4 that **changes the universal prior**: a hidden cost not counted in bits.
  - FP: a thermostat has Υ > 0. Any threshold Υ* above thermostats is arbitrary in K_thr. FN: none with a low threshold.

### 3.6 (f) IIT: Φ > threshold

- φ_IIT(θ) := ∃ a physical substrate S (a grain of elements) with Φ^max(S) ≥ Φ*.
  - IIT 3.0/4.0 machinery [memory: Albantakis et al. 2023 "IIT 4.0"]: transition probability matrix over the substrate; cause/effect repertoires; partitions; intrinsic-information measure; minimum-information partition; exclusion (max over subsets, grains, time scales); then Φ-structure. As a formal spec, est. 300–3,000 tokens ⇒ **2×10³–2×10⁴ bits**.
  - Interface: IIT is defined on discrete causal networks. Extracting a TPM from QFT (which elements? which grain?) isn't defined. The exclusion postulate is meant to fix the grain, but it presupposes a candidate set of elements. Quantum IIT proposals exist [memory][check]. Adds ≥ 10³ bits or is undefined.
  - Decidable for finite systems (super-exponential cost). For a universe it's a search over substrates, so Σ₁ at best.
  - FP: Aaronson 2014 showed large XOR expander networks get large Φ. Tononi accepted that such networks, even a 2D XOR grid, are conscious under IIT [verified (snippet): https://scottaaronson.blog/?p=1799, https://scottaaronson.blog/?p=1823]. In law-space, any θ allowing crystals with lattice dynamics may pass ⇒ μ(φ_IIT) ≈ μ(φ_complex), so I ≈ I(φ_complex) at 10× the K.
  - FN: feedforward systems have Φ = 0 even when functionally equivalent to recurrent ones (unfolding argument, Doerig et al. 2019) [memory].
  - Most expensive candidate, and its high-K / low-specificity profile is the worst possible for the telos criterion.

### 3.7 (g) Prediction: predictive / semantic information

- Predictive information I_pred(T) = I(past_T ; future_T), subextensive; its divergent part is a complexity measure (Bialek, Nemenman & Tishby 2001, Neural Comput. 13:2409) [verified (snippet): https://arxiv.org/abs/physics/0007070].
- φ_pred(θ) := ∃ subsystem X, environment E, lag τ: I(X_t ; E_{t+τ} | E_{∂,t}) ≥ ι*, where E_∂ = X's boundary inputs (so "predicts beyond what it currently senses").
  - ≈ 35–80 tokens ⇒ 200–500 bits, plus subsystem/environment interface 100–800.
  - **est. K(φ_pred) ≈ 300–1,300 bits.**
  - FP: clocks, tree rings, planetary orbits (any subsystem with slow internal dynamics correlated to periodic externals). Law-space: every φ_struct world.
  - Decidable for finite windows if mutual information is estimated from the simulator's ensemble.
- Semantic information (Kolchinsky & Wolpert 2018, Interface Focus 8:20180041): syntactic information about the environment that is causally necessary for the system to maintain its existence. Self-maintenance = staying in a low-entropy state, measured by a viability function. Causal necessity is tested by counterfactual interventions that scramble system–environment correlations. Explicitly applicable to "any physical system, living or otherwise" [verified (snippet): https://arxiv.org/abs/1806.08053].
  - φ_WK(θ) := ∃X: V(X | actual) − V(X | scrambled X–E correlations) ≥ v*. That's the best-shaped "agent" predicate here: thermostats with heaters pass weakly, rocks fail, clocks fail (scrambling a clock doesn't hurt its persistence).
  - ≈ 60–200 tokens ⇒ 350–1,200 bits, plus interface 200–800.
  - **est. K(φ_WK) ≈ 600–2,000 bits.**
  - FP: hurricanes? (Does scrambling SST correlations hurt them? Arguably yes.) Thermostat + heater systems. FN: minds in stable environments that don't need information to persist.

### 3.8 Composite: φ_obs proper

- φ_obs := φ_WK-agent (or φ_pred) ∧ the agent belongs to a lineage of φ_rep-vN replicators (historical clause, for I8) ∧ the agent's model is coupled to its world, i.e. not a fluctuation.
- Why the historical clause is mandatory (F3; I8 in 003):
  - In a de Sitter phase with horizon radius ≈ Λ^{−1/2} (Planck units), thermal fluctuations eventually produce any structure smaller than the horizon. Boltzmann brains need a horizon ≳ brain size ≈ 1 m ≈ 6.2×10³⁴ ℓ_P ⇒ Λ ≲ 2.6×10^−70 ⇒ I_Λ(φ_naive) ≈ log₂(1/2.6×10^−70) ≈ **231 bits** [est.; arithmetic in-session; assumes uniform prior on Λ ∈ [0, 1] Planck, as in 002 §4].
  - Ordinary observers need galaxy formation: Λ ≲ 10^−120 to 10^−122 ⇒ **≈ 399–405 bits** [same convention; Weinberg-type bound memory].
  - So the "ordinary observer" clause carries ≈ 170 Λ-bits, and those bits *are* structure formation.
  - Caveat: whether BB-dominated law-sets "contain observers" is the I8 question. If they count, φ_obs loses ≈ 170 bits of I. If they don't, φ_obs must pay for a clause that excludes them.
- **est. K(φ_obs) ≈ K(φ_rep-vN) + K(φ_WK) + K(history/coupling) − shared interface ≈ (600–3,000) + (600–2,000) + (100–500) − (200–1,000) ≈ 1.1×10³–4.5×10³ bits; with IIT- or LH-style agent clauses up to ~10⁴.**

## 4. Summary table (all K values est., order of magnitude; "I-track" = which fine-tuning information it can claim)

| predicate | captures | est. K (bits) | arithmetical level | main FP (law-space) | main FN (for observers) | I-track |
|---|---|---|---|---|---|---|
| φ_struct | bound structures form | 150–400 | decidable (bounded t) | galaxy worlds without chemistry | none | Λ (~400), Q, gravity |
| φ_complex | + stable chemistry, long-lived stars | 300–1,000 | decidable / Σ₁ | lifeless-chemistry worlds | exotic non-chemical life | ≈ all measured fine-tuning |
| φ_FEP | persistent blanketed systems | 300–1,500 | ill-defined / score | ≈ φ_struct worlds | none | ≈ φ_struct |
| φ_pred | subsystem predicts environment | 300–1,300 | decidable (finite window) | ≈ φ_struct worlds (clocks) | none | ≈ φ_struct |
| φ_rep-trivial | pattern copying | 400–1,100 | Σ₁ | ≈ φ_complex worlds (crystals) | non-replicating minds | ≈ φ_complex |
| φ_AT (a ≥ a*) | selection-made objects | 400–1,500 | Σ₁ (a computable) | minerals (contested) | low-a life, AI | φ_complex + Δ_life |
| φ_rep-vN | open-ended, description-based replication | 600–3,000 | Σ₁ | memes, digital life (in law-forms that allow them) | lone AI, BB | φ_complex + Δ_life |
| φ_WK | information used for self-maintenance | 600–2,000 | decidable-ish (interventions in Sim) | hurricanes?, thermostats | stable-environment minds | φ_complex + part of Δ_life |
| φ_auto | autopoietic unity | 10³–10⁴ | under-specified | flames?, cities | viruses, uploads | ≈ φ_rep |
| φ_obs (composite, I8-respecting) | ordinary observers | 1.1×10³–4.5×10³ (to 10⁴) | Σ₁ | few | non-lineage minds | φ_complex + Δ_life + Δ_agent |
| φ_LH (Υ ≥ Υ*) | general intelligence | 10³–10⁴, + changes prior (Δ₂) | Δ₂, incomputable | thermostats (low Υ*) | none | as φ_obs |
| φ_IIT (Φ ≥ Φ*) | integration | 2×10³–2×10⁴, + undefined interface | Σ₁ for finite | ≈ φ_complex (XOR grids) | feedforward minds | ≈ φ_complex |
| φ_conscious | phenomenal subjects | K(φ_obs-ext) + K(psychophysical bridge); intension not stateable without a theory (I6) | ? | theory-relative | theory-relative | ≤ its extension's I |

## 5. Which predicate does I(L : φ) actually track? (the main output)

### 5.1 Proxy dominance lemma (PD)

- Let φ_o ⊆ φ_c be extensions on Θ (e.g. φ_o = φ_obs, φ_c = φ_complex). Write Δ := I(L : φ_o) − I(L : φ_c) = log₂ μ(φ_c)/μ(φ_o) ≥ 0.
- Then φ_o beats φ_c as telos iff K(φ_o) − K(φ_c) < Δ (up to O(log)).
- Proof: the definition of telos (004 §2) and I = log μ(Θ)/μ(φ). ∎ (Trivial. Its value is the decomposition.)
- With §4: K(φ_obs) − K(φ_complex) ≈ 10³ (range ≈ 10²–4×10³). So life beats chemistry iff **Δ_life ≳ 10³ bits**, i.e. iff, within the chemistry-permitting region, the observer-permitting parameter cells occupy a fraction ≲ 2^−1000 ≈ 10^−300.

### 5.2 What is Δ_life empirically?

- Measured: ≈ 0. The literature computes life-permitting windows *through* proxies (stars, stable nuclei, chemistry, structure). No parameter constraint is known to the author that is stated as "life needs X" and *not* reducible to a chemistry/structure condition [check: survey Barnes 2012, Adams 2019 for any parameter whose bound is justified by biology per se; candidates: water's density anomaly, stellar UV for photosynthesis, the Hoyle-state window if read as "enough carbon" — all chemistry-level].
- Expected (est.): small, for the infinite/large-universe case. φ is "∃ observers *somewhere*," and in a large universe that is ≈ "P(observers per suitable site) > 0" ≈ "the chemistry supports *some* replicator lineage." Life's probability per planet can vary with θ, but existence needs only nonzero probability. Avida's ≈ 25–30-bit minimal replicators in a replication-friendly substrate suggest replicator existence is not a needle requirement *given* rich chemistry [weak analogy; check].
- Exception: a *small* universe (finite, ≈ 10²² stars), where life's per-site probability matters. Then Δ_life ≈ log₂(1/P(life ≥ 1 | φ_complex, θ)) could be large (hard steps). But the anthropic update on that is SSA/SIA-dependent (001 D2; verdict). And note 004's I(L : φ) counts extensions, not probabilities; the probabilistic version needs a separate formalism [open].
- Conclusion: on current evidence **Δ_life ≈ 0 ≪ 10³**, so **telos = φ_complex (or φ_struct for the Λ-bits), not φ_life**, if the criterion is read intensionally.

### 5.3 The extensional collapse (F2) and the definition split

- If Δ_life = 0 exactly, then φ_obs and φ_complex are the same subset of Θ. By L1, K(φ_obs) = K(φ_complex). The criterion can't tell them apart: they are one telos.
- Split "telos = life" into explicit definitions:

| reading | definition | current answer |
|---|---|---|
| T-ext | argmax-φ's *extension* equals the observer-permitting set | open; plausible if Δ_life ≈ 0 and φ_complex pays (K ≲ 400–600 vs I ≈ 400–600) |
| T-int | the *shortest program* for argmax-φ refers to observers (computes replicators/agents) | likely **no**: chemistry/structure programs are 1–1.5 orders shorter |
| T-strict | some observer-referring φ has I − K > 0 *and* beats all non-observer φ by more than the machine constant | likely **no** (needs Δ_life ≳ 10³) |
| T-Λ | restricted to the Λ-bits only | telos = structure formation (φ_struct, K ≈ 150–400 vs I ≈ 400); also competes with Bousso's CEP (004 §4), whose K is plausibly similar [est.; not computed] |

- Which reading matters for T4/T5/T6? T-ext gives "the laws are best explained as {the set that permits us}," which is the minimal T5. T6 ("the universe is fundamentally oriented toward life") needs T-int: orientation means the explanation *goes through* life. So the T6 version plausibly fails, and the T5-minimal version is open.

### 5.4 Consciousness (F4; relation to I6)

- Let φ_con have extension E_con ⊆ Θ. Physical fine-tuning data constrain θ only via physics, so I(L : φ_con) = log μ(Θ)/μ(E_con). Any physical predicate with extension E_con has the same I.
- K(φ_con) ≥ K(E_con) (L1), with equality iff the shortest program for E_con is "the consciousness program." So φ_con never strictly beats its physical extension. At best it ties, which is a choice of name.
- If the psychophysical bridge is gerrymandered (consciousness "weird" in 002's horn-1 sense), E_con ≠ E_obs and K(E_con) ≥ K(E_obs) + K(bridge difference). That confirms 002 §4: weird consciousness *weakens* the telos case.
- Telos-level I6: **the telos criterion sees consciousness only through its extension. "The universe is for consciousness" is either an extensional claim (= T-ext with E_con) or not an output of the criterion.**

## 6. Robustness and caveats

### 6.1 Budget uncertainty

- The ~400 Λ-bits assume a uniform prior on Λ in Planck units (002 §4). Other priors (log-uniform, SUSY-scale cutoff) shrink it to ≈ 100–200 bits [est.: cutoff at 1 TeV⁴ instead of M_P⁴ removes 4·log₂(10^16) ≈ 213 bits]. Then even φ_struct is marginal (K 150–400 vs I 190–400).
- Other constants add "tens of bits each" (004). Suppose 20 constants × 10–30 bits ⇒ +200–600. Total budget ≈ 600–1,000 bits, still almost all φ_complex-trackable. PD is unaffected: what matters is Δ_life, not the total.

### 6.2 Machine-dependence (004 R5)

- All §4 numbers carry ≈ ×2 machine-dependence (token-cost variation 4–8 bits; library choices). The φ_struct-vs-budget comparison (150–400 vs ~400) is **within** that error: not robust. The φ_obs-vs-budget comparison (≳ 10³ vs ~400) is ≈ 0.4–1 orders of magnitude: moderately robust. φ_IIT / φ_auto / φ_LH vs budget: robust.
- Library choice is the dominant lever. If Lib includes "branches," "bound states," and "subsystems" as free primitives, K_iface → 0 and every estimate drops ≈ 200–1,000 bits. But then the library is doing the conceptual work, and the reference machine is tuned to observers (a hidden K(φ) moved into U). Discipline: Lib = Sim + generic math only.

### 6.3 Speed-prior variant (F5)

- Under Levin's Kt (|p| + log₂ t) or Schmidhuber's speed prior [memory], deciding φ requires simulating θ until the witness appears.
- φ_obs needs resolution fine enough for chemistry, over a cosmological volume and time (or a search for where to zoom in, at similar cost):
  - Planck resolution, observable universe (age 4.35×10¹⁷ s, radius 4.4×10²⁶ m): log₂(t/t_P · V/ℓ_P³) ≈ **817 bits**.
  - Atomic resolution (10^−10 m, 10^−16 s): ≈ **479 bits**.
- φ_struct at (1 kpc)³ cells and 1 Myr steps: ≈ **87 bits**. [All three computed in-session; volume = comoving observable universe; order-of-magnitude.]
- Under time-penalised priors, φ_obs is out by > 10³ bits total, and φ_struct survives. Ironically the speed prior is the prior best motivated by "the universe is a computation."

### 6.4 Across law-forms (not just parameters)

- If the domain is all computable law-forms, φ_rep-trivial is satisfied by vast numbers of tiny rule-sets (Rule 90, B1357/S1357: every pattern replicates). μ(φ_rep-trivial) is then huge and I ≈ small. Only φ_rep-vN-type (open-ended, description-based) predicates retain specificity, at K ≥ 600–3,000.
- Conversely, I(L : φ) over law-forms is unknown: how much of the *form* of SM + GR does φ_obs pin down? (Three dimensions, chirality, gauge groups?) Not estimated anywhere [gap].

### 6.5 Known weak points (red team here)

- W1. Token-count estimates are guesses. Nobody has written these predicates. The honest error bar is ≈ ×3 for the cheap ones and ≈ ×10 for IIT/autopoiesis.
- W2. PD assumes nested extensions. If some observer-permitting θ lack φ_complex (exotic life: plasma, neutron-star, dark-sector life), φ_obs ⊄ φ_complex, and φ_complex has a false negative.
- W3. Δ_life ≈ 0 is an argument from absence (nobody computed it), not a measurement. It could be large if open-ended evolution needs fine-tuned conditions (e.g. a narrow window for a stable genetic polymer).
- W4. The "observers somewhere" reading (existence) vs a measure-weighted reading (how many observers) changes I. The latter is SIA-like and brings 001/verdict principle-dependence into note 004. 004 hasn't stated which it uses [flag for 004 v2].
- W5. K_iface for branches may be much larger than estimated if the "preferred basis" problem has no short solution.

## 7. Prior estimates in the literature ("how many bits to define life / an observer")

- Chaitin 1970 ("To a mathematical definition of 'life'", ACM SIGACT News 4) and 1979 ("Toward a mathematical definition of 'life'", in Levine & Tribus eds., The Maximum Entropy Formalism, MIT Press, pp. 477–498) [verified (bibliographic snippet): https://link.springer.com/doi/10.1007/BF02084159]. Content [memory]: life as high algorithmic mutual information among parts across scales ("d-diameter complexity"). It gives a *measure* of organisation in a world, **not** a bit count for the definition itself. As a predicate: φ_Chaitin := ∃ region where Σ_parts K(part) − K(whole) ≥ c at diameter d. est. K ≈ 300–1,000 (needs a compressor approximating K). FP: any structured matter (crystals have high mutual information between parts) ⇒ ≈ φ_complex.
- Adami / Avida: information content of minimal replicators ≈ 24–28 bits (§3.1). This is I-side (how special replicators are within a substrate), not K(φ). It is the closest numeric prior art and it measures the other side of the inequality.
- Kolchinsky & Wolpert 2018: a definition of agency-relevant information, substrate-neutral, no bit count (§3.7).
- Legg & Hutter 2007: a definition of intelligence whose formula is short (≈ one line given U) but whose physical application isn't (§3.5) [memory].
- Hutter 2010 ("A complete theory of everything (will be subjective)") [verified in repo: https://arxiv.org/abs/0912.5434]: the cost of *locating* an observer inside a universe, K(observer location). That's a different quantity from K(φ). The location cost is per-observer indexing; K(φ) is a predicate on law-sets. Don't conflate. (A 004-style criterion could combine them: L via φ, then us via location.)
- Müller (law without law), Standish, Schmidhuber 1997, UDASSA: observer-first or universal-prior frameworks; none found giving K(φ_obs) [memory; not exhaustively searched].
- **Gap (searched this session, not found):** any explicit estimate of the description length of an observer- or life-predicate relative to physics. Plausibly new. Confidence: low-moderate (web search only; no Google Scholar sweep) [check: high priority, BQW2].

## 8. Consequences for the repo

- 004's telos question now splits (§5.3):
  - T-int / T-strict: **likely "not life"**. The telos is structure/chemistry. The life-specific margin Δ_life would need to exceed ≈ 10³ bits, and the evidence is ≈ 0.
  - T-ext: open, and hinges on Δ_life and on whether φ_complex pays at all (K ≈ 300–1,000 vs I ≈ 400–1,000: within machine error).
- 002 §4 "counterintuitive result" survives and sharpens: the case for a life-directed G is strongest exactly when observers are coextensive with a cheap physical proxy. But then the proxy, not life, does the compressing (T6 fails, T5-minimal survives).
- I4 (aim without aimer) interacts: a personal God choosing for *life* pays K(agent) + K(φ_obs). A "structure-maximising law" pays only K(φ_struct). Fine-tuning favours the latter over both [est.].
- Suggested additions to status.md (not done here; edit-scope restriction): kill-list entry "telos = life (intensional), killed pending Δ_life," and new candidate "telos = structure formation (Λ)."

## 9. Next (concrete)

- N1 **Toy law-space (formal/):** the 2¹⁸ Life-like outer-totalistic rules (B/S sets) as Θ. Implement φ_struct-analogue (persistent bounded patterns), φ_rep-trivial, φ_rep-vN-proxy in a fixed minimal language. Measure K (program length) and I (fraction of rules) for each; test PD and extensional collapse directly. Known datum: HighLife (B36/S23) has a simple replicator; Life needs ~10⁵–10⁶-cell constructions.
- N2 Literature: does any fine-tuning constraint rest on biology rather than chemistry/structure? (Determines Δ_life; §5.2 check.)
- N3 Compute K(φ_CEP) (Bousso) in the same accounting as φ_struct: is the Λ-telos thermodynamic or structural?
- N4 State 004 v2's I(L : φ) as existence-based or measure-based (W4). They give different Δ_life.
- N5 Lean: PD lemma (§5.1) and the L1 extensional bound with an axiomatised K (abstract; same style as `kbridge`).
