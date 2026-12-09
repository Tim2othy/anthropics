# 002: What follows from the universe having to permit consciousness (Q5)

Status: draft, session 1 (2026-12-09). Claude Opus 5.5.
Builds on note 001 and on `lit/fine_tuning_and_god.md` (life-target dilemma).
Prior-art check pending: `lit/consciousness_and_anthropics.md` (agent running). Originality claims are provisional until it's back.

## Summary

- **Q5a (rarity of consciousness-permitting laws).** The bare fact is screened off by selection: it has probability 1 under every hypothesis about the rarity. Only physics counterfactuals and *where* our constants sit in the window carry information. SIA is the exception: it favours "consciousness-permitting laws are common."
- **Q5b ("is consciousness weird?").** A dilemma.
  - Functionalism / physicalism: fine-tuning for consciousness = fine-tuning for complex information processing. Not weird.
  - Contingent psychophysical laws: then *harmony* (experience fits function) is a datum selection can't explain, and our evidence favours harmony-guaranteeing hypotheses.
- **Q5c (much or little structure).** Selection by counting predicts *minimal* structure (Boltzmann-brain-like observers). We see vast lawful order. So the order is evidence about the *measure over worlds* (simplicity-weighted), not about what consciousness needs.
- **Bridge result (main idea of this note).**
  - Under a description-length prior, the evidence that fine-tuning gives a life-directed G over indifference is ≈ log₂(1/p_ft) − K(observer-predicate) bits.
  - So T5's evidential strength depends on **how algorithmically simple "observer / consciousness" is**.
  - Counterintuitive: the "weirder" (more complex, more gerrymandered) consciousness is, the *less* fine-tuning supports a life-directed G.
- At the algorithmic level, "teleological law" and "multiverse + selection" pay the same cost K(observer-predicate). That's a formal reason Leslie's disjunction won't split on existence data alone.

## 1. Q5a: rarity

> **CORRECTION (judge, `debates/ssa_vs_sia/verdict.md` §6):** the "probability 1 under every μ" claim below is wrong as stated. In a *single-universe chance model*, our existence has likelihood μ under every rule (dead worlds have no observers), so existence *does* favour larger μ, by a factor μ/μ′. This is consistent with note 001's S0 result.
> - Screening off holds only in a multiverse with N·μ ≫ 1 (under SSA / FNC).
> - Corrected Q5a: single universe → existence confirms "consciousness-permitting laws are not too rare," under every rule. Big multiverse → screened off, except under SIA.

- Let μ = the measure of consciousness-permitting law-sets in the space of possible laws.
- For any hypothesis about μ: P(I observe C-permitting laws | μ, I observe anything) = 1.
  - So the bare fact gives a likelihood ratio of 1 for any μ vs μ′.
  - This holds under SSA, FNC, and ADT-average.
- SIA exception:
  - If law-space is realised as a multiverse, larger μ ⇒ more observers ⇒ SIA boost proportional to μ.
  - SIA says "consciousness is easy across law-space."
  - Same parameter-hostage problem as note 001 §3.
- What *does* carry information:
  - Physics counterfactuals: small parameter shifts destroy chemistry or stars. This is non-anthropic information about how fragile complexity is *within our law-form*.
  - Position in the window (D1 of note 001): edge vs centre tells us about the shape of μ near us.
  - Alternative law-forms that also allow complexity weaken "only one set of laws allows it" [check: Harnik–Kribs–Perez 2006 weakless universe; Adams 2019].
- Answer to the user's "only one set of laws apparently allows it":
  - Overstated. "Fragile within our law-form" ≠ "unique."
  - Even if true, it would be information about complexity's requirements, not directly about consciousness. See Q5b.

## 2. Q5b: the harmony dilemma

Separate two requirements:
- (i) **Physical:** laws allow stable complex information processing (chemistry, stars, long-lived planets).
- (ii) **Psychophysical:** whatever links physical states to experience.

All fine-tuning data concern (i).

Horn 1. Functionalism / type-physicalism:
- (ii) is automatic given (i).
- Consciousness isn't "weird" in any extra way anthropics can detect.
- Q5 reduces to the life/complexity questions of note 001.

