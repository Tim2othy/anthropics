# SSA vs SIA debate: SIA-side advocate

Adversarial doc. Advocate for the Self-Indication family (SIA, thirders).
Written 2026-12-09, Claude Opus 5.5, advocate agent. Not seen the SSA doc.
Judge: compare with `ssa_advocate.md`, merge into a judged version.
Labels: T1–T6, Q1–Q5 from `docs/problem.md`; C1–C4 and D1–D3 (discriminators) from `notes/original/001_anthropic_fork.md`.
Notation as `notes/lit/formal_anthropics.md` §0: P(w) prior, N_E(w) = # live centers (centers with my total evidence E), N_R(w) = # centers in reference class R.
Provenance: `[verified: URL]` = checked this session; `[memory]`; `[check]`; `[my reading]` = my own inference, no source.

Allies claimed, explicitly:
- FNC (Neal 2006): agrees with SIA whenever observers-with-E are rare (linear regime). Disagrees once saturated. Ally on SB and on most of the argument, not on infinite cases.
- ADT (Armstrong) with total-utilitarian or physically-selfish preferences: SIA-like decisions. Ally only on the decision-relative definition (D7 below).
- PSLI (Azhar, Guth & Namjoo 2026): SIA-shaped weighting by observer-instants in one's subjective state. Ally from cosmology practice.

---

## 1. Definitional split first

