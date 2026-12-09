# SSA vs SIA: the SSA-side advocate

Debate doc. Adversarial pair + judge (see `CLAUDE.md`, Methods).
Written 2026-12-09, Claude Opus 5.5, as SSA advocate. Has not seen the SIA doc.
Role: the strongest *honest* case for the self-sampling family (SSA, SSSA, reasonable reference classes). Concessions marked **CONCEDE**.
Provenance: `[verified: URL]` = checked this session. `[memory]` = training only. `[check]` = unsure. `[my algebra]` / `[my reading]` = own derivation, needs checking.
Notation follows `notes/lit/formal_anthropics.md` §0: P(w), n_E(w) = number of centers with my evidence E, n_R(w) = reference-class size.

Rules in one line each:
- SSA(R): weight P(w) · n_E(w)/n_R(w). Zero if n_R = 0.
- SSA-narrow (R = E-observers): weight P(w) · 1[n_E(w) > 0]. Same as compartmentalized conditionalization (CC).
- SIA: weight P(w) · n_E(w).
- FNC: weight P(w) · P(∃ center with E | w).

Allies I claim, and how far:
- Halfers in Sleeping Beauty: Lewis 2001; double-halfers Bostrom 2007, Meacham 2008, Cozic, Pust, Briggs (named as double-halfers on Wikipedia). [verified: https://en.wikipedia.org/wiki/Sleeping_Beauty_problem; https://www.fhi.ox.ac.uk/wp-content/uploads/sleeping-beauty-self-location.pdf listing]
- Neal's FNC: ally *only* against SIA in big worlds (saturation kills Presumptuous Philosopher). Not an ally in Sleeping Beauty: I believe Neal gets 1/3 there [memory; abstract says SB "arguably shows" one should accept SIA, verified: https://arxiv.org/abs/math/0608592]. Also anti-typicality, so an opponent on Boltzmann brains.
- Hartle & Srednicki: ally against population-weighting across theories. Opponent on typicality. [verified via lit note]
- Armstrong's ADT: ally in that selfish / average-utilitarian agents act SSA-like. [verified via lit note: https://ar5iv.labs.arxiv.org/html/1110.6437]

---

## 1. Definitional split

Puzzles:
- SB = Sleeping Beauty. Fair coin. Heads: one awakening (Mon). Tails: two (Mon, Tue), memory erased.
- PP = Presumptuous Philosopher. T1: 10^24 observers. T2: 10^36. Equal priors. Same fraction of observers with my evidence. [verified: https://anthropic-principle.com/q=book/chapter_7/]

Candidate meanings of "credence that H, given I exist / am awake":

- **D1. Per-awakening betting rate, payoffs summed.** Each awakening (each observer) gets the same bet; the payouts are added up.
  - SB: 1/3. Tails triggers two settled bets. Break-even at 1/3.
  - PP: T2 at ~10^12 : 1. Each T2 bet is matched by 10^12 bettors.
  - **CONCEDE**: SIA's number is right here. SSA gets the same number too, by counting how many bets get settled. So nothing here is contested.
- **D2. Per-experiment / per-world betting rate.** One bet settled per world (e.g. only the last awakening's bet counts, or a selfish agent who doesn't value copies).
  - SB: 1/2.
  - PP: 1 : 1.
  - Nothing contested here either. Thirders agree, given this payoff structure.
- **D3. Long-run frequency among observer-moments**, over repeated trials drawn at prior frequencies.
  - SB: 1/3 of awakenings are in heads-runs.
  - PP: if T1 and T2 worlds were drawn 50/50 many times, ~1 − 10^-12 of observers are in T2 worlds.
  - **CONCEDE**: SIA's number is correct as a frequency.
  - Caveat: in PP / cosmology there's no actual ensemble. D3 there is a counterfactual frequency over an imagined urn of worlds.
- **D4. Long-run frequency among trials / worlds.**
  - SB: 1/2. PP: 1/2. Not contested.
- **D5. Evidential support for world-hypotheses.** How strongly my total (centered) evidence favours "the world is an H-world" over the rival. Used to compare cosmologies, and G-hypotheses (T5).
  - SB: SSA / halfer: 1/2. Waking was certain under both H. Thirder: 1/3.
  - PP: SSA: 1/2. Fraction of observers with my evidence equal in T1, T2. SIA: 10^12 : 1 for T2.
  - **Contested.** This is where the debate is.
- **D6. Decision-relative quantities (ADT).** No utility-free credence. [verified via lit note, Armstrong]
  - SB: total-utilitarian / physically selfish → acts as 1/3. Average-utilitarian / psychologically selfish → acts as 1/2.
  - PP: selfish → 1:1. Total altruist → accepts trillion-to-one bets.
  - Both numbers come out "correct", relative to values. Contested only if one insists D6 *is* D5.
- **D7. Objective chance of heads.** 1/2. Uncontested. Listed because "probability" sometimes slides into this.
- **D8. Credence after learning "today is Monday"** (sub-case of D5, centered update).
  - Thirder: 1/2. Lewis halfer: 2/3 (a known cost). Double-halfer (Bostrom 2007 hybrid; Meacham; Cozic): 1/2. [verified: https://en.wikipedia.org/wiki/Sleeping_Beauty_problem]
  - So a halfer can match the thirder's D8 answer, at the price of non-standard conditionalization on centered information (see §3).

Table:

| Def | SB (P heads) | PP (T2 : T1) | Contested? |
|---|---|---|---|
| D1 per-awakening bets summed | 1/3 | 10^12 : 1 | no; SIA number, SSA reproduces by counting bets |
| D2 per-world bet | 1/2 | 1 : 1 | no |
| D3 freq. among observer-moments | 1/3 | ~10^12 : 1 | no as frequency; yes if read as D5 |
| D4 freq. among worlds | 1/2 | 1 : 1 | no |
| D5 evidential support for world-H | SSA 1/2 / SIA 1/3 | SSA 1 : 1 / SIA 10^12 : 1 | **yes** |
| D6 ADT | 1/2 or 1/3 by utility | 1:1 or 10^12:1 by utility | no, given utility |
| D7 chance | 1/2 | n/a | no |
| D8 after "Monday" | thirder & double-halfer 1/2; Lewis 2/3 | n/a | yes, inside the halfer camp |

What survives the split (the substantive core):
- **S1 (head-count).** Two world-hypotheses with the same *fraction* n_E/n_R but different *sizes* n_R. Does larger n_R raise D5 support? SIA: yes, linearly. SSA: no.
  - Covers SB, PP, Incubator, infinite-vs-finite universes.
- **S2 (typicality penalty).** Same n_E, larger n_R (more reference-class members unlike me). Does that *lower* D5 support? SSA(broad R): yes. SIA: no (cancels). SSA-narrow: no.
  - Covers Doomsday, Boltzmann brains, fecundity-G, panpsychism-type cases (§5).
- **S3 (is D5 = D3?).** The thirder / SIA position just *is* the claim that evidential support equals frequency among observer-moments in a prior-weighted ensemble. The SSA position denies this for one-shot worlds.
- Identity that frames S1 [my algebra, using IHR's factor framework, verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]:
  - SIA weight = P(w) · n_E(w) = [P(w) · n_R(w)] · [n_E(w)/n_R(w)].
  - So SIA = SSA run on a prior tilted by population n_R.
  - So S1 = "should existence tilt the prior toward populous worlds?" S2 = "is typicality evidence?"
- Which definition matters for us: **D5.** T5 asks whether our existence is *evidence* for G. Q5 asks what the fact *tells us*. Neither is about bets or about frequencies in imagined ensembles. D1/D2/D6 answers then follow from D5 plus payoff structure.

---

## 2. Positive case for SSA on the core (D5, S1, S2)

**A1. No update on foreseen, certain evidence.**
- Lewis 2001 [verified gist: Wikipedia SB page]: Beauty learns nothing on waking she didn't already know on Sunday. So she stays at 1/2.
- General form: if every hypothesis guarantees that some observer-moment in my situation exists, then "this one exists" can't discriminate *by count*.
- SSA likelihood = P(a randomly sampled R-member has E | w). SB: = 1 under both H (R = Beauty's awakenings in that world; all have E).
- Thirder reply: centered evidence "I'm awake *now*" has likelihood ∝ number of awakenings. That reply just restates S3, it doesn't argue for it.

**A2. SSA likelihoods are genuine probabilities. SIA's aren't.**
- ρ_SS(w) ∈ [0,1]: the chance that a sample from R(w) has E. Ordinary Bayes.
- ρ_SI(w) = n_E(w): unbounded. To normalise it, SIA needs a sample space of *possible* observers ("reason as if randomly selected from all possible observers"). [verified gist: https://en.wikipedia.org/wiki/Self-indication_assumption]
- What fixes the space of possible observers, and its measure? No physical sampling process. Possibilia metaphysics enters epistemology.
- Consequence: SIA permits arbitrarily large (even infinite) updates from a fact that is a priori certain for any reasoner, that I exist. SSA can't do this. [my reading]
- Bounded-update lemma (§6): under SSA, existence-type evidence alone can never move odds by more than 1/ρ_SS(¬H).

**A3. SIA = SSA + population-tilted prior. The tilt is the burden.**
- From the identity in §1, the disagreement isn't "sampling vs no sampling". Both sample within a world.
- SIA adds a prior multiplier n_R(w). Priors over worlds should come from physics, simplicity, symmetry. "How many seats the world has" isn't one of those.
- Bostrom: SIA is a "raw bias towards populous worlds that is very hard to justify". [verified: https://anthropic-principle.com/q=book/chapter_7/]

**A4. Big-world science needs fractions (Bostrom 2002, J Phil 99(12): 607–623).** [verified: https://anthropic-principle.com/preprints/cos/big ; https://philsci-archive.pitt.edu/1625]
- Problem: in a big world every observation is made somewhere (freak observers). So P(observation made | T) = 1 for all big T.
- CMB example: T1 = 2.7 K vs T2 = 3.1 K. Only fractions discriminate: under T1 a larger fraction of observers see 2.7 K. [verified: same]
- Kills pure "data exist somewhere" rules (FNC/CC in the saturated regime; Hartle–Srednicki without ξ).
- **CONCEDE**: SIA also samples uniformly within worlds, so A4 doesn't favour SSA over SIA directly. It favours the self-sampling family over FNC/CC.
- But: when both rivals are infinite, SIA's n_E ratios are ∞/∞. Any regularised SIA (per volume, per measure) compares *densities* of E-observers, which in effect brings back fraction-style SSA reasoning. SIA's distinctive head-count does work only when finite and infinite (or small and large) worlds are compared. That's exactly where it gives PP verdicts. [my reading; check against Arntzenius & Dorr 2017]

**A5. SSA registers fine-tuning. SIA is blind to it.** (IHR 2022) [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Toy: n universes, p = P(life per universe).
- SS factor for multiverse: [1 − (1−p)^n]/p. Grows as p shrinks; = 1 if p = 1.
- SI factor: n, whatever p is. IHR: SI's support is "not really a fine-tuning argument".
- Physicists and philosophers treat the *degree* of fine-tuning as evidentially relevant. SSA tracks it. SIA tracks only head count.

**A6. No armchair cosmology.**
- PP: SIA settles a physics question at 10^12 : 1 with no data. Same for infinite universes: SIA gives probability 1 to infinite over finite "leaning back in your armchair". [verified: https://anthropic-principle.com/q=book/chapter_7/]
- SSA does have presumptuous cases of its own (Doomsday, §3). Asymmetry: SSA's shift is bounded by the likelihood ratio of fractions, which is set by the structure of the hypotheses. SIA's is unbounded and grows with size alone.

**A7. Nothing practical is lost.**
- All correct uses of 1/3 are D1/D3. SSA reproduces them by counting settled bets and frequencies.
- ADT: selfish / average agents act SSA-like. [verified via lit note]
- Halfer + EDT gives matching bets (Briggs 2010). [memory]
- **CONCEDE**: Hitchcock's Dutch book against halfers [verified existence: Wikipedia SB]. Conitzer argues halfers stay vulnerable even with EDT [verified: same]. Live issue, not settled.

**A8. Working science uses SSA-type typicality.**
- Carter 1983 hard steps; Snyder-Beattie et al. 2021 baseline (condition on "an observer lineage exists here"; planet count doesn't weight hypotheses). [verified via `notes/lit/observers_physics_evolution.md` §1.5]
- Garriga–Vilenkin mediocrity; Hanson et al. grabby aliens (SSA-style birth-rank). [verified via lit notes]
- Snyder-Beattie et al.: under SIA the posterior moves to fast rates that reliably produce intelligence. [verified: same] That's in tension with Fermi silence unless one adds a filter ahead (§4).
- **CONCEDE**: most practical typicality is *within* a theory, which SIA shares. The cross-theory cases (hard steps) are where they differ, and those are also the cases most open to dispute.

**A9. Reflection / foreseeability.** [memory; check sources, e.g. Weintraub 2004 [check]]
- Thirder Beauty, on Sunday, knows for certain she'll move to 1/3 with no new information about the coin. That's a predictable shift, in tension with van Fraassen's reflection.
- Thirder reply: reflection fails under memory loss / centered info. Partly fair. Rate this argument medium.

---

## 3. Strongest objections to SSA, best replies

Ratings: strong / medium / weak = how good the reply is.

**O1. Doomsday.** Birth rank r; SSA gives P(r | N) = 1/N → shift toward small N. [verified via lit note]
- R1: Bite the bullet partly. It's a real likelihood ratio, but it gets combined with empirical priors on risks. Leslie's position. [memory]
- R2: SSSA with relativised reference classes. Bostrom: the Doomsday reasoning "relies on the implicit premiss" that only one kind of information changes; so arguments relying on it are "inconclusive", and "we are therefore free to reject DA". [verified: https://anthropic-principle.com/q=book/chapter_10/]
- R3: SIA has its own doom: Grace's "filter is ahead". [verified via lit note] So doom is no unique cost.
- Rating: **medium-weak.** R2 buys freedom by making R a free parameter (see O2). Plain SSA with a broad R implies Doomsday.

**O2. Reference-class arbitrariness.**
- Verdicts vary with R. Bostrom leaves R partly free. [verified via lit note]
- R1: For many questions, verdicts are robust across reasonable R (e.g. A4's CMB case, any R with physics-generic observers).
- R2: Principled options: R = observers who can do this kind of reasoning; or Garriga–Vilenkin's "same information content" class. [verified via lit note]
- R3: SIA isn't fully free of this either. It still needs to say what counts as "a center with E" and needs a measure over possible observers.
- **CONCEDE**: SIA's R-independence (once R ⊇ E-observers) is a genuine theoretical advantage. This is SSA's biggest structural cost. Rating: **weak-medium.**

**O3. Adam & Eve, Lazy Adam, UN++, Quantum Joe.** Apparent psychokinesis / foresight. [verified: https://anthropic-principle.com/q=book/chapter_9/]
- R1: Bostrom: careful analysis lets SSA "wiggle its way out of the worst" implications. Lazy Adam: "SSA implies no such thing". [verified: same]
- **CONCEDE**: Bostrom himself calls the residue "deeply counterintuitive", "sufficiently repugnant to motivate going beyond SSA". [verified: same]
- R2: SSSA with context-dependent R avoids them; the universal reference class causes them. Bostrom: "I am not claiming that this reason is conclusive". [verified: chapter_10]
- Rating: **weak** for plain SSA. **Medium** for SSSA, at the cost of O2.

**O4. Lewis's 2/3 on Monday.**
- R: double-halfing (Bostrom 2007 hybrid; Meacham; Cozic's imaging rule). [verified: Wikipedia SB; FHI PDF]
- Cost: non-standard update on centered propositions. Titelbaum-style variants give double-halfers embarrassing results; disputed (Pust 2023 vs Ackermans 2025). [verified: https://philsci-archive.pitt.edu/24995]
- Rating: **medium.** Update dynamics for de se belief are unsettled for everyone (SEP self-locating beliefs; lit note §7).

**O5. Dead centers (IHR).** SSA verdicts depend on observers outside one's evidence (aliens, BBs, far future). [verified via lit note]
- R: That's typicality. It's the same feature that lets SSA reject BB theories (A4, §5c). A rule blind to non-E observers can't do that.
- **CONCEDE**: it makes SSA verdicts hostage to beliefs about distant populations. Rating: **medium.**

**O6. Infinite worlds hurt SSA too.** Fractions n_E/n_R are ∞/∞.
- R: Needs a measure, yes. But the outputs are bounded in [0,1] and stay well-defined under limits of frequencies. SIA additionally needs to compare infinities *across* worlds.
- **CONCEDE**: SSA doesn't solve the cosmological measure problem. It only fails less badly. Rating: **medium.**

**O7. "SSA makes you certain you aren't in a big world"?** Mirror of PP.
- Only if bigger worlds add non-E observers (S2). Pure size with equal fractions: SSA is neutral. Rating: **strong** as a reply to the symmetry charge.

**O8. Thirders are the majority of published SB positions.** [verified via lit note]
- R: majority ≠ correct; and much thirder support rests on D1/D3 intuitions that the split absorbs.
- Rating: **medium.** Honest note: the split helps only if the reader accepts that D5 ≠ D3 (S3).

---

## 4. Strongest objections to SIA

- **PP.** 10^12 : 1 from the armchair. Bostrom: absurd. [verified: chapter_7]
  - SIA replies (expected): bite the bullet (Olum; Adelstein 2024 "alternatives ... are doomed"). [verified via lit note]
- **Infinite universes.** Probability 1 to infinite over any finite world, before any data. [verified: chapter_7] Within infinite worlds n_E = ∞ → ratios undefined without a measure. [verified: IHR]
- **Incubator.** Near-certainty of heads despite a 1/1000 prior. [verified: chapter_7]
- **Fine-tuning blindness.** SI factor n, independent of p (A5). SIA can't say *why* fine-tuning matters. [verified: IHR]
- **Possible-observer metaphysics.** "Random sample from all possible observers": which possibilia, which measure? (A2)
- **SIA doomsday.** Grace 2010: SIA favours a late Great Filter. [verified via lit note] Combined with Snyder-Beattie (SIA → fast rates → intelligence common), SIA + Fermi silence pushes hard toward extinction ahead. Disputed (simulation reversal). [verified via lit note]
- **Boltzmann brains / simulations.** SIA favours whichever theory has the most E-copies, whether they're BBs or simulations. If a BB-rich theory has more ordered-E BBs than ordinary observers, SIA favours it *and* then says I'm probably a BB → cognitive instability (Carroll 2017). [Carroll verified: https://arxiv.org/abs/1702.00850; SIA application = my reading]
  - SSA(broad R) instead penalises BB-dominated theories, because most R-members there have disordered experience.
- **Reflection** (A9).
- **Fecundity bias as a prior in disguise.** SIA makes "the world is maximally populous" a near-default for every question. E.g. any G-rich gets confirmed in proportion to headcount, with no specific fit to the evidence (lit note §3). That makes SIA-T5 near-trivial (Q3's non-triviality requirement).

---

## 5. Implications for the project, under SSA

### 5a. T5: is our existence evidence for a life-favouring / fecund G?

Hypotheses as in note 001: S0 single indifferent universe (life chance p ≪ 1), M multiverse, Gp (life-permission guaranteed), Gf (fecundity: abundant life).

- G+ / Gp vs S0: confirmed, factor ≈ 1/p (Gp) or p'/p (G+). Same under SSA, SIA, CC in a single universe (lit note §9). Robust.
- Gp vs M: **tie** under SSA (both give P(n_R > 0) ≈ 1; equal typicality). Leslie's disjunction, exact. [note 001 §3]
  - So existence alone can't favour G over selection. T5 is true but non-discriminating.
- Gf vs Gp: **no boost for abundance** under SSA (S1).
  - Penalty if Gf's extra life is mostly unlike us (S2): we'd be atypical.
  - With a T4-inspired R = "living organisms", a fecund G filling the cosmos with microbes makes reflective observers a tiny fraction of R → strong penalty. [my reading] R-dependent, see O2.
- Empirical typicality data under SSA lean against Gf: [verified via `observers_physics_evolution.md`]
  - Hard steps (SSA baseline): intelligence is rare per planet. Snyder-Beattie: ≥99% posterior on <1% success in 3–4-step models.
  - Earliness (Loeb et al. 2016): most habitable time lies in the far future around red dwarfs → we're early. A life-maximising cosmos makes our earliness atypical.
  - Fermi silence.
- Net under SSA:
  - "Our existence confirms *that something guarantees life-permission*": yes, but tied with the multiverse.
  - "Our existence confirms a *fecund*, life-energy G": no. Mildly to strongly disconfirmed, depending on R and on the timing data.
  - C1-strong (note 001) is disfavoured. Gp is idle. C2 (constitutive) is untouched: it's not an evidential claim.
- Stand-in: "Comparison with SIA verdict on Gf (SIA would favour Gf by E[n_E] ratio, unless swamped by infinite M)."

### 5b. Q5: what does the fact that the universe permits consciousness tell us?

- **Q5a rarity of consciousness-permitting laws (fraction f).**
  - Within a multiverse with Nf ≫ 1: SSA likelihood ≈ independent of f. Our existence says ~nothing about f. Selection screens it off. [my algebra; lemma in §6]
  - Across hypotheses: small f lowers single-universe hypotheses (factor f) relative to M or Gp. So "f is small" (from physics) + existence → favours M ∨ Gp.
  - Evidence *about* f has to come from physics (counterfactual variation of constants), not from anthropics.
  - Typicality adds one thing: we should sit at a typical point *within* the permitting region, weighted by observer fraction. That gives the "optimum vs edge" test (note 001 D1).
- **Q5b is consciousness "weird" (needs special laws)?**
  - Existence alone can't tell "needs special psychophysical laws" from "needs only complex information processing". Both predict E with probability 1 given selection.
  - Possible test: do the known fine-tuning margins exceed what's already needed for stars, chemistry, complexity? Standard fine-tuning arguments are about chemistry and structure. If they fully account for the margins, there's no anthropic residue pointing to special consciousness laws. [my reading; check against `fine_tuning_and_god.md`]
  - SSA verdict: no anthropic evidence for weirdness beyond complexity needs. SIA: also none, and blind to margins (A5).
- **Q5c much vs little structure?**
  - SSA(broad R) favours worlds where observers come from lawful, low-entropy histories over minimal-structure fluctuation worlds. In the latter, observers with long, coherent, ordered memories are a vanishing fraction of R (BB argument). Our orderly experience is typical only in "much structure" worlds.
  - Excess structure (cosmic size beyond what's needed for typical observers to be orderly) is **neutral** under SSA. Under SIA it's favoured only if it hosts more E-observers.
  - So SSA predicts "enough structure to make orderly observers typical", not vastness. Observed vastness needs a non-anthropic explanation (simple laws, inflation). [my reading]
  - Caveat: in infinite cosmologies this rests on a measure (BB measure literature, lit note §5.1).
- **Q5d which theories of consciousness are favoured?** SSA has teeth here; SIA mostly doesn't.
  - Mechanism (S2): theories that put many experiencers in R who aren't like us make our observer-moment atypical.
  - **Panpsychism** with R = all subjects: R dominated by micro-subjects → being a reflective human moment is astronomically atypical → strong disconfirmation. [my reading]
    - Escape: restrict R to reflective / anthropically reasoning subjects. But then the test is vacuous. That's O2 in its sharpest form.
  - **Functionalism** + expected vast future digital minds in R → we're very early / atypical → Doomsday-style pressure on (functionalism ∧ big digital future). SSA disconfirms the conjunction, not functionalism alone. [my reading]
  - **Biological naturalism** keeps R small, human-like → least typicality pressure. Weakly favoured by SSA *relative* to the broad theories, conditional on broad-R SSA. [my reading]
  - **Psychophysical-law dualism**: neutral unless it changes who's in R.
  - SIA: weight ∝ n_E. Theories differing only in non-E experiencers get equal weight → SIA is ~silent on Q5d.
  - Honest flag: all Q5d results are R-dependent. They're conditionals, not verdicts. Good candidates for the "map of conditionals" (problem.md "solved" item 3).
  - Check: is the "why am I a human, not an ant?" argument in the literature? [check]

---

## 6. Claims to formalise in Lean

Finite worlds, rational weights. Each one is elementary. They state exactly what the debate is about.

1. **SIA = SSA ∘ tilt.** For every R ⊇ E-centers with n_R > 0: SIA posterior = SSA(R) posterior under prior P'(w) ∝ P(w) · n_R(w).
2. **SSA-narrow = CC.** With R = E-centers, SSA weight = P(w) · 1[n_E(w) > 0].
3. **Bounded update.** Under SSA, posterior odds H:¬H ≤ prior odds × max_{w∈H} ρ_SS(w) / min_{w∈¬H, ρ>0} ρ_SS(w). In particular, existence-only evidence (ρ ∈ {0,1}) moves odds by at most 1/P(n_R>0 | ¬H).
4. **SIA unbounded.** For any K, there exist two finite worlds with equal fractions where SIA's odds shift exceeds K.
5. **Head-count neutrality (S1).** If n_E/n_R is equal across w ∈ H ∪ ¬H, SSA posterior = prior (PP, SB at D5).
6. **Typicality penalty (S2).** If G multiplies n_R by k and leaves n_E fixed, the SSA likelihood ratio = 1/k. (Fecundity, panpsychism, Doomsday.)
7. **Leslie tie.** If P(n_R > 0 | M) = P(n_R > 0 | Gp) = 1 and the fractions are equal, then SSA odds M:Gp = prior odds.
8. **Fine-tuning sensitivity (IHR).** SS factor [1 − (1−p)^n]/p is decreasing in p, → 1 as p → 1. SI factor = n, constant in p.
9. **Screening-off of f.** In M with N universes, the SSA likelihood of E → constant (indep. of f) as Nf → ∞.
10. **SB definitional theorem.** One finite model, two measures: frequency of heads among awakenings = 1/3; among trials = 1/2. Both proved. Which one is "credence" isn't a theorem; flag it as the S3 assumption.
11. **BB discrimination.** For worlds W_ord, W_BB with equal n_E, SSA ratio = n_R(W_BB)/n_R(W_ord). SIA ratio = 1. (With n_E larger in W_BB: SIA favours W_BB.)

---

## Open for the judge

- Is S3 (D5 = D3 or not) an argument-settled question, or a primitive choice? If primitive, the paper should give T5/Q5 verdicts as conditionals on it.
- Does SSSA + relativised R escape O1/O3 only by making R free (O2)? If yes, is "R free, but verdicts robust over a stated range of R" a defensible position?
- Is A4's infinite-world point (regularised SIA ≈ SSA densities) right? Check Arntzenius & Dorr 2017.
- Q5d panpsychism result: the most novel claim here. Needs a toy model in `formal/`, and a check for prior literature.