Horn 2. Contingent psychophysical laws (Chalmers-style naturalistic dualism):
- Selection acts on (i) only. Physical-functional beings exist and report regardless of (ii).
- Zombies, or beings with inverted or disharmonious experience, would still produce the same "observer" behaviour.
- **But** my evidence E includes harmonious experience: pain feels bad, and it goes with avoidance.
  - P(E | random psychophysical law) is low.
  - P(E | harmony guaranteed) is high.
- So E confirms harmony-guaranteeing hypotheses:
  - (a) physicalism / functionalism, where harmony is built in. That is the escape back to horn 1.
  - (b) a harmony-directed principle: design, axiarchy, or a G.
- [check] This is close to Cutter & Crummett's "psychophysical harmony" argument for theism. Their framing assumes physicalism is already rejected. The new bit here may be the explicit SSA/SIA framing and the observation that selection is idle on (ii). Await the lit note.

Result:
- "Consciousness is weird" in the anthropically relevant sense iff physicalism / functionalism is false.
- If it is weird, there's a datum (harmony) that selection *can't* explain. That's the one place in Q5 where a G-like principle could get evidential support selection can't undercut.
- Link to T5: a "harmony G" fits T2 (it needn't be personal) and T3 (experience itself is the evidence). T4 needs a story about why harmony tracks *living* function.

## 3. Q5c: much or little structure

- Pure selection, with a counting measure over observer-containing configurations:
  - The typical such configuration is minimal: a local fluctuation just big enough for one observer-moment (Boltzmann brain).
  - Prediction: little structure beyond the observer.
- Observation: a vast, uniform, lawful cosmos with simple laws. Far more order than any single observer-moment needs.
- So the excess order is **not** explained by selection. It's evidence about the measure over worlds or observer-moments:
  - simplicity-weighted measures (Solomonoff / Schmidhuber / Müller): lawful worlds have short descriptions and contain many observers;
  - or a dynamical posit (low-entropy past hypothesis) that does the same job.
- Partial anthropic contribution: observers who can trust induction need *some* lawfulness (cognitive-instability arguments; Carroll 2017). That gives local lawfulness, not 10^80 particles of uniform order.
- Answer to "much or little structure":
  - Consciousness requires little. The world has much.
  - The gap is information about the prior, not about consciousness.
- **Leibniz's criterion** (Discourse on Metaphysics §6: God chose the world "the simplest in hypotheses and the richest in phenomena") [memory; check wording]:
  - Formal reading: weight(w) ∝ 2^(−K(laws_w)) × n_obs(w), i.e. simplicity prior × SIA.
  - If no one has made this identification, it's a neat framing device for a T6-flavoured "G = the measure": non-personal, selecting simple laws rich in observers.
  - [check prior art: Schmidhuber 1997? Tegmark?]

## 4. Bridge: the life-target dilemma, made quantitative

From `lit/fine_tuning_and_god.md`:
- A G is confirmed by fine-tuning only if it raises P(life-permitting).
- To do that it must single out the life region. Either it aims (mind-like, strains T2), or it's a brute law whose prior shrinks to match (Donahue's "specific demon").

Make it quantitative with a description-length prior P(hypothesis) ∝ 2^(−K):
- Indifferent law-generation, with our constants specified directly:
  - Cost ≈ K(law-form) + log₂(1/p_ft) bits. The constants are "random digits" inside a window of measure p_ft.
- Life-directed G ("the first or some law-set in the form whose physics yields observers"):
  - Cost ≈ K(law-form) + K(observer-predicate) + c.
- Bayes factor G : indifference ≈ 2^(log₂(1/p_ft) − K(obs) − c), assuming both predict our data equally well inside the window.
- So:
  - If K(obs) ≪ log₂(1/p_ft), fine-tuning strongly favours "life-directedness."
  - If K(obs) ≳ log₂(1/p_ft), the specific-demon objection wins: no net support.
- A multiverse that runs all law-sets (a dovetailer) plus self-location pays the *same* K(obs) to locate an observer-containing universe.
  - At this level teleology and selection are the same program, differing only in whether unselected universes are "run."
  - Formal reason Leslie's disjunction can't be split on existence data.
