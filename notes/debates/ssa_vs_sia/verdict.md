# SSA vs SIA: judge's verdict

Debate doc. Judge for `ssa_advocate.md` and `sia_advocate.md` (same folder).
Written 2026-12-09, Claude Opus 5.5, judge agent. Saw both docs; advocates didn't see each other's.
Provenance: `[verified: URL]` = checked this session. `[memory]`. `[check]`. `[judge algebra]` = my derivation, shown here.
Notation: W finite, P(w) prior, n_E(w) = # centers with my total evidence E, n_R(w) = # centers in reference class R ⊇ E-centers.
Rules: ρ_SIA = n_E; ρ_SSA,R = n_E/n_R; ρ_CC = ρ_SSA-narrow = 1[n_E > 0]; ρ_FNC = 1 − (1−q)^{N(w)}. Posterior ∝ P(w)·ρ(w).

Summary:
- Every definition except D-evidential: the advocates agree on the numbers. They conceded the same things independently.
- What's left is **one** degree of freedom, not two or three. ρ_SIA/ρ_SSA = n_R. S1 (head count), S2 (dead centers) and S3 (D-evidential = frequency?) are three views of it.
- New, a trilemma (§2.1): no count-based rule has all three of: no head-count boost, locality, big-world discrimination. Both advocates accept the third. So the dispute is: give up locality (SSA) or give up "no head-count boost" (SIA).
- Ruling on the core: **undecided**. Neither doc gets past bullet symmetry. Several sub-disputes *are* decidable (§2.4).
- Robust project results: G that raises P(life) vs a single indifferent universe; mechanism-blindness (teleology vs selection); zero support for accompanying G; D1's position signal; the harmony likelihood; BB self-undermining.
- Principle-dependent: fecund G (the sign can flip), Leslie tie, D2, D3, Q5a in a multiverse, all of Q5d.
- Q5d results (SSA vs panpsychism, SIA for functionalism) hold, under exact conditions (§3.4). SSA's version has prior art (Standish).

---

## 1. Unified definitional split

Canonical labels. Mapping: SSA doc label / SIA doc label.

- **D-chance**: objective chance of H. (SSA D7 / SIA D0)
- **D-prior**: uncentered prior before self-location (Sunday credence). (— / SIA D5)
- **D-awake-bet**: break-even price when every awakening/observer buys the same ticket, payoffs summed. (D1 / D1)
- **D-world-bet**: one bet settled per run/world. (D2 / D2)
- **D-freq-moments**: long-run frequency of H among observer-moments, ensemble drawn at prior frequencies. (D3 / D3)
- **D-freq-worlds**: long-run frequency of H among runs/worlds. (D4 / D4)
- **D-freq-worlds|E**: frequency of H among worlds that contain an E-center. (implicit in both; = CC / SSA-narrow)
- **D-evidential**: degree of support for world-H from total centered evidence. (D5 / D6)
- **D-ADT**: decision-relative rate, given utilities (Armstrong). (D6 / D7)
- **D-FNC**: credence after conditioning on the uncentered "someone with exactly E exists". (— / D8)
- **D-Monday**: P(heads | awake, told "Monday"). A test case, not a definition. (D8 / test case)