Setups:
- SB = Sleeping Beauty. Fair coin. Heads → woken Mon. Tails → woken Mon + Tue, memory erased. Question: P(heads) on waking.
- PP = Presumptuous Philosopher. T1: 10^24 observers. T2: 10^36. Equal priors. Question: P(T2) given I exist. [verified: https://anthropic-principle.com/q=book/chapter_7/]

### 1.1 Candidate meanings of "credence that H, given I'm awake / given I exist"

- **D0. Objective chance of H.**
  - SB: 1/2. Fair coin.
  - PP: 1/2. Stipulated prior/chance.
  - Nobody disputes. Not what the debate is about.
- **D1. Per-awakening betting rate.** Each awakening/observer bets; all bets settled; payoffs summed.
  - SB: 1/3. Break-even price for "$1 if heads" ticket bought at every awakening is $1/3 (tails pays out twice). [memory; standard]
  - PP: break-even odds ≈ 10^12 : 1 on T2. Every observer bets; T2 has 10^12× more bettors.
  - SIA's number. SSA can accept this as a fact about summed payoffs. Concede: not by itself a credence.
- **D2. Per-experiment betting rate.** One bet per run / per world counts (e.g. only Monday's bet, or duplicates collapsed).
  - SB: 1/2.
  - PP: 1/2. One bet per world.
  - SSA's number. Concede fully: SSA is correct here.
- **D3. Long-run frequency among awakenings / observer-moments.** Repeat the setup; count awakenings.
  - SB: 1/3 of awakenings are heads-awakenings.
  - PP: across a hypothetical ensemble of worlds drawn from the prior, fraction of observers in T2-worlds ≈ 1 − 10^−12.
  - SIA's number. Concede: PP has one world, not a repeated trial. The ensemble is hypothetical. Still, it is the same reference-population idea every frequentist reading of credence uses.
- **D4. Long-run frequency among experiments / worlds.**
  - SB: 1/2 of runs are heads-runs.
  - PP: 1/2 of worlds are T2.
  - SSA's number. Concede fully.
- **D5. Prior over uncentered worlds, before / independent of self-location.**
  - SB: 1/2 (Sunday credence). PP: 1/2.
  - Undisputed.
- **D6. Evidential support for world-hypotheses from total centered evidence.** Rational degree of belief, de se, after conditioning on "I exist now with E".
  - SB: SIA 1/3. SSA (R = awakenings in the run) 1/2.
  - PP: SIA ≈ 10^12 : 1. SSA 1 : 1.
  - **Contested.** This is the substantive core (§1.3).
- **D7. ADT decision-relative quantity.** "Credence" = whatever rate rationalises the right decision, given preferences.
  - Total-utilitarian / physically selfish: SB 1/3-like; PP accept trillion-to-one bets. [verified: https://ar5iv.labs.arxiv.org/html/1110.6437]
  - Average-utilitarian / psychologically selfish: SB 1/2-like; PP 1:1. [verified: same]
  - Concede: on D7 there is no single right number. Both sides "correct" relative to utilities.
- **D8. FNC: credence in the uncentered proposition "someone with exactly E exists", then Bayes.**
  - SB: 1/3. Tails = two chances for the exact random-detail experience. [memory: Neal 2006 gives 1/3; check section]
  - PP: depends on N·q (q = chance a given observer has exactly E). Both N·q ≪ 1 → ≈ 10^12 : 1 (SIA). Both saturated → 1:1 (SSA-narrow). [my reading of FNC formula, `formal_anthropics.md` §5]
  - Ally in SB; conditional ally in PP.

### 1.2 Table (definition × answer)

| Def | SB P(heads) | PP odds T2:T1 | Whose number |
|---|---|---|---|
| D0 chance | 1/2 | 1:1 | undisputed |
| D1 per-awakening bet | 1/3 | 10^12:1 | SIA |
| D2 per-experiment bet | 1/2 | 1:1 | SSA |
| D3 freq. among awakenings/observers | 1/3 | 10^12:1 | SIA |
| D4 freq. among runs/worlds | 1/2 | 1:1 | SSA |
| D5 uncentered prior | 1/2 | 1:1 | undisputed |
| D6 evidential support (de se) | **contested**: SIA 1/3, SSA 1/2 | **contested**: 10^12:1 vs 1:1 | core |
| D7 ADT | utility-relative | utility-relative | both, relative |
| D8 FNC | 1/3 | 10^12:1 unless saturated | mostly SIA |

Test case, not a definition: P(heads | told "it's Monday").
- SIA: 1/2. Matches chance of a coin still to be tossed (Elga's variant: toss Mon night). [memory]
- Lewis halfer: 2/3. Credence 2/3 in a fair future coin. [memory; `formal_anthropics.md` §4]
- Bostrom hybrid: 1/2, but gives up ordinary conditionalization. [memory]

### 1.3 Disagreements that survive the split

- **S1. Count-sensitivity.** Under D6: does a hypothesis predicting more instances of my evidence get a likelihood factor proportional to that number?
  - SIA: yes, ρ(w) = N_E(w).
  - SSA: no, ρ(w) = N_E(w)/N_R(w).
  - This alone settles SB under D6 and PP under D6.
- **S2. Locality / dead centers.** Under D6: do centers *without* my evidence (reference-class members unlike me) affect my support for H?
  - SIA: no. N_R cancels. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf, "dead centers" matter for SS only]
  - SSA: yes.
- **S3 (partly verbal).** Which of D1/D2 deserves the name "Beauty's credence".
  - Concede: betting can't settle D6 alone. Thirder + CDT and halfer + EDT give matching bets. [memory: Briggs 2010] Hitchcock's Dutch book vs halfers fails against EDT halfers. [verified secondhand: Draper & Pust 2008, via search on https://link.springer.com/doi/10.1007/s11229-015-0691-7]
- Which definition matters for T5/Q5:
  - T5 as stated ("existence is *evidence* about G") = D6. So S1, S2 decide it.
  - D7 matters only if T5 is re-read as a guide to action / orientation (cf. T3 "tuning in").
  - D3 matters as a *criterion* for D6: my main argument (A1) says D6 should equal D3.
- Concession on scope:
  - Where hypotheses differ only in P(any observers), with equal counts, SIA = SSA = FNC. E.g. single-universe G+ raising P(life) p → p': all three give factor p'/p. [verified structure: IHR PDF; `formal_anthropics.md` §9]
  - So the debate bites T5 only for observer-*count* claims (G-rich, fecundity, multiverse size, infinite worlds) and for observer-*kind* claims via R (S2).

---

## 2. Positive case on the core (S1, S2 under D6)

- **A1. Calibration across the agents in my epistemic situation.**
  - Policy: every center with E adopts credence c in H.
  - SIA credences = fraction of E-centers (prior-weighted, across worlds) that are in H-worlds. So SIA reasoners are calibrated over the population of E-instances. SSA reasoners are not: they weight each world equally regardless of how many E-instances it holds.
  - Equivalently: SIA maximises expected *number* of E-centers with true beliefs; SSA maximises expected per-world *average*. [my reading; matches ADT total vs average, verified: https://ar5iv.labs.arxiv.org/html/1110.6437]
  - PSLI justified exactly this way: "maximising expected fraction of correct predictors". [verified: https://arxiv.org/abs/2602.02667 per lit note]
  - Honest limit: sum-vs-average is the S1 dispute re-dressed. But calibration is the standard criterion for credence *outside* anthropics. SSA must explain why it fails here.
- **A2. Elga's argument.** [verified: https://princeton.edu/~adame/papers/sleeping/sleeping.pdf via lit note]
  - P1: P(H1) = P(T1). Learning "Monday" ≈ learning a coin is not yet tossed; credence should match chance.
  - P2: P(T1) = P(T2). Centered indifference among subjectively identical centers in one world.
  - ⇒ P(heads) = 1/3.
  - Halfers must drop P1 (Lewis: 2/3 in a fair future coin) or drop conditionalization (Bostrom hybrid; double-halfers). Each is a real cost.
- **A3. No reference class.**
  - SIA: ρ = N_E. R drops out. No free parameter.
  - SSA: verdicts change with R; Bostrom allows R as partly free. [memory; `formal_anthropics.md` §2]
  - Carlsmith: SSA rests on "a made-up and indeterminate ontology of reference classes". [verified: https://www.lesswrong.com/posts/GJdymoviRywpBMXqc/sia-greater-than-ssa-part-2-telekinesis-reference-classes]
- **A4. Locality (S2).**
  - My evidence about H shouldn't depend on chimps in the jungle, distant aliens, or whether some non-E observer was killed vs never created.
  - SSA depends on all of these; SIA on none. [verified: Carlsmith part 2, killing vs non-creation; IHR dead centers]
- **A5. SIA falls out of plain conditioning (FNC convergence).**
  - FNC adds no anthropic principle. Only "condition on all evidence". [verified: https://arxiv.org/abs/math/0608592]
  - With fine-grained E, P(∃ center with E | w) ≈ N(w)·q → ratio = SIA ratio. [memory/derivation; `formal_anthropics.md` §5]
  - Neal: FNC "usually produces the same results as assuming both SSA and SIA" with broad R. [verified: same]
  - So SIA is not an extra assumption bolted on. It's the small-q limit of ordinary Bayes. Carlsmith makes the related point: SIA is a different picture, not SSA plus a patch. [verified: search summary of Carlsmith sequence]
- **A6. No Doomsday, no telekinesis.**
  - SIA exactly cancels the Doomsday shift. Dieks 1992; Olum 2002. [verified: https://arxiv.org/abs/gr-qc/0009081]
  - SSA cases: Adam & Eve, Lazy Adam, UN++, "Save the Puppy" boulder. SSA predicts chance events bend to population plans. Carlsmith: "You can't move that boulder with your mind." [verified: Carlsmith part 2 URL above] Bostrom concedes costs. [memory]
  - Adelstein 2024: every non-SIA view must accept Doomsday's soundness plus other oddities; argues PP objection fails. Synthese 204(1): 1–17. [verified: https://dc2.philarchive.org/rec/ADEATT ; full text not read]
- **A7. Existence is ordinary evidence.**
  - I might not have existed. Hypotheses with more slots for an E-observer make "an E-observer is here, and it's me" more probable.
  - SSA presupposes you'd exist in any world compatible with E: Carlsmith's "special snowflake" charge. [verified: Carlsmith part 2]
  - Weaker than A1–A6; intuition-driven.
- **A8. SIA keeps within-world typicality.**
  - SIA weight = N_E = N_R · (N_E/N_R). So within a world, SIA reproduces SSA's fractions.
  - Bostrom's main pro-SSA argument (big-world cosmology needs typicality, else every theory predicts "someone sees anything") is therefore satisfied by SIA too. It doesn't select SSA over SIA. [my reading; Bostrom ch. 3 content memory, check]
- **A9. Physics practice.**
  - Weinberg-style Λ prediction weights vacua by observer number (observers per baryon). SIA-shaped within a multiverse. [memory]
  - PSLI: weight each universe by # observer-instants in one's subjective state. [verified: https://arxiv.org/abs/2602.02667 via lit note]
  - Caveat: practice is within-theory. Cross-theory count-weighting is still contested (§8 of lit note).
- **A10. Dutch book (weak, listed for completeness).**
  - Hitchcock 2004, Synthese 139(3): 405–420: diachronic Dutch book against CDT halfers. [verified bibliographic: https://resolver.caltech.edu/CaltechAUTHORS:20140407-114023925]
  - Fails vs EDT halfers (Draper & Pust 2008); Conitzer 2015 counter-book vs EDT. [verified secondhand via search] Net: draw.

---

## 3. Strongest objections to SIA, and replies

### 3.1 Presumptuous Philosopher
- Objection: armchair 10^12:1 confidence in T2 overrides experiment. [verified: Bostrom ch. 7]
- Replies:
  - (a) Symmetry of presumptuousness. SSA is presumptuous too: Doomsday, Adam & Eve, high-roller coin. SSA's version bets against *known objective chances*; SIA's bets on observer counts with no chance-conflict. Carlsmith: SSA's version worse. [verified: Carlsmith part 2]
  - (b) Calibration (A1). If many philosophers in many worlds reasoned this way, most of them would be right.
  - (c) "Good bullet". Simplifies theory, stops endless counterexamples; compare repugnant conclusion. Carlsmith: "we shouldn't die on the hill of non-biting." [verified: https://www.lesswrong.com/posts/d693Mc4ZDyhkj7wpc/sia-greater-than-ssa-part-4-in-defense-of-the-presumptuous]
  - (d) The confidence was already in the (centered) prior. SIA is not an update at waking; it's a prior over centers. PP shows the prior's shape, not a reasoning error. [my reading]
- Honest: the intuition doesn't go away. Strongest anti-SIA case. (a) shows a tie in bullet-biting, not a win.

### 3.2 Infinite universes, measure problem, normalisability
- Objection 1: SIA gives probability 1 to infinite over finite worlds. Settles cosmology from the armchair. [verified: Bostrom ch. 7]
  - Reply: partly bite. Carlsmith: if you're a draw from all possible observers, "you only exist in infinite-draws worlds." [verified: Carlsmith part 4] Flat/inflationary cosmology already makes infinite space live.
- Objection 2: within and between infinite worlds, N_E = ∞; ratios undefined without a measure. [verified: IHR PDF]
  - Reply: within-world measure problem hits SSA equally (N_E/N_R = ∞/∞). Not SIA-specific. [my reading; IHR frame]
  - Reply: Arntzenius & Dorr 2017 give self-locating priors for infinite spacetimes tied to cosmological measures. [verified existence: https://philsci-archive.pitt.edu/11864; their verdict check]
  - Honest: *cross-world* comparison among infinite worlds is where SIA is uniquely stuck. SSA can still compare densities. Weak spot. Concede.
- Objection 3 (Pascalian): worlds with huge N dominate even at tiny priors. SIA undefined if Σ P(w) N_E(w) diverges.
  - Reply: requires prior decaying faster than 1/N. A constraint, not a refutation. Same structure as expected-utility with unbounded utilities. Carlsmith compares to totalism's infinity fixation. [verified: Carlsmith part 4]
  - Honest: real cost. SIA needs a substantive constraint on priors that SSA doesn't.

### 3.3 SIA Doomsday (Great Filter ahead)
- Objection: SIA + Fermi silence ⇒ filter likely *ahead* of us. Grace 2010. [verified: https://www.lesswrong.com/posts/vKcGsSFh3SYCoPx8T/sia-doomsday-the-filter-is-ahead]
- Replies:
  - (a) Not a reductio. It's an empirical-ish prediction from data (silence) plus a principle. Unlike SSA Doomsday, it uses real observations (no visible aliens), not birth rank alone.
  - (b) SIA also boosts rival explanations of silence: simulation-heavy worlds etc. Net effect contested. [verified: https://www.lesswrong.com/posts/HF2vpnmgqmHyLGRrA/the-simulation-hypothesis-undercuts-the-sia-great-filter]
  - (c) SIA's infinity certainty may undercut a clean verdict. [verified: Carlsmith part 4 floats this]
- Honest: SIA does lean late-filter. Accept as a cost/prediction, not a refutation.

### 3.4 Boltzmann brains and simulations
- Objection: SIA weights by copies of E. BB-rich or simulation-rich theories have more copies → SIA boosts them across worlds. Then within them I'm likely a BB/sim → cognitive instability (Carroll 2017). [verified: https://arxiv.org/abs/1702.00850]
- SIA → high P(simulated by a civilisation focused on simulating us) (Shulman, via Carlsmith). [verified: Carlsmith part 4; he doesn't endorse]
- Replies:
  - Within-world BB dominance is a problem for SSA too.
  - Cognitive-instability exclusion applies equally to both (Carroll; Page 2017 "Bayes keeps Boltzmann brains at bay"). [verified: https://arxiv.org/abs/1708.00449 via lit note]
- Honest: SIA's cross-world boost makes BB/sim-heavy theories *more* threatening than under SSA. Concede. Unresolved.

### 3.5 "You couldn't have observed non-existence"
- Objection: existence is a selection effect, not evidence. No possible observation of the alternative.
- Reply: likelihood principle doesn't need a possible contrary *observation*. P(E-here | H) differs across H. Same as hard-steps conditioning F_{X_n}(L), which everyone accepts. [my reading]
- Reply: "old evidence" worry hits every rule equally; ur-prior approaches handle it (Meacham). [`formal_anthropics.md` §7]

### 3.6 Possible-observer metaphysics
- Objection: "random sample from possible observers" needs a weird ontology / transworld identity.
- Reply: formal SIA (ρ = N_E over centered worlds) needs no haecceities. Just counts live centers. [verified form: IHR PDF]

### 3.7 Incubator
- Bostrom: SIA near-certain heads despite prior 1/1000. [verified: Bostrom ch. 7] Same structure as PP; same replies.

### 3.8 Presumptuous-about-consciousness (new, flagged by me)
- SIA applied to metaphysical hypotheses favours theories of mind that multiply copies of experiences like mine (substrate-independent functionalism → simulated copies count). See §5b.
- A PP-analogue: armchair support for functionalism. [my reading; no source found]
- Honest: either accept or restrict SIA to physical/chancy hypotheses. Restriction looks ad hoc. Open.

---

## 4. Strongest objections to SSA

- **O1. Doomsday.** Birth rank r; SSA shifts N_small : N_large by N_large/N_small. Armchair "doom soon". [memory; `formal_anthropics.md` §2] Neal: without SIA, refutation "seems difficult". [verified: https://arxiv.org/abs/math/0608592]
- **O2. Telekinesis cases.** Adam & Eve, Lazy Adam, UN++, Save the Puppy. SSA expects chance events to obey reproductive plans. [verified: Carlsmith part 2; Bostrom 2001 Synthese 127 memory]
- **O3. Monday 2/3.** Lewis halfer: 2/3 credence in a fair coin not yet tossed. Escaping it (Bostrom hybrid) costs conditionalization. [memory]
- **O4. Reference-class arbitrariness.** No principled R. Minimal R → near-FNC; maximal R → odd typicality penalties. Bostrom's case-by-case redrawing "ad hoc and inconsistent across near-identical cases" (Carlsmith's charge). [verified: Carlsmith part 2]
- **O5. Non-locality (dead centers).** Verdicts depend on observers outside one's evidence: aliens, chimps, BBs elsewhere, future post-humans. Killing vs non-creation differ. [verified: IHR PDF; Carlsmith part 2]
- **O6. Solipsism / small-world bias.** Broad-R SSA favours worlds where I'm a large fraction of R. Limit: solipsism. [verified: Carlsmith part 2]
- **O7. Earliness puzzles are SSA artefacts.** Loeb et al.: life most likely ~10 Tyr from now around red dwarfs; we look early under uniform-R SSA. [verified: https://arxiv.org/abs/1606.08448] Grabby-aliens model built on SSA birth-date typicality. [verified: https://arxiv.org/abs/2102.01522v3; SSA framing per lit note]
  - Under SIA, later observers with different evidence are dead centers; earliness needs no special explanation (§5a). [my reading]
- **O8. Hard-steps verdict principle-relative.** "Intelligent life rare" (Snyder-Beattie et al. 2021) uses SSA-like conditioning; authors note SIA reverses it. [verified: https://pmc.ncbi.nlm.nih.gov/articles/PMC7997718] Not a refutation of SSA. Shows its strong empirical claims hinge on S1.
- **O9. Halfer betting.** CDT halfers Dutch-bookable (Hitchcock 2004). EDT halfers escape, but face Conitzer 2015. [verified secondhand via search] Weak; mirror of A10.

---

## 5. Implications for the project, under SIA

### 5a. T5: is our existence evidence for a life-favouring / fecund G?

- Setup: Bayes factor for G vs rival = E[N_E | G] / E[N_E | rival]. [`001` §2, Λ_SIA]
- G+ (raises P(any life) in a single universe): confirmed, factor p'/p. Same as SSA/FNC. Robust across principles; not a pro-SIA point.
- G-rich / Gf (fecundity, "life energy"): confirmed linearly in expected # of E-observers. SIA = the most T5-friendly principle.
- But non-discriminating:
  - Big universe, multiverse, infinite universe get the same boost for the same E[N_E]. [verified structure: IHR SI factor n, independent of p]
  - Infinite rival → all infinite hypotheses tie at ∞; measure decides (§3.2). Finite G is swamped.
- Candidate reformulation (stand-in for user): G := "reality is observer-fecund", mechanism-neutral.
  - Under SIA this is strongly confirmed by existence. Multiverse counts as one realisation of it, not a rival.
  - T5 true, non-trivial-ish. Cost moves to T6: why is "fecundity of the totality" God-worthy? Link to plenitude / axiarchism. [check: Leslie, *Value and Existence* 1979]
  - "Assess whether mechanism-neutral fecundity satisfies T1, T4."
- SIA rewrites the discriminators in `001` §3b:
  - **D1 optimum vs edge.** SIA-weighted multiverse predicts constants at prior-measure × observer-number peak. Not at the edge of the life window in general. So M+SIA and Gf both predict near-optimal-for-observers values; they differ only via the prior measure. D1 weaker as a discriminator than `001` assumed. [my reading]
  - **D2 abundance vs silence.** E includes silence. SIA favours many E-observers that stay quiet → life common, intelligence common, filter late. [Grace verified above] Life-*favouring* (early steps easy) but not life-*protecting* at our stage. Mixed for C1.
  - **D3 earliness.** SIA: late observers with other evidence are dead centers. Earliness is no evidence against a cosmos with abundant later life. D3's anti-C1 force is SSA-only. [my reading; follows from S2]
  - **Hard steps.** SIA shifts posterior to fast transition rates. [verified: Snyder-Beattie et al. note SIA flips] Life emerges readily. T4-friendly.
- Net (SIA view): existence + our data favour "life/observers arise readily and abundantly"; no help choosing teleological G over plain big-world selection; bigger rivals dominate unless measure-tamed.

### 5b. Q5: what does a consciousness-permitting universe tell us?

- **Q5a rarity of consciousness-permitting laws.**
  - SIA: no screening-off. Posterior over p (fraction / chance of consciousness-permitting laws) gets likelihood ∝ p in single-universe and multiverse models alike (E[N] = n·p·k). [my reading from IHR toy model]
  - So existence is evidence *against* rarity. Physics' apparent fine-tuning (small p) is separate evidence, pulling the other way.
  - Contrast: SSA-narrow / FNC in a big multiverse: factor → 1 once n·p ≫ 1. Screened off. [IHR SS formula]
  - Substantive disagreement survives here (S1).
- **Q5b is consciousness "weird"?**
  - "Consciousness needs special, narrow laws" lowers p and E[N_E]. SIA disfavours it relative to "consciousness is cheap/robust".
  - So under SIA: existence pushes away from weirdness, toward consciousness being easy given ordinary physics.
- **Q5c much vs little structure.**
  - SIA rewards worlds with many copies of E. Minimal / solipsistic worlds (N_E = 1) lose to big lawful worlds. Opposite of broad-R SSA (O6).
  - SIA rewards count, not lawfulness as such. Order wins only as the cheapest generator of many E-copies.
  - Danger: BB-dominated worlds also generate copies (§3.4). Lawful structure favoured only if evolved E-observers outnumber BB ones. Ties to De Simone et al. 2010 conditions. [verified: https://arxiv.org/abs/0808.3778]
- **Q5d theories of consciousness.** Only if one applies SIA to metaphysical hypotheses (contested; §3.8).
  - Substrate-independent functionalism: more systems (sims, uploads) can host experiences like mine → higher N_E → favoured.
  - Biological naturalism: fewer hosts → disfavoured, relative.
  - Narrow psychophysical laws: lower p → disfavoured.
  - Panpsychism: more consciousness, but not more experiences *like mine* unless combination yields E-copies → roughly neutral. [my reading]
  - Honest: this is SIA's presumptuousness reappearing. The SSA doc may press it. A judge should weigh whether it's a reductio or a result.
- Overall SIA answer to Q5: "permits consciousness" + "I exist" = evidence that consciousness is common/cheap and the world big. Not evidence for a special consciousness-favouring G beyond that.

---

## 6. Claims to formalize in Lean (finite worlds)

- **L1 Definitions.** ρ_SIA(w) = N_E(w); ρ_SSA,R(w) = N_E(w)/N_R(w); posterior ∝ P(w)·ρ(w).
- **L2 Reference-class invariance.** SIA posterior independent of R ⊇ E-centers. SSA posterior not: ∃ finite model where enlarging R flips the ordering of two hypotheses.
- **L3 Dead-center invariance.** Adding centers without E to any world leaves SIA posterior unchanged. ∃ model where it changes SSA's. (Corollary: earliness, D3.)
- **L4 Elga.** Any credence over {H1, T1, T2} with P(H1)=P(T1) and P(T1)=P(T2) gives P(H) = 1/3. And: conditionalization from P(H)=1/2 on "Monday" (with P(T1)=P(T2)) forces P(H | Mon) = 2/3.
- **L5 FNC → SIA limit.** For P(∃E | w) = 1 − (1−q)^{N(w)}: ratio → N(w1)/N(w2) as q → 0. Ratio → 1 as N·q → ∞.
- **L6 Doomsday cancellation.** SSA birth-rank likelihood (1/N for r ≤ N) × SIA weight N ⇒ posterior over N given r = prior conditioned on N ≥ r.
- **L7 Calibration/sum theorem.** Among policies mapping E to credences, SIA uniquely minimises expected *summed* Brier loss over all E-centers; SSA uniquely minimises expected *per-world average over R* loss. Proof sketch: total loss Σ_w P(w)·N_E(w)·(c − 1_H(w))², minimised at c = SIA posterior; replace N_E by N_E/N_R for SSA. (Proper-scoring version of A1 and of ADT total/average.)
- **L8 Normalisability.** SIA posterior defined iff Σ_w P(w)·N_E(w) < ∞.
- **L9 Agreement lemma.** If N_E(w)/N_R(w) and N_E(w) are each constant on {w : N_E(w) > 0} across the hypotheses compared, SIA = SSA = CC. (Formal version of "debate matters only for count/kind claims".)
- **L10 Q5a no-screening.** IHR toy model: SIA likelihood for p is linear in p for every n; SS likelihood [1−(1−p)^n] → 1 as n → ∞.

---

## Open items for the judge
- §3.2 cross-world infinity and §3.4 BB/sim boost are SIA's weakest points. I don't have good replies.
- A1 (calibration) vs SSA's average-based reply = the crux. Judge should decide whether calibration over E-centers is the right target for D6.
- §5a reformulation "G = observer-fecundity of reality" may be the only SIA-route to a non-trivial T5. Needs T6 assessment.
- [check] items: Neal's SB section; Bostrom ch. 3 big-world argument; Arntzenius & Dorr's stance; Leslie 1979.