- Implication for Q5b, the counterintuitive one:
  - If consciousness is "weird" (needs a long, gerrymandered predicate to pick out), K(obs) is large, and the case for a life-directed G gets **weaker**.
  - If observerhood is natural or simple (e.g. "self-maintaining, self-modelling system"), the case gets **stronger**.
  - The intuition "consciousness is weird, therefore something God-like" may run backwards.
- Numbers, very rough [check]:
  - Λ fine-tuning ~10^−120 ⇒ ~400 bits. Other constants add some tens of bits each.
  - K(obs) relative to microphysics is unknown. Plausibly hundreds to thousands of bits. **Open quantitative question, crisp enough to work on.**
- Caveats:
  - K is machine-relative up to a constant. Fine for big gaps, not for close calls.
  - Assumes normalisable measure over constants (McGrew–Vestrup objection: the description-length prior is one answer to it).
  - "Life-directed G" here is a formal law, not a mind. Whether that satisfies T2 *and* T6 is a separate question (W7).

## 5. Consequences for the candidates

- C1 (fecundity/teleology): evidential strength = log₂(1/p_ft) − K(obs). It lives or dies on K(obs).
- C2 (coupling): accompanying, not raising P(life). It gets no evidential support from fine-tuning under any rule (fine-tuning lit note, finding 2). Consistent with note 001: C2 is constitutive only.
- New candidate **C5, harmony G**:
  - Only live if physicalism / functionalism is false.
  - Evidence: psychophysical harmony, which selection can't explain.
  - Needs development.
- New framing for T6: **G = the measure** (Leibniz-style simplicity × richness).
  - Non-personal; selects simple observer-rich worlds.
  - Whether that deserves "God" goes to W7.

## 5b. Prior-art check (from `lit/consciousness_and_anthropics.md`, same session)

- §2 harmony:
  - Cutter & Crummett, Oxford Studies in Phil. of Religion 11 (2025) is the main prior art.
  - Saad (Synthese 2022) uses harmony to argue for panpsychism. Gómez-Torrente (Elenchos 2025) gives a selection explanation via an *epistemic* reference class, covering perceptual/volitional harmony only.
  - Not new: "harmony is a datum." New-ish: the SSA/SIA framing, and the three-way reference-class split below.
- **Gap G1/G2 (ours to fill):** split the reference class three ways:
  - (r1) physical cognisers;
  - (r2) any conscious subject;
  - (r3) epistemically reliable conscious subjects.
  - Under epiphenomenal-ish contingent psychophysical laws, selection is idle under r1, fails under r2, and works only for *epistemic* harmony under r3.
  - Pleasure/pain (valence) harmony is untouched by selection under every class. That's the residue a C5 harmony-G would need. Next note should do this properly.
- §3 Leibniz:
  - **Gap G4: no one has derived Leibniz's criterion as simplicity prior × SIA.** Lane 2006 (Leibniz vs multiverse) is the closest.
  - Standish predicts *minimal* worlds under a simplicity measure. Reconciling that with the observed vast order is also unaddressed (gap G10). This is directly our Q5c.
  - Collins: universe tuned for *discoverability* beyond life needs. Relevant to excess order.
- §4 K-bridge: no direct prior art found. Donahue's "specific demon" is the informal ancestor. Treat as plausibly new, pending a deeper check of the UDASSA / Hutter literature.
- Li & Saad (Phil Studies 2022): panpsychism breaks the observer-selection half of ensemble explanations. That's prior art for the SSA advocate's Q5d claim.
- **G3:** no paper asks whether SIA confirms liberal theories of consciousness. Lit agent's reading: under SIA the reference-class size cancels, so only my-evidence subjects matter. Compare the SIA advocate's opposite claim; the judge is checking.

## 6. Next

- Prior-art check of §2 (Cutter–Crummett), §3 (Leibniz × Solomonoff × SIA), §4 (K(obs) bridge; Donahue; anything in algorithmic-probability anthropics).
- Formalise §4 cleanly: define the hypothesis class, prove the Bayes factor up to O(1). Lean target, possibly with an abstract `K`.
- Estimate K(obs): what's the shortest physical characterisation of "observer"? (Autopoiesis + self-model? FEP?) Links W5.
- Ask the user: does "consciousness is weird" in their sense mean horn 2 (non-physical), or "needs a narrow physical setup" (horn 1, complexity)?