| Label | SB P(heads) | PP odds T2:T1 | SSA doc | SIA doc | Status |
|---|---|---|---|---|---|
| D-chance | 1/2 | n/a (prior 1:1) | agrees | agrees | agreed |
| D-prior | 1/2 | 1:1 | agrees | agrees | agreed |
| D-awake-bet | 1/3 | 10^12:1 | concedes | claims | agreed. Caveat below: needs a matching decision theory |
| D-world-bet | 1/2 | 1:1 | claims | concedes | agreed |
| D-freq-moments | 1/3 | ≈10^12:1 (counterfactual ensemble) | concedes as frequency | claims | agreed as frequency |
| D-freq-worlds | 1/2 | 1:1 | claims | concedes | agreed |
| D-freq-worlds\|E | 1/2 | 1:1 | implicit | implicit | agreed (just arithmetic) |
| D-evidential | SSA 1/2, SIA 1/3 | SSA 1:1, SIA 10^12:1 | 1/2 | 1/3 | **contested** |
| D-ADT | 1/2 (average, psych.-selfish), 1/3 (total, phys.-selfish) | 1:1 / 10^12:1 by utility | concedes relativity | concedes relativity | agreed [verified: https://ar5iv.labs.arxiv.org/html/1110.6437 via lit note] |
| D-FNC | 1/3 | ≈10^12:1 unless N·q ≳ 1 | "Neal gets 1/3" | 1/3 | agreed. Neal: "1/3 is indeed the correct probability of Heads" [verified: https://ar5iv.labs.arxiv.org/html/math/0608592] |
| D-Monday | thirder 1/2; double-halfer 1/2; Lewis-halfer 2/3 | n/a | concedes Lewis's cost | presses it | agreed that 2/3 is a cost; dispute internal to the halfers |

Caveat on D-awake-bet [judge algebra; Briggs 2010 for the general point, memory]:
- Ticket pays 1 if heads, price x, bought at every awakening. Break-even x:
  - thirder + CDT: 1/3. halfer + EDT (the decision fixes both tails bets): (1/2)(1−x) = (1/2)(2x) ⇒ 1/3.
  - halfer + CDT: 1/2 (loses money over runs). thirder + EDT: (1/3)(1−x) = (2/3)(2x) ⇒ 1/5 (double-counts).
- So "SSA reproduces 1/3 by counting bets" (SSA doc D1) is true only for halfer + EDT/policy reasoning. Each credence needs its own decision theory.

Where the advocates agree, beyond the table:
- D-evidential is the definition that matters for T5 and Q5. Both say so.
- The self-sampling family beats CC/FNC-saturated on Bostrom's big-world (CMB) test. SSA A4 concession; SIA A8. [verified: Bostrom 2002 J Phil 99(12): 607–623, https://anthropic-principle.com/preprints/cos/big]
- SIA is R-independent; that's a real advantage (SSA O2 concession).
- SIA is uniquely stuck on cross-world infinite comparisons (SIA §3.2 concession).
- A single-universe G+ (raises p → p′) gets factor p′/p under all rules.
- D-ADT has no utility-free answer.

---

## 2. The substantive core

### 2.0 Reconciling S1/S2/S3

- SSA doc: S1 head count, S2 typicality penalty, S3 "is D5 = D3?".
- SIA doc: S1 count-sensitivity, S2 locality/dead centers, S3 partly verbal (bets).
- Reduction [judge algebra]:
  - For any two worlds: LR_SIA(w1:w2) / LR_SSA,R(w1:w2) = n_R(w1)/n_R(w2).
  - S1 = the case where n_E scales with n_R (PP, SB): SIA boosts, SSA neutral.
  - S2 = the case where n_E is fixed and n_R grows (Doomsday, Adam & Eve, BB, fecund G with non-E life, panpsychism): SSA penalises, SIA neutral.
  - So S1 and S2 are one parameter: does 1/n_R enter ρ? Plus a second, internal to SSA: which R.
  - SSA's S3 and SIA's A1 (calibration) = the same crux (§2.2).
- Tilt identity (SSA doc §1, Lean 1): **correct**.
  - P′(w) ∝ P(w)·n_R(w) ⇒ P′(w)·n_E/n_R ∝ P(w)·n_E = SIA weight.
  - **But symmetric**: P″(w) ∝ P(w)/n_R(w) ⇒ P″·n_E ∝ SSA weight. So SSA = SIA on an anti-population prior.
  - The identity shows there's one degree of freedom. It doesn't assign the burden (contra SSA A3).
  - Better framing: both put a prior over *centers*. SIA: each center gets P(w). SSA: each world's P(w) is split over its R-centers. The question is which marginal to keep: the per-center weights or the world marginal.

### 2.1 New: the count-rule trilemma [judge algebra]

- Count-based rule: ρ(w) = f(n_E(w), n_R(w)), with n_E ≤ n_R.
- Desiderata:
  - (i) **No head-count boost**: f(k·a, k·b) = f(a, b) for some k > 1 and all large a ≤ b. (Kills PP, SB-thirding.)
  - (ii) **Locality**: f(a, b) = f(a, b′) for all b, b′ ≥ a. Adding dead centers to one world leaves the posterior unchanged.
  - (iii) **Big-world discrimination**: at fixed n_R = N large, f strictly increasing in n_E. (Bostrom's CMB case.)
- Claim: no f satisfies (i)–(iii).
  - Proof: (ii) ⇒ f(a, b) = g(a). (i) ⇒ g(ka) = g(a) for all large a. (iii) ⇒ g strictly increasing on large a. But g(a) < g(ka) = g(a). Contradiction.
- Who drops what:
  - SIA drops (i). SSA-broad drops (ii). CC / SSA-narrow / FNC-saturated drops (iii).
  - FNC in the linear regime ≈ SIA: it drops (i).
- Both advocates accept (iii). So the live choice is (i) vs (ii). PP is the price of (ii); Doomsday / Adam & Eve / dead-center dependence is the price of (i).
- Status: elementary. I didn't find it stated in this form [check prior art: IHR §7 theorems may be close].

### 2.2 Core disagreement K1: count vs locality (S1 + S2 merged)

- Strongest SSA arguments:
  - A6 / PP: an armchair 10^12:1 on cosmology. Infinite worlds get probability 1.
  - A1 / reflection: no update on foreseen, certain evidence.
  - A5: SS factor tracks the degree of fine-tuning; SI factor n doesn't (IHR). [verified via lit note: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Strongest SIA arguments:
  - A3/A4: no R, locality. The SSA doc concedes this is SSA's largest structural cost.
  - A2: Elga. Keeps ordinary conditionalization and Monday = 1/2. Halfers pay either 2/3 (Lewis) or a non-standard update (double-halfers).
  - A5: FNC = plain conditioning, no anthropic principle. Gives 1/3 in SB [verified, above]. And with fine-grained E, PP worlds of 10^36 observers are nowhere near saturated (N·q ≪ 1), so FNC gives ≈ SIA's 10^12:1 [judge algebra]. Neal: preference for an infinite universe "only very large, not infinite" [verified: https://ar5iv.labs.arxiv.org/html/math/0608592].
- Checks on claimed asymmetries:
  - SSA A2/A6 "SSA updates are bounded, SIA's aren't": **false for broad R**. The S2 penalty is 1/k with k unbounded (the SSA doc's own Lean 6).
    - Mirror PP [judge example]: T1 = 10^10 humans; T2 = the same humans + 10^80 micro-subjects in R. SSA-broad: 10^70:1 for T1 from the armchair.
    - Boundedness holds only for SSA-narrow, which fails (iii).
  - SIA A1 "calibration favours SIA": both rules are proper-score optimal for different aggregations (§2.3). No asymmetry.
  - SIA §3.1(a) "SSA's presumptuousness conflicts with known chances, SIA's doesn't": true of Adam & Eve and Lazy Adam. Doomsday has no chance conflict. Partial.
- **Ruling: undecided.** Confidence ~0.7 that neither doc's arguments settle it.
  - Each side has an unbounded armchair verdict (PP vs Doomsday / mirror PP).
  - Each side's best structural argument (locality vs no head-count boost) is just one horn of the trilemma.
  - What would decide it:
    - (a) An independent argument that D-evidential must keep the world marginal (favours SSA) or the per-center weights (favours SIA).
    - (b) A principled, fixed R for SSA with stable predictions (would remove SSA's worst cost).
    - (c) A cross-world measure for infinite worlds (would remove SIA's worst cost).
    - (d) A proof that utility-free D-evidential is incoherent ⇒ ADT dissolution (§2.3).
  - Low-confidence lean, flagged as the judge's: SIA on finite toy cases (SB); neither in cosmology, where infinities make SIA's count verdicts measure-relative.

### 2.3 Core disagreement K2: is D-evidential = a frequency? (SSA S3 = SIA A1)

- Scoring theorem (SIA L7) [judge algebra, verified]:
  - Policy: every E-center reports c. Loss L_a(c) = Σ_w P(w)·a(w)·(c − 1_H(w))².
  - L_a′(c) = 0 ⇒ c* = Σ_{w∈H} P·a / Σ_w P·a. Unique if Σ P·a > 0 (strictly convex).
  - a = n_E: summed loss over all E-centers ⇒ c* = SIA.
  - a = n_E/n_R: per-world *average* loss over R. Non-E members' losses don't depend on c ⇒ weight n_E/n_R ⇒ c* = SSA-R.
  - a = 1[n_E > 0]: per-world average over E-centers ⇒ c* = CC.
- So "calibration" splits: SIA is calibrated over E-centers (D-freq-moments); CC is calibrated over worlds containing E (D-freq-worlds|E); SSA-R over R-averages.
- Same split as ADT total vs average. [verified via lit note]
- **Ruling: dissolves under the split.** Confidence 0.8.
  - D-evidential = D-freq-moments is the SIA thesis, not an argument for it. The SIA doc admits this ("sum-vs-average re-dressed").
  - D-evidential = D-freq-worlds|E is likewise the CC/SSA thesis.
  - No further fact without an extra premise of type (a) in §2.2.

### 2.4 Sub-disputes that *can* be ruled

- **Big-world discrimination (iii) required.** Against CC/FNC-saturated. Both advocates agree. 0.75.
- **Infinite worlds.** Both need a measure within a world. SIA is worse across worlds (∞ vs finite gets probability 1; ∞/∞ undefined). SIA concedes. Ruling: SSA less bad. 0.7. Neither is usable for infinite cosmologies without a measure.
- **Lewis-halfer 2/3 on Monday.** A cost. Thirder and double-halfer agree on 1/2. Ruling: against the Lewis form. 0.8. The double-halfer's non-standard update is an open cost (SSA O4).
- **FNC as an ally.** SSA doc: "ally against SIA in big worlds (saturation kills PP)". Only for worlds big enough that exact-E copies recur. For PP as stated, FNC ≈ SIA. Ruling: FNC is SIA's ally in all finite cases with fine-grained E. 0.75.
- **Presumptuousness asymmetry (SSA A6).** Ruling: no asymmetry for broad-R SSA (mirror PP). 0.8.
- **R choice inside SSA.** Most Q5d and D3 verdicts flip with R. Ruling: SSA verdicts there are conditionals, not results. 0.9.
- **"SIA blind to fine-tuning" (SSA A5).** True for multiverse-vs-single (SI factor n). False for single-universe comparisons (SIA factor p′/p). Narrow it. 0.85.

---

## 3. Implications for the project: robust vs principle-dependent

Columns: CC (= SSA-narrow ≈ FNC-saturated), SSA-broad (R includes non-E observers), SIA (≈ FNC-linear).

### 3.1 Robust (all count-based rules)

- **R1. G+ vs S0 (single universe).** Factor p′/p (Gp: 1/p_ft). All rules.
- **R2. Mechanism-blindness.** Every count rule's likelihood is a function of (n_E(w), n_R(w)) only. So two hypotheses with the same count profile get identical support, whether teleological or selectional.
  - Formal core of Leslie's disjunction. Strictly stronger than "tie under CC".
  - Note 002 §4's K(obs) result lives in the *prior*. It's orthogonal and survives.
- **R3. Accompanying G** (changes no counts): factor exactly 1. All rules. (C2 has no evidential T5.)
- **R4. D1 position signal (SSA-broad vs SIA).** See §3.2. The x-dependent part of the LR is identical.
- **R5. Harmony likelihood (C5), SSA-broad and SIA.** Random psychophysics cuts the harmonious fraction h: SIA count ×h, SSA fraction ×h.
  - **Fails under CC in big worlds**: ρ_CC = 1[some harmonious center exists] saturates. New caveat to note 002 §2.
- **R6. BB self-undermining.** Within a world, SSA and SIA both spread uniformly over E-centers. So a theory where most E-copies are BBs makes me probably a BB (Carroll). [verified via SSA doc: https://arxiv.org/abs/1702.00850]

### 3.2 T5 and D1–D3

| Item | CC | SSA-broad | SIA | Robust? |
|---|---|---|---|---|
| Gp vs S0 | 1/p_ft | 1/p_ft | 1/p_ft | yes |
| Gp vs M (N universes) | tie | tie (equal fractions) | M wins by N·p_ft (if > 1) | **no**: Leslie tie is SSA/CC-only |
| Gf vs Gp (life-permission) | 1 | ≤ 1 if the extra life is non-E; = fraction ratio | E[n_E\|Gf]/E[n_E\|Gp] ≥ 1 | **no; the sign can flip** |
| Gf vs infinite M | 1 | fractions | ∞ swamps unless Gf infinite | no |
| D1 (optimum vs typical) | no prediction of x for M (all realised) | x-factor prior(x)/g(x) | same x-factor | robust in direction (SSA-broad vs SIA) |
| D2 (abundance vs silence) | weak | hard steps → intelligence rare | life common, filter late | no |
| D3 (earliness) | none | penalises fecund G (we'd be early) | none: late observers are dead centers | no: SSA-broad only |

- D1 derivation [judge algebra]:
  - M: each universe has x ~ prior(x), with n(x) observers. Soft Gf: x ~ g(x), mass near argmax n.
  - LR_SIA(M:Gf | x) = [N_M·prior(x)·n(x)] / [N_Gf·g(x)·n(x)].
  - LR_SSA(M:Gf | x) = [prior(x)n(x)/⟨n⟩_prior] / [g(x)n(x)/⟨n⟩_g].
  - Ratio = n_R(M)/n_R(Gf), independent of x. So what x adds beyond existence is principle-invariant.
  - Strict Gf (g = δ at argmax): refuted by any off-peak x under both.
- Corrections:
  - SIA doc §5a: "M+SIA and Gf both predict near-optimal; D1 weaker" — **wrong**. Observer-weighting prior×n is shared with SSA-broad and predicts *typical*, not *optimal*.
  - Note 001 D1 "typical among life-permitting values, near an edge": this is per-universe weighting prior(x)·1[life(x)]. Under observer-weighting (SSA-broad and SIA) it's prior(x)·n(x). Index it.
- D3: SIA doc correct (follows from (ii)). Also true under CC. So D3 needs broad, time-spanning R. Loeb et al.'s framing is SSA-type. [verified: https://arxiv.org/abs/1606.08448 via SIA doc]
- D2: already flagged principle-dependent in note 001 §5b. Confirmed.
- Net for T5:
  - Robust: existence confirms "something raises P(observers)" and can't split mechanisms (R1–R3).
  - Fecund G: support is **principle-hostage**. SIA: confirmed (unless infinite rivals). SSA-broad: disconfirmed if the extra life is non-E. CC: idle.
  - The SIA doc's "G := reality is observer-fecund, mechanism-neutral" is the strongest SIA-route T5. It's confirmed only under (i)-violating rules, and T6 is untested.

### 3.3 Q5a–Q5c

- **Q5a rarity μ of consciousness-permitting laws.**
  - Single universe, laws drawn by chance: likelihood of existence = μ under **all** rules. Existence is evidence against rarity. Robust.
  - Multiverse with N·μ ≫ 1: CC / SSA → 1 (screened off). SIA ∝ μ (not screened).
  - Necessary/brute laws (no chance): no update under any rule.
  - So note 002 §1 "screened off under SSA, FNC, ADT-average" holds only in the big-multiverse case (§6).
- **Q5b weirdness (narrow laws lower p).** Disfavoured: SIA always; SSA/CC in single-universe models; neutral for SSA/CC in a big multiverse. Harmony horn: R5.
- **Q5c structure.**
  - Robust: BB-dominated theories are self-undermining (R6).
  - SSA-broad: penalises worlds where ordered-E is a small fraction of R. Vastness beyond that: neutral.
  - SIA: rewards vastness iff it adds E-copies. Rewards BB worlds if they hold more ordered-E copies in absolute terms.
  - Note 002 "excess order = evidence about the measure": SSA-robust; under SIA partly explained by count.

### 3.4 Q5d: precise conditions (the novel results)

Setup [judge algebra]: same physical world; consciousness theories differ in which centers exist.
- b = biological E-copies (all theories). o = other non-E conscious centers in R (all theories).
- s = non-biological E-copies (sims/uploads of beings with my evidence). Exist only under substrate-independent functionalism (F).
- d = non-E digital/artificial minds, F only. m = micro-subjects, panpsychism (Π) only.
- Rival: biological naturalism (B): centers b + o.

Panpsychism (SSA doc claim):
- SSA-broad, R ⊇ micro-subjects: LR(Π:B) = (b+o)/(b+o+m). With m ~ 10^80 vs b ~ 10^10: ~10^−70 (illustrative; depends on how micro observer-moments are counted).
- SSA with R = reasoning/reflective subjects: m ∉ R ⇒ LR = 1.
- SIA: LR = 1 unless Π creates extra E-copies. CC: 1.
- Conditions for the SSA result: (1) R is "all subjects of experience" as each theory counts them; (2) Π adds non-E subjects without adding E-copies; (3) SSA applies across metaphysical (non-chancy) hypotheses.
- Verdict: **holds, but only on broad R**, and that R is the one most SSA defenders (Bostrom: reasoners) wouldn't pick. Vacuous on narrow R (the SSA doc says so).
- Prior art: Standish, "Ants are not Conscious" (arXiv 0802.4121; Open J. Phil. 3, 2013) runs this argument against animal consciousness. [verified: https://arxiv.org/abs/0802.4121] Extension to panpsychism: check whether it's in the literature [check].
- Also a mirror-PP for SSA (§2.2). Same presumptuousness charge SIA faces.

Substrate-independent functionalism (SIA doc claim):
- SIA: LR(F:B) = E[b+s]/E[b] (expectation over the physical prior). > 1 iff E[s] > 0.
  - Needs systems that are *functionally like me with my evidence* (e.g. ancestor sims of 2026 humans), not just any digital minds. d doesn't count.
  - Corollary: given F, P(I'm non-biological) = s/(b+s). SIA + F ⇒ simulation-leaning (Shulman via Carlsmith; SIA doc §3.4).
- SSA-broad: LR(F:B) = [(b+s)/(b+s+d+o)] / [b/(b+o)].
  - **> 1 iff s/b > d/o** (derivation: (b+s)(b+o) > b(b+s+d+o) ⟺ so > bd; checked numerically).
  - So SSA favours F only if sim-copies of me outnumber bio copies by more than extra non-E digital minds outnumber the baseline non-E.
  - If R is human-like only (o ≈ 0) and d > 0: SSA disfavours F.
- CC: 1. FNC: ≈ SIA if (b+s)q ≪ 1.
- SSA doc's "SIA ~silent on Q5d": wrong for F (right for Π).
- SSA doc's "F ∧ big digital future → Doomsday pressure": correct under time-spanning broad R (d large). SIA: those future minds are dead centers ⇒ no pressure.
- Verdict: **holds, conditional on E[s] > 0.** It's SIA's PP in metaphysical clothing (the SIA doc admits it). Novelty: the explicit F-vs-B LR and the s/b > d/o sign condition look new [check prior art; simulation-argument literature is closest].

Q5d table:

| Theory vs B | CC | SSA-broad | SSA (R = reasoners) | SIA |
|---|---|---|---|---|
| Panpsychism | 1 | (b+o)/(b+o+m) ≪ 1 | 1 | 1 |
| Substrate-indep. functionalism | 1 | > 1 iff s/b > d/o | > 1 iff s/b > d_r/o_r (reasoners only) | (b+s)/b ≥ 1 |
| Liberal functionalism (more non-E minds, no E-copies) | 1 | < 1 | < 1 if extra minds reason | 1 |
| Narrow psychophysical laws (lower p) | 1 in a big multiverse; p in a single universe | same as CC | same | ∝ p |

- Robust across all rows: nothing. Every Q5d verdict is principle- and R-indexed. That itself is a result for the "map of conditionals".

---

## 4. Merged improved position (for the project)

- Adopt **principle-indexed reporting**. Every T5/Q5 claim: a row per {CC, SSA-broad(R stated), SSA-reasoners, SIA, FNC regime}, plus the ADT reading.
- Headline only R1–R6. Never headline a result that flips across rows.
- Frame the debate with the trilemma (§2.1): three desiderata, each rule drops one. The paper doesn't need to pick; readers can locate themselves.
- Treat D-evidential as underdetermined between two aggregations (§2.3). Name the choice. Don't call either "credence" without qualification.
- Cosmological / infinite hypotheses: no count rule gives verdicts without a measure. Flag it wherever M is infinite.
- Consequences for the candidates:
  - C1-strong (fecund G): principle-hostage. D1 (direction robust) is the best evidence against strict optimisation. D3 counts only under SSA-broad.
  - C1-weak (Gp): confirmed vs S0 robustly; tied with or beaten by M (principle-dependent); mechanism-blind (R2).
  - C2: no evidential support anywhere (R3). Unchanged.
  - C5 (harmony): survives SSA-broad and SIA; dies under CC in big worlds. Add to status.
  - New candidate thesis family for Q5d: "anthropic tests of consciousness theories are R-relative" (SSA) or "simulation-coupled" (SIA). Stand-in: "assess whether this counts as a no-go for Q5d."
- If T5 is re-read as orientation (T3), use D-ADT: total-value agents act as if fecund G is favoured; average/selfish agents don't. Stand-in: "decide whether a decision-relative T5 still counts as T5."

---

## 5. Consolidated Lean targets

Common setup: `W : Finset ι`, `P : ι → ℝ` (P ≥ 0, Σ P = 1), `nE nR : ι → ℕ`, nE ≤ nR, `H : ι → Prop` decidable. post_ρ(H) = Σ_{w∈H} P·ρ / Σ_w P·ρ. Ordered by usefulness × feasibility.

1. **Rules + tilt identity (both directions).** ∀w, nR w > 0 → post_SIA = post_SSA under P′ ∝ P·nR; post_SSA = post_SIA under P″ ∝ P/nR. (SSA 1, SIA L1)
2. **Trilemma.** ¬∃ f : ℕ → ℕ → ℝ with (i) ∃k>1 ∀a≤b, a≥a₀: f(ka)(kb) = f a b; (ii) ∀a≤b,b′: f a b = f a b′; (iii) ∀N≥N₀, StrictMonoOn (fun a => f a N) [0,N]. (New, §2.1)
3. **Scoring theorem.** For a : ι → ℝ≥0, Σ P·a > 0: argmin_c Σ_w P w · a w · (c − 1_H w)² = Σ_{H} P·a / Σ P·a, unique. Instances a = nE (SIA), nE/nR (SSA), 1[nE>0] (CC). (SIA L7)
4. **Count-profile invariance (mechanism-blindness).** If ρ w = f(nE w, nR w) and hypotheses H₁, H₂ induce equal pushforward measures on (nE, nR), then post(H₁)/post(H₂) = prior(H₁)/prior(H₂). Corollaries: Leslie tie (SSA 7); accompanying G factor 1; agreement lemma (SIA L9).
5. **Dead-center invariance / R-dependence.** Adding dead centers to one world fixes post_SIA; ∃ model where post_SSA's order flips. (SIA L2, L3; SSA 6: factor 1/k)
6. **Head-count neutrality / boost.** Equal nE/nR across worlds ⇒ post_SSA = prior; post_SIA odds scale by nR ratio; unbounded (SSA 4, 5).
7. **Q5d sign conditions.** For b,o,s,d,m > 0: ((b+s)/(b+s+d+o))/(b/(b+o)) > 1 ↔ s·o > b·d; (b+o)/(b+o+m) < 1; SIA LR (b+s)/b. (New, §3.4)
8. **IHR factor monotonicity.** (1 − (1−p)^n)/p = Σ_{k<n} (1−p)^k; antitone on (0,1]; = 1 at p = 1; → n as p → 0. CC version with pq. SI = n. (SSA 8)
9. **FNC limits.** (1−(1−q)^{N₁})/(1−(1−q)^{N₂}) → N₁/N₂ as q → 0⁺; → 1 as q → 1 or N → ∞ with q fixed. (SIA L5)
10. **Corrected bounded update (CC).** ρ ∈ {0,1} ⇒ post odds ≤ prior odds / P(ρ=1 | ¬H). General: post odds ≤ prior odds · max_H ρ / (min_{¬H, ρ>0} ρ · P(ρ>0 | ¬H)). (SSA 3, fixed; §6)
11. **D1 position invariance.** LR_SIA(M:Gf | x) / LR_SSA(M:Gf | x) = nR(M)/nR(Gf), independent of x (finite x-grid). (New, §3.2)
12. **Q5a.** Single universe: ρ(μ) = μ for CC, SSA, SIA. Multiverse: ρ_SSA,CC(μ) = 1 − (1−μ)^N → 1; ρ_SIA ∝ Nμ. (SSA 9, SIA L10)
13. **SB package.** Frequencies 1/3 (moments), 1/2 (runs); Elga: P(H1)=P(T1)=P(T2) ⇒ 1/3; Lewis: P(H)=1/2, P(T1)=P(T2) ⇒ P(H|Mon) = 2/3; betting break-evens 1/3, 1/3, 1/2, 1/5 (§1). (SSA 10, SIA L4)
14. **Doomsday cancellation.** P(r|N) = 1[r≤N]/N times SIA weight N ⇒ posterior ∝ P(N)·1[N ≥ r]. (SIA L6)
15. **Normalisability (countable W).** post_SIA defined iff Σ P·nE < ∞. (SIA L8; leaves Finset)

---

## 6. Errors found

SSA advocate:
- Lean 3 as stated is wrong: Σ_{¬H} Pρ ≥ min_{ρ>0} ρ · P(ρ>0, ¬H), not · P(¬H). Missing the P(ρ>0 | ¬H) factor. The existence-only special case is right.
- A2/A6 "SSA can't produce arbitrarily large updates from existence": false for broad R (its own Lean 6; mirror PP).
- A3 "the tilt is the burden": the identity is symmetric (§2.0).
- D1 "SSA reproduces 1/3 by counting bets": needs halfer + EDT/policy reasoning; halfer + CDT gives 1/2.
- "FNC saturation kills PP": not for PP as stated. Fine-grained E ⇒ N·q ≪ 1 ⇒ FNC ≈ SIA.
- A5 "SIA blind to fine-tuning": only for multiverse-vs-single; SIA registers p in single-universe comparisons.
- §5b "SIA ~silent on Q5d": wrong for substrate-independent functionalism.
- Minor: the Q5d panpsychism result has prior art (Standish 2008/2013), so it isn't new as a mechanism.

SIA advocate:
- §5a D1 "M+SIA predicts near-optimal; D1 weaker": wrong; the observer-weighting is shared with SSA-broad, and the x-factor is invariant (§3.2).
- A5 "SIA falls out of plain conditioning": only in the linear regime; FNC drops (iii) when saturated. Overstated, not false for finite cases.
- A1 calibration: symmetric (SSA = average-calibrated). The doc half-concedes; the headline overstates.
- §3.1(a): "SSA's presumptuousness always conflicts with chance" holds only for Adam & Eve-type cases, not Doomsday.
- D8 "Neal gives 1/3 [memory; check]": now verified (above).

Note 001:
- D1: "M + selection predicts typical among life-permitting values (edge)" assumes per-universe weighting. Under SSA-broad / SIA the weighting is prior × n_obs. Index it.
- §3 "Existence-only: M, Gp, Gf tie": CC only. SIA breaks the tie by N·p_ft (M vs Gp) and by fecundity (Gf).
- D3 "being early is evidence against life-maximising, on many measures": SSA-broad only (SIA doc right).

Note 002:
- §1 "screened off by selection ... holds under SSA, FNC, ADT-average": conditions on "I observe anything". Existence itself has likelihood μ in single-universe chance models under every rule. Clashes with note 001 (S0 crushed by p_ft). Screening holds only in a multiverse with N·μ ≫ 1. Same for status.md "bare fact screened off".
- §2 harmony: no principle stated. Holds under SSA-broad and SIA; fails under CC in big worlds (R5).
- §3 "selection by counting predicts minimal structure": the BB point is within-world measure (shared by SSA and SIA). Cross-world SIA counting favours big lawful worlds if they hold more E-copies. Imprecise.
- §4 "teleology and multiverse+selection are the same program": the equal-likelihood assumption holds under CC/SSA. Under SIA a dovetailer multiverse gains a factor ≈ # observer-universes run.

---

## 7. Open for later sessions

- Prior-art check for the trilemma (IHR §7; Arntzenius & Dorr 2017 [check]).
- Toy model in `formal/` for the Q5d table (b, o, s, d, m parameters).
- Ask the user: which R (if SSA) matches "observer" in the source claim (T4 suggests living organisms; that's the broad-R case with the strongest penalties).
- Status/kill-list updates (C5 caveat, Leslie-tie indexing, Q5a correction) belong to the main session, not this doc.
