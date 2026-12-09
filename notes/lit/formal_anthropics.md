# Formal theories of anthropic / self-locating reasoning

Lit note. What others argued. Feeds Q2 (and Q1, Q3) in `docs/problem.md`.
Provenance: `[verified: URL]` = checked this session (2026-12-09). `[memory]` = training knowledge only. `[check]` = unsure.
Short quotes only. Bullets only.

## 0. Common notation (used below)

- Worlds w, prior P(w). Hypothesis H = set of worlds.
- Center c = (w, individual, time). Centered world = (w, c).
- E = total evidence (qualitative + self-locating). "Live center" = center whose evidence is E.
- N_E(w) = number of live centers in w. N_R(w) = number of centers in reference class R.
- Every rule below = multiply P(w) by a "confirmation factor" ρ(w), renormalise, then split each world's mass over its live centers. (Framing from Isaacs, Hawthorne & Russell 2022.) [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Toy T5 hypotheses (mine, for the relevance lines):
  - G+ = "G makes life more likely": raises per-universe life probability p → p' > p.
  - G-rich = "G makes the universe observer-rich": raises expected number of observers, not only P(any observer).

---

## 1. Carter 1974; Barrow & Tipler 1986

- Source: Carter, "Large number coincidences and the anthropic principle in cosmology", IAU Symp. 63 (Kraków, Sept 1973; publ. 1974, ed. Longair, Reidel, pp. 291–298). [verified: https://link.springer.com/doi/10.1007/978-94-010-2220-0_25]
- Reprinted with editorial note by G. Ellis, Gen. Rel. Grav. 2011. [verified: https://ar5iv.labs.arxiv.org/html/1105.2462]
- Context: reaction to Copernican principle; Dicke 1961 (age of universe "conditioned by biological factors"). [verified: https://en.wikipedia.org/wiki/Anthropic_principle]
- Carter WAP: "our location in the universe is necessarily privileged to the extent of being compatible with our existence as observers." [verified: https://ar5iv.labs.arxiv.org/html/1105.2462]
- Carter SAP: universe "must be such as to admit the creation of observers within it at some stage." [verified: same]
- Original meaning:
  - Both = observation selection effects. Not teleology.
  - WAP: selection over location within our universe (space, time).
  - SAP: selection over universes / parameter values. Ellis note: SAP alone is a *prediction* taking observers for granted, not an explanation. [verified: same]
  - Carter: SAP promoted to explanation via a "world ensemble". Ellis: most common reading today. [verified: same]
  - Carter's slogan "cogito ergo mundus talis est". [memory]
- Barrow & Tipler, *The Anthropic Cosmological Principle* (OUP 1986): [verified: https://en.wikipedia.org/wiki/Anthropic_principle]
  - WAP: observed values "not equally probable"; restricted to carbon-based life.
  - SAP: "the Universe must have those properties which allow life to develop within it at some stage in its history." Ellis: essentially Carter's SAP wording. [verified: https://ar5iv.labs.arxiv.org/html/1105.2462]
  - PAP (Wheeler): observers needed to bring the universe into being. Tied to QM interpretation.
  - FAP: "Intelligent information-processing must come into existence in the universe", and once there never dies out.
  - Ellis: PAP and FAP "faded into obscurity". [verified: https://ar5iv.labs.arxiv.org/html/1105.2462]
- Drift of meaning: Carter's "must" = epistemic/indexical (given that we observe). B&T's SAP/FAP readable as nomic/teleological "must". Directly relevant to Q1.
- Objections: [verified: https://en.wikipedia.org/wiki/Anthropic_principle]
  - WAP = truism/tautology; unfalsifiable.
  - SAP as "deus ex machina" (Penrose); discourages physics.
  - Teleological reading reverses cause/effect (Gould's sausage/bun jibe).
  - Carbon chauvinism.
  - Kragh 2010: Hoyle carbon-resonance "prediction" was not anthropic ("anthropic myth").
- Relevance to T5/Q2:
  - Carter WAP/SAP: no confirmation claim at all. Only says: observed values are filtered. Conditioning rule must be added (sections 2–5).
  - SAP + world ensemble = proto-multiverse explanation. Rival to any G explaining life-friendliness.
  - B&T SAP/FAP/PAP: the only versions with a "must" that could carry a G-like nomic/teleological claim. But these are posits, not inferences from anthropic data. Using them for T5 = assuming the conclusion.
  - Q1 link: "necessarily had to support life" in the source claim reads like Carter's indexical necessity, not B&T's.

## 2. Bostrom: SSA, SSSA, reference class, Doomsday, Presumptuous Philosopher

- Main source: Bostrom, *Anthropic Bias: Observation Selection Effects in Science and Philosophy* (Routledge 2002). Full text online. [verified: https://anthropic-principle.com/q=book/chapter_10/]
- SSA (informal): reason as if randomly selected from all *actually existent* observers (in one's reference class). [verified: https://en.wikipedia.org/wiki/Self-indication_assumption]
  - Book ch. 4 working form: credence of having property P "should be equal to the fraction of observers who have P". [verified: https://anthropic-principle.com/q=book/chapter_4/]
  - Canonical phrasing "One should reason as if one were a random sample from the set of all observers in one's reference class." [memory]
- SSA formal: P(c | w) = 1/N_R(w) for c ∈ R(w).
  - So P(H | E) ∝ Σ_{w∈H} P(w) · N_E(w)/N_R(w); worlds with N_R = 0 get weight 0.
  - IHR 2022 version (R = all centers): ρ_SS(w) = proportion of live centers among all centers; 0 if no centers. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- SSSA (observer-moments): "One should reason as if one's present observer-moment were a random sample from the set of all observer-moments in its reference class." [verified: https://anthropic-principle.com/q=book/chapter_10/]
  - First in Bostrom 2001, "The Doomsday Argument, Adam & Eve, UN++, and Quantum Joe", Synthese 127. [memory]
- Observation Equation (ch. 10): P_α(h | e) = (1/γ) Σ_{σ ∈ Ω_h ∩ Ω_e} P_α(w_σ) / |Ω_σ ∩ Ω(w_σ)|. [verified: https://anthropic-principle.com/q=book/chapter_10/]
  - σ = observer-moment; Ω_σ = its reference class; γ = normaliser. Reference class may vary by observer-moment (relativised).
- Reference class problem:
  - Who counts? Rocks out; chimps, Neanderthals, brain-damaged humans left open in ch. 4. [verified: https://anthropic-principle.com/q=book/chapter_4/]
  - Verdicts change with R. Bostrom ends up allowing R to be partly a free parameter. [memory]
- Doomsday argument (Carter; Leslie 1996 *The End of the World*; Gott 1993 Nature variant): [memory]
  - Birth rank r. SSA: P(r | N total humans) = 1/N for r ≤ N.
  - Posterior ratio N_small : N_large shifts by factor N_large/N_small. "Doom soon" favoured.
- Presumptuous Philosopher (vs SIA, ch. 7): [verified: https://anthropic-principle.com/q=book/chapter_7/]
  - T1: 10^24 observers. T2: 10^36 observers. Equal priors.
  - SIA philosopher: T2 ~ a trillion times more likely; experiment pointless.
  - Bostrom: absurd; so reject SIA.
- Key objections to SSA:
  - Reference class arbitrariness (above).
  - Doomsday itself seen as reductio. [memory]
  - Adam & Eve / UN++ / Lazy Adam: SSA gives apparent retro-causal powers or psychic foresight. Bostrom concedes these are costs. [memory]
  - Sleeping Beauty: SSA gives 1/2 and, on learning "it's Monday", heads 2/3 (Lewis-style). [memory]
  - SSA verdict depends on the existence of observers outside one's evidence (aliens, future people, Boltzmann brains). IHR call this a problem: "dead centers" matter for SSA only. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Relevance to T5/Q2:
  - Existence alone: SSA conditions on "some observer in R exists". Factor P(N_R > 0 | H). So G+ (raises P(life)) is confirmed, factor ≈ p'/p for a single universe.
  - Observer-richness per se: no boost. G-rich confirmed only through P(any observers), not through numbers.
  - Typicality penalty: if G-rich also predicts many observers unlike us (aliens, post-humans, non-carbon minds in R), SSA *disconfirms* it (we'd be atypical). Doomsday-style.
  - So under SSA: T5 can be true for "G makes some life likely", false or reversed for "G makes life abundant", depending on R.
  - Reference class choice for G-relevant observers (e.g. "living organisms in contact with the world", T4) changes the verdict. Free parameter = weak point for any T5 claim built on SSA.

## 3. SIA and its defenders

- Bostrom's formal SIA (ch. 7): P'(h_i) = α · i · P(h_i), h_i = "i observers exist in total". [verified: https://anthropic-principle.com/q=book/chapter_7/]
- General form: P(w | I exist with E) ∝ P(w) · N_E(w). IHR: ρ_SI(w) = number of live centers. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Informal: reason as if randomly selected from all *possible* observers. Gives 1/3 in Sleeping Beauty. Reference-class-independent if R large enough. [verified: https://en.wikipedia.org/wiki/Self-indication_assumption]
- Name: Bostrom's label for existing views; originally for SSA+SIA combo. [verified: same]
- Defenders:
  - Dieks 1992, "Doomsday — or: the dangers of statistics", Phil. Quarterly 42(166): 78–84. First SIA-style rebuttal of Doomsday. [verified: https://philsci-archive.pitt.edu/247 search-result bibliographic data; https://en.wikipedia.org/wiki/Self-indication_assumption]
  - Olum 2002, "The doomsday argument and the number of possible observers", Phil. Quarterly 52(207): 164–184; arXiv gr-qc/0009081. Treat possible observers like actual ones; long-lived race more likely to produce an observer at all; cancels Doomsday; needed for quantum-cosmology predictions. [verified: https://arxiv.org/abs/gr-qc/0009081]
  - Dorr 2002, "Sleeping Beauty: in defence of Elga", Analysis 62(4): 292–296. Thirder. Variant with waking on both days → 1/4 each. [verified: https://www.deepdyve.com/lp/oxford-university-press/sleeping-beauty-in-defence-of-elga-FGE3q5D4Vb] Later admitted the variant changes the story. [verified: https://pages.nyu.edu/dorr/papers/ChallengeForHalfers.pdf (via search snippet)]
  - Grace 2010, "SIA doomsday: the filter is ahead" (Meteuphoric blog, 23 Mar 2010) + honours thesis (title unverified). SIA favours a late Great Filter: an early filter makes our existence much less probable. [verified: https://stafforini.com/works/grace-2010-siadoomsday-filter/ ; https://www.lesswrong.com/posts/vKcGsSFh3SYCoPx8T/sia-doomsday-the-filter-is-ahead]
  - Adelstein 2024, "Alternatives to the self-indication assumption are doomed", Synthese 204. Non-SIA views → Doomsday sound + other odd results. [verified: https://en.wikipedia.org/wiki/Self-indication_assumption]
  - Carlsmith, "SIA > SSA" blog series (~2021). [memory]
- Critics:
  - Bostrom & Ćirković 2003, "The doomsday argument and the self-indication assumption: reply to Olum", PQ 53(210): 83–91. [verified: https://en.wikipedia.org/wiki/Self-indication_assumption]
  - Ćirković 2004, "Is many likelier than few?", Epistemologia 27(2): 265–298. [verified: same]
- Objections:
  - Presumptuous Philosopher (above).
  - "raw bias towards populous worlds that is very hard to justify". [verified: https://anthropic-principle.com/q=book/chapter_7/]
  - Incubator case: near certainty of heads despite prior 1/1000. [verified: same]
  - Infinite universes: SIA gives probability 1 to infinite over finite; settles open science "leaning back in your armchair". [verified: same]
  - Infinite-world measure problem: N_E(w) = ∞ for many w; ratios undefined without a measure. IHR flag "measure problem" = self-locating epistemology for infinite worlds. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
  - Arntzenius & Dorr 2017, "Self-locating priors and cosmological measures" (Philosophy of Cosmology, CUP, pp. 396–428): framework for infinite spacetimes, links to cosmologists' measures. [verified: https://philsci-archive.pitt.edu/11864] Details of their SIA stance not checked. [check]
  - IHR: SIA's support for big worlds is "not really a fine-tuning argument"; it holds whatever the evidence. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
  - SIA Doomsday (Grace) = SIA's own gloomy implication; disputed (simulation argument reversal, Hanson). [verified: https://www.lesswrong.com/posts/HF2vpnmgqmHyLGRrA/the-simulation-hypothesis-undercuts-the-sia-great-filter]
- Relevance to T5/Q2:
  - SIA strongly confirms G-rich. Bayes factor = E[N_E | G-rich] / E[N_E | rival]. Linear in expected observer count with our evidence.
  - Confirms any hypothesis raising expected numbers of observers like us. G gets no edge over a big multiverse or infinite universe with the same E[N_E].
  - Infinite rival (e.g. spatially infinite universe) swamps any finite G. G must itself be infinite-observer to compete. Then measure problem decides.
  - Non-discriminating: fine-tuning specifics drop out (IHR). So SIA-T5 = "observer abundance is evidence for whatever predicts abundance". Trivial-ish relative to Q3's "non-trivial" requirement.

## 4. Sleeping Beauty

- Elga 2000, "Self-locating belief and the Sleeping Beauty problem", Analysis 60(2): 143–147. Thirder (1/3). [verified: https://princeton.edu/~adame/papers/sleeping/sleeping.pdf (via search)]
  - Setup: fair coin; heads → woken Monday only; tails → woken Mon + Tue, memory erased. [memory]
  - Argument: P(H1) = P(T1) (learning "Monday" ≈ learning outcome of a coin tossed later); P(T1) = P(T2) by self-locating indifference ("similar centered worlds deserve equal credence"). So P(H) = 1/3. [indifference principle verified via search snippet; rest memory]
- Lewis 2001, "Sleeping Beauty: reply to Elga", Analysis 61: 171–176. Halfer (1/2). [verified: bibliographic data via search]
  - No new uncentered evidence on waking → credence stays 1/2. Consequence: on learning Monday, P(H) = 2/3. Widely seen as a cost. [memory]
- Elga 2004, "Defeating Dr. Evil with self-locating belief", PPR 69(2): 383–396. Self-locating indifference used more widely. [verified: https://plato.stanford.edu/entries/fine-tuning/]
- Bostrom 2007, "Sleeping Beauty and self-location: a hybrid model", Synthese 157. Halfer without 2/3 on Monday; reference-class-dependent. [memory; PDF exists at https://www.fhi.ox.ac.uk/wp-content/uploads/sleeping-beauty-self-location.pdf, content not checked]
- Mapping (standard): SSA ↔ 1/2 (with R = awakenings within world; R-dependent); SIA ↔ 1/3. [verified: https://en.wikipedia.org/wiki/Self-indication_assumption]
- Thirders are the majority of published positions. [verified: search snippet, https://www.fhi.ox.ac.uk/wp-content/uploads/sleeping-beauty-self-location.pdf listing]
- Relevance to T5/Q2:
  - SB is the minimal test of whether "more observer-moments under H" confirms H. Thirder ⇒ yes (SIA-like). Halfer ⇒ no (SSA-like).
  - Any T5 claim of form "existence favours a life-rich G" inherits the SB dispute. A paper must pick a side or give conditionals.

## 5. Neal's Full Non-indexical Conditioning (FNC) and Compartmentalized Conditionalization

- Neal 2006, "Puzzles of anthropic reasoning resolved using Full Non-indexical Conditioning", arXiv math/0608592. [verified: https://arxiv.org/abs/math/0608592]
- Principle: "one should always condition on all evidence - not just on the fact that you are an intelligent observer". [verified: same]
- Formal: drop indexicals. Condition on the uncentered proposition "there exists (at some time) an observer with exactly my evidence/memories E".
  - P(H | E) ∝ P(H) · P(∃ c: c has E | H). [structure memory; principle verified]
  - If each of N candidate observers independently has E with tiny prob q: P(∃) = 1 − (1−q)^N ≈ Nq for Nq ≪ 1 → SIA-like. Saturates at 1 for Nq ≫ 1. [memory]
- Neal: FNC "usually produces the same results as assuming both SSA and SIA, with a sufficiently broad reference class", minus ad hoc parts; uses "companion" observers. [verified: https://arxiv.org/abs/math/0608592]
- Neal on Doomsday: without SIA, refutation "seems difficult"; FNC removes Doomsday shift. [verified gist: same]
- Compartmentalized Conditionalization (Halpern 2004; Meacham 2008; Builes 2020): split world mass over live centers; zero for dead; renormalise. For qualitative H = conditionalise on "someone is F". [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
  - ρ_CC(w) = 1 if w has any live center, else 0. [verified: same]
  - Same qualitative verdicts as FNC (both = condition on "someone has E"). [my reading]
- Objections:
  - Large/infinite universes: P(∃ someone with E | H) → 1 for every big H. FNC can't discriminate among big theories. Same point as Srednicki–Hartle's "data exist somewhere" (section 8). [memory + verified for S–H]
  - Depends on how fine-grained E is (exact memories). Results can shift with grain. [memory]
  - CC: IHR call it "hopeless" for avoiding confirmation of big worlds; also violates some label-invariance intuitions (their n. 28). [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
- Relevance to T5/Q2:
  - G+ and G-rich confirmed while observers-with-E are rare (linear regime). Boost stops once G-hypothesis and rival both make E ≈ certain somewhere.
  - Rival "very large universe" already gives P(∃E) ≈ 1. Then existence gives G zero extra confirmation. Key no-go ingredient for Q3.
  - "Beyond 'observers exist'": yes, FNC conditions on full E (specific biology, history). So G could be confirmed by specific features (e.g. life-ish features of our history) only if G predicts them better. That's ordinary evidence, not anthropic.

## 6. Decision-relative approaches: ADT, UDT, betting

- Armstrong, "Anthropic decision theory", arXiv 1110.6437 (2011; v3 2017). [verified: https://arxiv.org/abs/1110.6437]
  - Skip probabilities; ask which decision is right. [verified: same]
  - Principles: Anthropic diachronic Consistency (AC), Irrelevant Outside Details (IOD), Irrelevant Inside Details (IID). ADT: adopt "self-confirming linkings" between one's decision and copies' decisions, maximise expected utility. [verified: https://ar5iv.labs.arxiv.org/html/1110.6437]
  - Results (SB coupon): total utilitarian / non-indexical → SIA-like (pay up to 2/3). Copy-altruistic average utilitarian → SSA-like (1/2). Psychologically selfish → SSA-like. Physically selfish → SIA-like. [verified: same]
  - Presumptuous Philosopher: selfish → 1:1 bets; total altruists accept trillion-to-one bets, "no more counterintuitive" than big-stakes EU. [verified: same]
  - Doomsday: appears only for average utilitarians; a preference quirk, not evidence; no reason to fear extinction beyond objective probabilities. [verified: same]
- UDT (Wei Dai, LessWrong, "Towards a new decision theory", 2009 [year memory]; Nesov co-credit): choose the best *policy* (map observations→actions) by prior. No updating on indexical info. [verified: https://www.lesswrong.com/w/updateless-decision-theory]
- Briggs 2010, "Putting a value on Beauty" (Oxford Studies in Epistemology 3): thirder credences + CDT and halfer credences + EDT give matching bets. [memory]
- View: "anthropic probabilities are decision-relative / ill-posed apart from utilities." Implied by ADT, UDT. [memory for general framing]
- Objections:
  - Evidence and belief seem to exist apart from bets (scientists confirm cosmologies without stakes). [memory]
  - Utility-dependence makes "confirmation" non-objective. [memory]
  - Linking choices may be underdetermined. [memory]
- Relevance to T5/Q2:
  - Under ADT/UDT, "our existence is evidence for G" has no utility-free truth value. T5 restated: for total-value agents, act as if G-rich is favoured; for average/selfish agents, not.
  - Possible reframe for Q3: T5 as a claim about how to *act/orient* (fits T3 "tuning in"?). But then T5 is no longer an evidential claim. Stand-in: "assess whether a decision-relative T5 still counts as T5".

## 7. Centered worlds and de se belief; update dynamics

- Lewis 1979, "Attitudes de dicto and de se", Phil. Review 88(4): 513–543. [memory for venue]
  - Objects of belief = properties = sets of centered worlds; do the work of propositions "and more besides". [verified: https://plato.stanford.edu/entries/self-locating-beliefs/]
  - Decision theory: "replace the space of worlds by the space of centered worlds". [verified: same]
- Perry 1979, "The problem of the essential indexical", Noûs 13: 3–21 [venue memory]. Messy shopper; professor and meeting (temporal self-location). [verified: https://plato.stanford.edu/entries/self-locating-beliefs/]
- Problem: conditionalization never lowers certainty; self-locating certainties ("it's Monday") get lost. Jeffrey conditioning also fails (Kim 2009). [verified: same]
- Titelbaum: [memory unless noted]
  - 2008, "The relevance of self-locating beliefs", Phil. Review 117: thirder via framework.
  - 2013, *Quitting Certainties* (OUP): Certainty-Loss Framework (CLF); restrict update to "epistemically context-insensitive" sentences. [CLF name verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf; restriction idea verified: https://plato.stanford.edu/entries/self-locating-beliefs/]
  - 2013b applies to multiverse, QM, indifference; 2016 survey. [verified: SEP self-locating-beliefs]
  - IHR use CLF's "technicolor" trick to get fine-tuning verdicts. [verified: IHR PDF n. 28]
- Meacham 2008, "Sleeping Beauty and the dynamics of de se beliefs", Phil. Studies 138: 245–269. [verified: https://link.springer.com/doi/10.1007/s11098-006-9036-1 (via search)]
  - Elga's and Lewis's answers → highly counterintuitive results; propose new de se dynamics. [verified: search snippet]
  - Rule = compartmentalized conditionalization (ur-prior based). [verified as attribution in IHR PDF; exact formulation memory]
  - Meacham 2016 "Ur-priors, conditionalization, and ur-prior conditionalization" (Ergo?) [check venue]
- Other update schemes: Halpern 2005, Schwarz 2012, Moss 2012, Stalnaker 2008, Chalmers 2011. [verified as cited: SEP self-locating-beliefs]
- Relevance to T5/Q2:
  - Centered-worlds framework = the formal language any exact T5 statement needs. T5 = claim about P(H | centered evidence).
  - Choice of update rule (CC vs SIA-like vs SSA-like) = the whole disagreement. Framework itself is neutral.
  - Lewis: de se content can't be reduced to uncentered content. Fits Q1 "indexical necessity" reading: "we find ourselves in a life-permitting universe" is de se, near-certain a priori given that we think at all.

## 8. Typicality debate in cosmology

- Hartle & Srednicki 2007, "Are we typical?", PRD 75: 123523, arXiv 0704.2630. [verified: https://arxiv.org/abs/0704.2630]
  - Assuming we're typical = "selection fallacy" unless a physical sampling process is shown.
  - Typicality can be built in through priors, but must be explicit.
  - Likelihood used: probability that our data exist (somewhere), not probability that a random observer has our data. [memory]
- Srednicki & Hartle 2010, "Science in a very large universe", PRD 81: 123524, arXiv 0906.0042. [verified: https://www.arxiv.org/abs/0906.0042]
  - Xerographic distribution ξ = credence over which copy of our data we are.
  - In very large universes our data D0 exist with prob ≈ 1 and are replicated many times.
  - Theory + ξ is predictive/testable. Uniform ξ = typicality; atypical ξ equally motivated by observation. Applied to Boltzmann brains.
- Garriga & Vilenkin 2008, "Prediction and explanation in the multiverse", PRD 77: 043526, arXiv 0711.2559. [verified: https://arxiv.org/abs/0711.2559v1 via search]
  - Treat oneself as typical in reference class. Ideal class = observers with identical information content. Narrow class given evidence of atypicality.
  - "Principle of mediocrity" (Vilenkin 1995). [verified as named: https://plato.stanford.edu/entries/fine-tuning/]
- Azhar 2015, "Prediction and typicality in multiverse cosmology", arXiv 1506.08101: typicality stance strongly affects predictions. [verified: search snippet]
- Azhar, Guth & Namjoo 2026, "Probabilistic inference in very large universes", arXiv 2602.02667. [verified: https://arxiv.org/abs/2602.02667]
  - Principle of Self-Locating Indifference (PSLI): predict as if "chosen randomly from the theoretically predicted observer-instants" sharing one's subjective state.
  - Weight each possible universe by number of observer-instants in that subjective state. → SIA-like in structure (my reading; page doesn't say "SIA").
  - Justified by maximising expected fraction of correct predictors. Measure problem deferred for infinite cases.
- Friederich 2021, *Multiverse Theories: A Philosophical Perspective* (CUP), ch. 8: observer proxies + measures make typicality predictions untrustworthy. [verified: https://plato.stanford.edu/entries/fine-tuning/]
- Boltzmann brains: theories predicting mostly BB copies of our data are self-undermining (Carroll 2017 "Why Boltzmann brains are bad", arXiv 1702.00850). [memory]
- Relevance to T5/Q2:
  - Hartle–Srednicki without typicality ≈ FNC. Existence confirms only "theory predicts our data exist somewhere". Big rivals already do → no special support for G.
  - Typicality (G–V, PSLI) = SSA-in-narrow-class or SIA-like weighting. Then G-rich gains if it multiplies observers in our exact subjective state.
  - Cosmologists' practice (PSLI, measures) leans SIA-ish within a theory. Cross-theory weighting by observer number remains contested.

## 9. Fine-tuning, multiverse, inverse gambler's fallacy (key for T5)

- Hacking 1987, "The inverse gambler's fallacy: the argument from design. The anthropic principle applied to Wheeler universes", Mind 96: 331–340. Double-six analogy. [verified: IHR PDF quotes it; title via https://plato.stanford.edu/entries/fine-tuning/]
- White 2000, "Fine-tuning and multiple universes", Noûs 34. "This universe" objection: relevant evidence = *this* universe is life-permitting; many others don't raise that. [memory for venue; argument verified via SEP fine-tuning]
- Replies: McGrath 1988, Leslie 1988, Manson & Thrush 2003, Juhl 2005, Bradley 2009, Epstein 2017; counter: Draper 2020, Barrett & Sober 2020. Friederich 2019a: may lack a determinate answer. Juhl 2007: non-negligible P(M) can't be motivated without double counting. [verified: https://plato.stanford.edu/entries/fine-tuning/]
- Isaacs, Hawthorne & Russell 2022, "Multiple universes and self-locating evidence", Phil. Review 131(3): 241–294. [verified: https://philosophersannual.org/42articles/isaacsetal-multiple.pdf]
  - Three rules (CC, SI, SS), confirmation factors as in sections 2, 3, 5.
  - All three: fine-tuned life confirms multiverse. Section 7: two theorems: any rule meeting "reasonable constraints" gives the same.
  - Toy model: n universes, p = P(life per universe), q = P(agent has my evidence F). Bayes factor for multiverse vs single:
    - CC: [1 − (1 − pq)^n] / (pq)
    - SI: n (independent of p)
    - SS: [1 − (1 − p)^n] / p (equals 1 when p = 1)
  - Numbers (prior 1/3 multiverse, n = 4, q = 1/4): no fine-tuning CC 2.7, SI 4, SS 1; fine-tuning (p = 1/10) CC 3.8, SI 4, SS 3.4.
  - Two theses separated: (i) life in our universe confirms multiverse: all rules yes. (ii) fine-tuning adds to this beyond "we are alive": CC, SS yes; SI no.
  - White right that SI's support is "not really a fine-tuning argument".
- Relevance to T5/Q2:
  - Direct template for T5. Replace "multiverse" with G+. Same likelihood structure. Any G raising P(life in our universe) or number of universes/observers gets confirmed under all three rules.
  - But: G and multiverse are *rivals with similar likelihoods*. Confirmation of "G or multiverse or design or ..." does not discriminate among them. T5 needs G to beat these on priors or on further predictions.
  - Single-universe G+ (raises p): SS factor p'/p; CC ≈ p'/p (small pq); SI factor p'/p (if G+ only changes P(life)). So in a single universe all three agree on "life-making G confirmed". Divergence only over observer counts.
  - Hacking/White "this universe" point still bites if G is a property of the ensemble, not of our universe. [my reading, to check against IHR sec. 6]

## 10. Anthropic shadow

- Ćirković, Sandberg & Bostrom 2010, "Anthropic shadow: observation selection effects and human extinction risks", Risk Analysis 30(10): 1495–1506. [verified: https://nickbostrom.com/papers/anthropicshadow.pdf (text extracted)]
  - Claim: catastrophe frequencies inferred from the record are underestimated for observer-destroying events.
  - Toy model: P = prior prob of catastrophe in interval; Q = P(survival | catastrophe); E = our existence.
  - P(B2 | E) = PQ / (1 − P + PQ).
  - Overconfidence Δ = P / P(B2 | E) = (1 − P + PQ) / Q. Example P = 0.5, Q = 0.1 → Δ = 5.5.
  - Q = 0: no confidence in historical estimates at all.
  - "Shadow" = region of parameter space in recent past hidden by selection.
- Critiques:
  - Thomas 2024, "Dispelling the anthropic shadow" (GPI working paper): no observation-selection bias from the shadow when estimating risk from the record. [verified: https://stafforini.com/works/thomas-2024-dispelling-anthropic-shadow/]
  - Crisford 2022 "Against anthropic shadow"; J. Taylor "SSA rejects anthropic shadow too" (blog posts). [verified as cited: https://forum.effectivealtruism.org/posts/uAa37EMjAkHGjY4br/dispelling-the-anthropic-shadow]
  - Core of critiques (as I recall): under SIA/FNC-style updating across possible histories, survival is evidence of low risk after all. [memory]
- Relevance to T5/Q2:
  - Same structure as "life-friendly history" inference: our survival/existence filters the record.
  - If shadow is real (SSA-ish): our long, life-friendly history is weak evidence that the world is life-friendly (G-friendly). Selection, not G.
  - If Thomas is right: survival is ordinary evidence of low hazard. A world that robustly protects life would be (mildly) confirmed. Bears on T4/T5 "life-supporting G" variants.

## 11. Other recent developments (2015–2026)

- IHR 2022 (section 9): strongest recent formal result. Multiverse-from-fine-tuning holds across rules. [verified]
- Friederich 2019a/b, 2021 book: new fine-tuning argument for multiverse; typicality skepticism. [verified: SEP fine-tuning]
- Arntzenius & Dorr 2017: self-locating priors for infinite spacetimes. [verified]
- Adelstein 2024 pro-SIA. [verified]
- Thomas 2024 anti-shadow. [verified]
- Azhar, Guth & Namjoo 2026 PSLI. [verified]
- Builes 2020 (CC-type view; cited in IHR). [verified as cited]
- Benétreau-Dupin 2015, "Blurring out cosmic puzzles", Phil. Sci.: imprecise credences for Doomsday/cosmic anthropics. [memory]
- Epstein 2017 vs Draper 2020 on Requirement of Total Evidence in fine-tuning. [verified: SEP fine-tuning]
- Kotzen 2012, "Selection biases in likelihood arguments", BJPS 63: selection effects vs design. [verified: SEP fine-tuning]
- Hanson et al. "grabby aliens" (2021) uses SSA-ish birth-date reasoning. [memory]
- I found no 2025–2026 result overturning IHR's main claim. [search limited]

---

## (a) Comparison table

Columns:
- C1 = fine-tuned single universe vs multiverse (does our life favour multiverse?).
- C2 = observer-rich vs observer-poor hypotheses (equal P(any observers)).
- C3 = does existence confirm anything beyond "observers (with E) exist"?

| Principle | C1 single vs multiverse | C2 rich vs poor | C3 beyond "observers exist" |
|---|---|---|---|
| Carter WAP/SAP | no verdict alone; SAP+ensemble = explanation | none | no |
| B&T SAP/FAP/PAP | posits, not inference | FAP posits life must arise/persist | not an inference rule |
| SSA (R = all observers) | multiverse confirmed iff fine-tuned; factor [1−(1−p)^n]/p | no boost; can penalise rich if we'd be atypical | yes: fraction of R sharing E (typicality); R-dependent |
| SSSA | as SSA, over observer-moments | as SSA; penalises long-lived/many-moment worlds if we're early | yes, R-dependent |
| SIA | multiverse confirmed, factor n, regardless of fine-tuning | strong boost, linear in E[N_E]; infinite → certainty | yes: number of E-observers |
| FNC / CC | confirmed; [1−(1−pq)^n]/(pq) | boost until saturation (P(∃E)→1) | only "someone with E exists" (but E is full detail) |
| ADT / UDT | no utility-free verdict; total-util acts SIA-like, average/selfish SSA-like | as left | question ill-posed without utilities |
| Hartle–Srednicki (no typicality) | ≈ FNC | none once data exist somewhere | data exist somewhere |
| Garriga–Vilenkin / PSLI | multiverse predictions via typicality; PSLI weights by # observer-instants in our state | PSLI: boost (SIA-like) | yes, typicality in info class |
| Anthropic shadow (CSB 2010) | n/a | n/a | survival history underweights hazard (if valid) |

T5 reading of the table (bullet summary):
- G+ (raises P(any life)) confirmed under SSA, SIA, FNC/CC, IHR-style rules. Robust.
- G-rich (more observers) confirmed only under SIA, FNC (pre-saturation), PSLI. Not SSA.
- No rule confirms G *over* rivals with equal likelihood (multiverse, design, big universe). Discrimination needs priors or non-anthropic evidence.

## (b) Open questions (for Q2/Q3)

- Is "G" a qualitative hypothesis with a prior? If G is defined as "whatever makes life likely", Juhl-style double counting worry. [Juhl 2007 verified via SEP]
- Which G-variant: G+ (P(life)↑), G-rich (N↑), G-here (our universe specifically)? White's "this universe" objection only bites some.
- Reference class for SSA if T4 says G relates to *living organisms*, not just observers. Does choosing R = "organisms" change verdicts?
- Saturation: if a big universe is already a serious rival with P(∃E) ≈ 1, does existence give G any FNC/CC support at all? Candidate no-go.
- Infinite case: under SIA/PSLI, need a measure. Does G come with a preferred measure? Could G *be* a measure (a "life-weighting" over the multiverse)? Stand-in: "explore G-as-measure idea; check Arntzenius & Dorr".
- Decision-relative T5 (ADT/UDT): does it still deserve to be called evidence? Link to T3 "tuning in" as policy, not belief.
- Fine-tuning vs mere existence: IHR show SI ignores fine-tuning. Does T5 need the fine-tuning part (C3) to be non-trivial?
- Anthropic shadow vs Thomas 2024: settles whether our life-friendly history is evidence for a life-protecting world.
- Old evidence: we always knew we exist. Ur-prior approaches (Meacham 2016) needed to make existence count as evidence at all.
- Can any of this be made Lean-checkable? IHR confirmation factors are simple closed forms. Candidate formal lemmas for `formal/`.

## (c) Bibliography (with URLs where checked)

- Arntzenius, F. & Dorr, C. 2017. "Self-locating priors and cosmological measures." In Chamcham et al. (eds.), *The Philosophy of Cosmology*, CUP, 396–428. https://philsci-archive.pitt.edu/11864
- Armstrong, S. 2011 (v3 2017). "Anthropic decision theory." arXiv:1110.6437. https://arxiv.org/abs/1110.6437
- Adelstein, M. 2024. "Alternatives to the self-indication assumption are doomed." *Synthese* 204. (via https://en.wikipedia.org/wiki/Self-indication_assumption) [DOI not checked]
- Azhar, F. 2015. "Prediction and typicality in multiverse cosmology." arXiv:1506.08101. https://arxiv.org/abs/1506.08101
- Azhar, F., Guth, A. H. & Namjoo, M. H. 2026. "Probabilistic inference in very large universes." arXiv:2602.02667. https://arxiv.org/abs/2602.02667
- Barrow, J. D. & Tipler, F. J. 1986. *The Anthropic Cosmological Principle*. OUP. [verified via Wikipedia]
- Benétreau-Dupin, Y. 2015. "Blurring out cosmic puzzles." *Philosophy of Science*. [memory]
- Bostrom, N. 2001. "The Doomsday Argument, Adam & Eve, UN++, and Quantum Joe." *Synthese* 127. [memory]
- Bostrom, N. 2002. *Anthropic Bias*. Routledge. https://anthropic-principle.com/q=book/chapter_7/ (and chapters 4, 10)
- Bostrom, N. 2007. "Sleeping Beauty and self-location: a hybrid model." *Synthese* 157. [memory] https://www.fhi.ox.ac.uk/wp-content/uploads/sleeping-beauty-self-location.pdf
- Bostrom, N. & Ćirković, M. 2003. "The doomsday argument and the self-indication assumption: reply to Olum." *Phil. Quarterly* 53(210): 83–91. [verified via Wikipedia]
- Bradley, D. 2009. "Multiple universes and observation selection effects." *APQ* 46: 61–72. [verified via SEP fine-tuning]
- Briggs, R. 2010. "Putting a value on Beauty." *Oxford Studies in Epistemology* 3. [memory]
- Carter, B. 1974. "Large number coincidences and the anthropic principle in cosmology." IAU Symp. 63, 291–298. https://link.springer.com/doi/10.1007/978-94-010-2220-0_25 ; reprint note https://ar5iv.labs.arxiv.org/html/1105.2462
- Carroll, S. 2017. "Why Boltzmann brains are bad." arXiv:1702.00850. [memory]
- Ćirković, M. 2004. "Is many likelier than few?" *Epistemologia* 27(2): 265–298. [verified via Wikipedia]
- Ćirković, M., Sandberg, A. & Bostrom, N. 2010. "Anthropic shadow." *Risk Analysis* 30(10): 1495–1506. https://nickbostrom.com/papers/anthropicshadow.pdf
- Dai, W. 2009. "Towards a new decision theory." LessWrong. https://www.lesswrong.com/w/updateless-decision-theory [year memory]
- Dicke, R. H. 1961. "Dirac's cosmology and Mach's principle." *Nature* 192: 440–441. [verified via SEP fine-tuning]
- Dieks, D. 1992. "Doomsday — or: the dangers of statistics." *Phil. Quarterly* 42(166): 78–84. [verified via search bibliographic data]
- Dorr, C. 2002. "Sleeping Beauty: in defence of Elga." *Analysis* 62(4): 292–296. https://www.deepdyve.com/lp/oxford-university-press/sleeping-beauty-in-defence-of-elga-FGE3q5D4Vb
- Elga, A. 2000. "Self-locating belief and the Sleeping Beauty problem." *Analysis* 60(2): 143–147. https://princeton.edu/~adame/papers/sleeping/sleeping.pdf
- Elga, A. 2004. "Defeating Dr. Evil with self-locating belief." *PPR* 69(2): 383–396. [verified via SEP fine-tuning]
- Friederich, S. 2021. *Multiverse Theories: A Philosophical Perspective*. CUP. [verified via SEP fine-tuning]
- Garriga, J. & Vilenkin, A. 2008. "Prediction and explanation in the multiverse." *PRD* 77: 043526. https://arxiv.org/abs/0711.2559
- Gott, J. R. 1993. "Implications of the Copernican principle for our future prospects." *Nature* 363. [memory]
- Grace, K. 2010. "SIA doomsday: the filter is ahead." Blog post. https://stafforini.com/works/grace-2010-siadoomsday-filter/ [thesis title unverified]
- Hacking, I. 1987. "The inverse gambler's fallacy." *Mind* 96(383): 331–340. [verified via SEP fine-tuning]
- Halpern, J. 2004/2005. "Sleeping Beauty reconsidered." *Oxford Studies in Epistemology* 1. https://www.cs.cornell.edu/info/people/halpern/papers/sbfull.pdf [venue memory]
- Hartle, J. & Srednicki, M. 2007. "Are we typical?" *PRD* 75: 123523. https://arxiv.org/abs/0704.2630
- Isaacs, Y., Hawthorne, J. & Russell, J. S. 2022. "Multiple universes and self-locating evidence." *Phil. Review* 131(3): 241–294. https://philosophersannual.org/42articles/isaacsetal-multiple.pdf
- Juhl, C. 2005 "Fine-tuning, many worlds, and the 'inverse gambler's fallacy'", *Noûs* 39; 2007 "Fine-tuning and old evidence", *Noûs* 41. [verified via SEP fine-tuning]
- Kotzen, M. 2012. "Selection biases in likelihood arguments." *BJPS* 63(4). [verified via SEP fine-tuning]
- Leslie, J. 1988. "No inverse gambler's fallacy in cosmology." *Mind* 97. [verified via SEP]; 1996 *The End of the World*, Routledge. [memory]
- Lewis, D. 1979. "Attitudes de dicto and de se." *Phil. Review* 88. [content verified via SEP self-locating-beliefs; venue memory]
- Lewis, D. 2001. "Sleeping Beauty: reply to Elga." *Analysis* 61: 171–176. [verified via search]
- Manson, N. & Thrush, M. 2003. "Fine-tuning, multiple universes, and the 'this universe' objection." *PPQ* 84. [verified via SEP]
- Meacham, C. 2008. "Sleeping Beauty and the dynamics of de se beliefs." *Phil. Studies* 138: 245–269. https://link.springer.com/doi/10.1007/s11098-006-9036-1
- Neal, R. 2006. "Puzzles of anthropic reasoning resolved using Full Non-indexical Conditioning." arXiv:math/0608592. https://arxiv.org/abs/math/0608592
- Olum, K. 2002. "The doomsday argument and the number of possible observers." *Phil. Quarterly* 52(207): 164–184. https://arxiv.org/abs/gr-qc/0009081
- Perry, J. 1979. "The problem of the essential indexical." *Noûs* 13. [venue memory; cited in SEP]
- SEP, "Self-locating beliefs" (Ninan? author not checked). https://plato.stanford.edu/entries/self-locating-beliefs/
- SEP, "Fine-tuning" (Friederich). https://plato.stanford.edu/entries/fine-tuning/ [author memory]
- Srednicki, M. & Hartle, J. 2010. "Science in a very large universe." *PRD* 81: 123524. https://www.arxiv.org/abs/0906.0042
- Thomas, T. 2024. "Dispelling the anthropic shadow." GPI. https://stafforini.com/works/thomas-2024-dispelling-anthropic-shadow/
- Titelbaum, M. 2008 "The relevance of self-locating beliefs", *Phil. Review* 117; 2013 *Quitting Certainties*, OUP. [memory]
- White, R. 2000. "Fine-tuning and multiple universes." *Noûs* 34. [memory]
