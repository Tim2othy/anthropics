# Observers in physics, cosmology and evolutionary biology

Lit note. Places where the existence of observers / life plays a structural role.
Written 2026-12-09, session-1 research agent.
Provenance: `[verified: URL]` = checked online this session (often abstract-level only); `[memory]` = training knowledge, not checked; `[check]` = uncertain, verify before citing.
Thesis labels from `docs/problem.md` (T1–T6, Q1–Q4) and `docs/status.md` (C1–C4).

Map of the note:
- §1 Hard steps (evolution of intelligence)
- §2 Timing of life, Fermi, Great Filter, grabby aliens, cosmic habitability
- §3 Observer-centric foundations of QM (Wheeler, QBism, Müller, Rovelli, Everett self-location, Wigner's friend)
- §4 Observers in quantum gravity (new; not in brief, but most "structural" results found)
- §5 Boltzmann brains, measure problem, which observers count
- §6 MUH, universal priors, algorithmic observer-selection
- §7 Simulation argument
- §8 Smolin CNS (brief)
- §9 (a) three frameworks, (b) open questions, (c) bibliography

---

## 1. Carter's hard-steps model

### 1.1 Carter 1983

- Paper: Carter, "The anthropic principle and its implications for biological evolution", Phil. Trans. R. Soc. A 310 (1512), 347–363, 1983, doi 10.1098/rsta.1983.0096 [verified: https://scilit.com/publications/8c96e91ff164c7214a1499144bcf9da1]
- Core claim: evolutionary chain to us likely had at least one, probably no more than two, links that were a priori highly improbable within the available time [verified: https://dc2.philarchive.org/rec/CARTAP-6 abstract]
- Argument shape [memory]:
  - Two timescales: intrinsic expected time to produce intelligence, τ_int; habitable window, τ_hab (Carter used Sun's main-sequence lifetime, ~10 Gyr [memory]).
  - A priori no reason for τ_int ≈ τ_hab. So expect τ_int ≪ τ_hab or τ_int ≫ τ_hab.
  - If τ_int ≪ τ_hab: we'd expect to appear early in the window.
  - Observed: we appear at ~4.5 Gyr, same order as τ_hab.
  - So τ_int ≫ τ_hab, and our existence is a selection-conditioned fluke. ⇒ intelligence rare per planet.
- Anthropic assumption: weak anthropic principle as observation-selection. Data (our timing) is conditioned on our existing at all.
- Uses Carter's own WAP/SAP distinction; this paper applies WAP only [verified: philarchive abstract].

### 1.2 Formal model (standard reconstruction)

- n sequential steps. Step i possible only after step i−1. Waiting time t_i ~ Exp(λ_i), mean β_i = 1/λ_i [verified: Snyder-Beattie et al. full text via EBI, https://www.ebi.ac.uk/europepmc/webservices/rest/PMC7997718/fullTextXML]
- Completion time X_n = Σ t_i. Hypoexponential distribution. P(success) = F_{X_n}(L) [verified: same]
- Hard-step limit (λ_i L ≪ 1 for all i) [memory, standard result]:
  - P(X_n ≤ L) ≈ (Π λ_i) L^n / n!
  - Conditional on success, step times ≈ distributed as n uniform order statistics on [0, L].
  - ⇒ expected gaps all ≈ L/(n+1), *independent of the λ_i*. Includes the gap from last step to end of window.
  - ⇒ hard steps look evenly spaced in hindsight, whatever their intrinsic difficulty. "Easy" steps cluster near their predecessors.
  - ⇒ appearance-rate of intelligence across planets of age t scales ~ t^n (used by Hanson, §2.4) [verified: https://arxiv.org/abs/2102.01522v3]
- Key structural fact for this project: in hindsight, conditioning on our existence *erases* information about how hard the steps were. Only the count n and the leftover time are informative.

### 1.3 Watson 2008

- Watson, "Implications of an anthropic model of evolution for emergence of complex life and intelligence", Astrobiology 8(1), 175–185, 2008, doi 10.1089/ast.2006.0115 [verified: https://ueaeprints.uea.ac.uk/25502/]
- Extends Carter. Uses remaining biosphere lifetime (~1 Gyr, solar brightening) as end of window [verified: press summaries linked from same record; exact window value [check]]
- Estimates ~4 hard steps [verified: press coverage, e.g. https://www.centauri-dreams.org/2008/04/11/life-as-rarity-in-the-cosmos/]
- Claims apparent progressive trend toward intelligence is itself a selection artefact; no built-in directionality needed [verified: same, secondhand quote]
- Supports "Rare Earth": complex life much rarer than prokaryotes [verified: UEA record abstract]
- Assumes step independence [verified: secondhand].

### 1.4 Hanson 1998 (hard steps + Great Filter)

- "Must early life be easy? The rhythm of major evolutionary transitions" (Hanson, ~1998, unpublished ms) [check year/venue]
- Simulation of hard-step distributions; secondhand report: ~4–7 hard steps, roughly uniform in our past [verified only secondhand: https://www.lesswrong.com/w/great-filter] [check]

### 1.5 Snyder-Beattie, Sandberg, Drexler, Bonsall 2021

- "The timing of evolutionary transitions suggests intelligent life is rare", Astrobiology 21(3), 2021 (online 2020) [verified: https://pmc.ncbi.nlm.nih.gov/articles/PMC7997718]
- Model [verified: EBI full text]:
  - Transitions: abiogenesis, eukaryogenesis, sex, intelligence. n = 1..4 in variants.
  - Window L = 5.2 Ga baseline (ocean formation ~4.2–4.4 Gya to end of biosphere ~0.8–1.3 Ga hence).
  - Likelihood: Π λ_i exp(−λ_i t_i), *divided by* F_{X_n}(L). The division = the observation-selection step.
  - Prior: log-uniform on each β_i on [10⁻¹⁴, 10¹⁰] Ga. Lower bound ~ bacterial doubling time.
  - Data: abiogenesis ~3.8–4.1 Gya; eukaryotes ~1.6–1.9 Gya; sex ~1.2 Gya; intelligence ~now.
- Results [verified: EBI full text]:
  - Very fast rates excluded. Very slow rates *not* excluded: likelihood tends to a nonzero constant as β → ∞. This is the formal heart of Carter's point.
  - 3- and 4-step models: ≥99% posterior mass on parameters giving <1% success chance within Earth's lifetime.
  - 3-step: >90% mass gives <10⁻¹² success chance.
- Defeaters the authors list [verified: EBI full text]:
  - Much tighter prior upper bounds (e.g. ~40 Ga for 3-step).
  - Independent second origin of a transition (e.g. a second abiogenesis).
  - Abiogenesis within ~5 Myr of habitability onset.
  - Much longer habitable lifetime than thought.
  - **SIA**: under SIA posterior shifts to fast rates that reliably produce intelligence. Authors flag SIA's counterintuitive consequences, leave it out of scope.
- Anthropic assumptions:
  - Baseline is SSA-like: condition on "at least one observer lineage exists here". Planet count doesn't weight the hypothesis.
  - SIA reverses the conclusion. Directly relevant to Q2: the "intelligent life rare" verdict is principle-relative.
  - Also assumes other intelligences need analogous transitions.
- Critique, Inference Review ("A lonely universe") [verified: https://inference-review.com/article/a-lonely-universe]:
  - "Did" vs "does": our lineage's timings ≠ general rates.
  - Eukaryogenesis, sex, intelligence occur only in eukaryotic lineage; no convergence.
  - Treating our lineage's transitions as privileged is anthropocentric.
  - Evolution historical / path-dependent; physics-style stationary rate models may not fit.

### 1.6 Mills, Macalady, Frank, Wright 2025

- Exists. "A reassessment of the 'hard-steps' model for the evolution of intelligent life", Science Advances 11, eads5698, 14 Feb 2025, doi 10.1126/sciadv.ads5698; arXiv 2408.10293 [verified: https://arxiv.org/abs/2408.10293v2]
- Claims [verified: arXiv abstract]:
  - Challenges intrinsic improbability of steps.
  - Delay explained by environment: global habitability windows opened sequentially (e.g. oxygenation).
  - "No hard steps" alternative: humans arose roughly "on time" given biosphere history; not early or late.
  - Challenges assumption that biospheric evolution is independent of solar/planetary evolution.
- Note: Snyder-Beattie et al. already tested an oxygen-gated time-varying-rate variant; >60% weight still on <10⁻¹² success [verified: EBI full text]. Mills et al. is a qualitative geobiological review, not a counter-fit [verified secondhand: https://www.eurekalert.org/news-releases/1073200]. No published rebuttal found this session.

### 1.7 Related

- Spiegel & Turner, PNAS 109 (2011/2012) 395–400, arXiv 1107.3835: early abiogenesis consistent with arbitrarily low intrinsic rate under plausible uninformative priors; prior dominates posterior [verified: https://arxiv.org/abs/1107.3835]
- Kipping, PNAS 2020, arXiv 2005.09008: objective-Bayes; odds ≥3:1 (up to ≥9:1) for fast abiogenesis; only ~3:2 that intelligence is rare [verified: https://arxiv.org/abs/2005.09008]
- Snyder-Beattie & Bonsall: catastrophes that undo transitions ("neocatastrophism"); exact title [check] [verified existence: https://www.biology.ox.ac.uk/node/2422471]

**Relevance to T4/T5:**
- Pure selection filter. Observers enter only via the conditioning term F_{X_n}(L).
- Strongest pressure on C1 (fecundity): if life-favouring tendency existed, expect fast transitions, multiple origins. Baseline model says data compatible with very slow rates. But the verdict flips under SIA. ⇒ C1's fate is principle-dependent (Q2).
- Mills et al. offer an alternative where life's timing tracks planetary co-evolution. This is a T4-flavoured picture (organism–environment coupling drives timing) but carries no anthropic weight.
- Hard-steps hindsight-erasure is a clean formal lemma: conditioning on observers destroys information about difficulty. Candidate lemma for the paper.

---

## 2. Timing of life, Fermi, Great Filter, grabby aliens, cosmic habitability

### 2.1 Fermi paradox / Great Filter

- Hanson, "The Great Filter – Are We Almost Past It?", 15 Sept 1998 (draft 1996) [verified: https://mason.gmu.edu/~rhanson/greatfilter.html]
- Shape [memory + verified gist]:
  - Path from dead matter to visible expanding civilization has steps. Product of step probabilities ≤ ~1/(number of candidate planets in past light cone), since we see no one.
  - Filter can be behind us (hard steps) or ahead (extinction).
  - Evidence that early steps were easy (e.g. independent life on Mars) ⇒ more of the filter lies ahead. "Bleaker" future.
- Anthropic content: SSA-style reasoning on our position in the step sequence. SIA versions push filter ahead (Grace / Olum-style SIA-doomsday; [memory], [check] exact citation, Katja Grace 2010 thesis).

### 2.2 Lineweaver: age distribution of habitable planets

- Lineweaver 2001, Icarus, arXiv astro-ph/0012399: ~3/4 of Earth-like planets older than Earth; mean 1.8 ± 0.9 Gyr older [verified: https://arxiv.org/abs/astro-ph/0012399]
- Lineweaver, Fenner, Gibson 2004, Science 303, 59–62, "The Galactic Habitable Zone and the age distribution of complex life in the Milky Way": ~75% of GHZ stars older than the Sun [verified: same search; https://arxiv.org/abs/astro-ph/0401024]
- Lineweaver & Egan 2007, astro-ph/0703429: cosmic coincidence (Ω_Λ ≈ Ω_m now) as temporal selection effect from planet age distribution [verified title: https://arxiv.org/abs/astro-ph/0703429]
- Use: sharpens Fermi. Typical life-site is older than us ⇒ others had a head start.

### 2.3 Loeb et al.: cosmic habitability timing

- Loeb, Batista, Sloan, "Relative likelihood for life as a function of cosmic time", JCAP 2016(08) 040, arXiv 1606.08448 [verified: https://arxiv.org/abs/1606.08448]
- Computes dP/dt for habitable Earth-like planets in fixed comoving volume, first stars → far future, ΛCDM, life-as-we-know-it [verified]
- Formal shape [memory]: dP/dt ∝ ∫ dm ψ(m) · SFR(t − t_*) · θ(τ_*(m) − (t − t_*)) · (habitability factor), ψ = IMF.
- Result: unless habitability around low-mass stars is suppressed, life most likely around ~0.1 M_sun stars ~10 Tyr from now [verified: abstract]
- Anthropic puzzle: on SSA-with-uniform-reference-class, our existence now is very atypical. ⇒ either red-dwarf habitability suppressed (flares, tidal locking), or something cuts off later life (→ grabby aliens), or reference class wrong.
- Relevance: "life-permitting" isn't binary; universe's life-production rate has a time profile. We are early on it.

### 2.4 Grabby aliens (Hanson, Martin, McCarter, Paulson 2021)

- "If loud aliens explain human earliness, quiet aliens are also rare", ApJ 922, 182, 2021, doi 10.3847/1538-4357/ac2369, arXiv 2102.01522 [verified: https://arxiv.org/abs/2102.01522v3, https://dro.dur.ac.uk/35113]
- Model [verified: arXiv abstract]:
  - Advanced-life appearance rate ~ t^n (n = hard-steps power), integrated over star formation and planet lifetimes.
  - 3 parameters: power n (from hard steps), birth constant (uninformative prior over our rank among loud-alien birth dates), expansion speed (from not seeing alien volumes).
  - Without loud aliens: >99% of advanced life arises after today unless n < 3 and max planet lifetime < 50 Gyr ⇒ we look early.
  - Explanation: loud (expanding, visible, "grabby") civs fill space and preclude new origins. We're early because later observers can't exist.
  - Estimates: loud aliens control 40–50% of volume now; meet in ~200 Myr–2 Gyr; quiet→loud transition chance ~10⁻⁴ if loud come from quiet.
- Anthropic assumption: SSA-style "we are a typical-in-date advanced-life origin". Our birth rank as random sample.
- Objection [memory]: under SIA or other reference classes, earliness may need no explanation; model sensitive to n and to choice of reference class.

**Relevance to T4/T5:**
- Observers as selection filter again. But here other observers' *actions* shape where observers can exist. Observer-density dynamics feed back on the reference class.
- C1-relevant: universe's life-production profile peaks late (Loeb). Our earliness is evidence against a uniformly "life-favouring" cosmos in the simple sense, or evidence for a cutoff. Note for D3 (early-ness) in status.md.

---

## 3. Observer-centric foundations of quantum theory

### 3.1 Wheeler: participatory universe, "it from bit"

- Wheeler, "Information, physics, quantum: the search for links", Proc. 3rd Int. Symp. Foundations of QM, Tokyo, 1989/1990 [verified: https://philarchive.org/archive/WHEIPQ; date ambiguity https://www.historyofinformation.com/detail.php?id=5041]
- Core: every "it" derives its significance from yes/no "bits"; reality arises from posing of questions and registering of responses [verified: paraphrase of same]
- Loop: physics → observer-participancy → information → physics [verified: same]
- Earlier: "self-excited circuit"/U-diagram (universe as eye looking at itself); delayed-choice experiment; "participatory anthropic principle" (PAP, Barrow & Tipler 1986) [memory]
- Formal structure: none. Programmatic.
- Objections [memory]: no measure on participatory acts; "observer" undefined (does a Geiger counter count?); risks circularity without a fixed-point theorem.
- **Relevance to T4/T5:** closest historical statement of a *constitutive* observer–world relation (C3). Also ties observer-participancy to the existence of the universe (PAP). But no mechanism; serves as motivation only. Loop "physics ↔ observer" is exactly the C2/C3 shape; needs formalisation (see §3.3, §4).

### 3.2 QBism (Fuchs, Mermin, Schack)

- Fuchs, Mermin, Schack, "An introduction to QBism with an application to the locality of quantum mechanics", Am. J. Phys. 82, 749–754, 2014, arXiv 1311.5253 [verified: https://arxiv.org/abs/1311.5253]
- Core [memory]:
  - Quantum state = agent's personal degrees of belief about her future experiences.
  - Born rule = normative coherence constraint (an addition to Dutch-book coherence), via SIC-POVMs: p(D_j) = Σ_i [(d+1) p(H_i) − 1/d] p(D_j|H_i), "urgleichung".
  - Measurement outcome = experience of the agent who acts.
  - Claims to dissolve nonlocality (each agent's outcomes local to her) [verified: abstract].
- Fuchs's "participatory realism" framing: world not fully formed; agents' actions add to it [memory].
- Objections: solipsism worry; Nauenberg AJP 83 (2015) 197 critique, reply arXiv 1502.02841 [verified: https://arxiv.org/abs/1502.02841]
- **Relevance to T4/T5:** makes agent–world interaction primitive for quantum theory. Agent = decision-making, acting entity, not necessarily living. No anthropic content: QBism says nothing about why agents exist or about fine-tuning. T4 link only if "agent" is cashed out as organism (an extra, non-QBist step).

### 3.3 Müller: law without law / algorithmic idealism

- Müller, "Law without law: from observer states to physics via algorithmic information theory", Quantum 4, 301, 2020, arXiv 1712.01826 [verified: https://quantum-journal.org/papers/q-2020-07-20-301/]
- Postulate [verified: ar5iv full text https://ar5iv.labs.arxiv.org/html/1712.01826]:
  - Observer states = finite binary strings x (current observations + memory, conscious or not).
  - Next state xa, chance P(a|x) given by an algorithmic (Solomonoff-type) prior.
  - Roughly: P(a|x) = M(xa)/M(x), M(x) = Σ_{p: U(p) starts with x} 2^{−|p|} [memory for exact normalization; verified that prior is universal monotone TM based].
  - Predictions count only if invariant across choice of universal prior.
  - "universal induction determines the chances of what any observer sees next" [verified].
- Results claimed [verified: same]:
  - Observers will with high probability see simple, computable, probabilistic laws ("as if" an external world).
  - Persistence: regularities that held tend to persist; simple ones stabilise faster (answers grue).
  - Objective reality emerges asymptotically, not assumed.
  - Breakdown cases: "probabilistic zombies", "subjective immortality".
  - Boltzmann brains dissolved by applying prior to observer states, not to world regions.
  - Speculative: Bell violation + no-signalling as consequences.
- Follow-ups:
  - Müller, "Algorithmic idealism: what should you believe to experience next?", arXiv 2412.02826: two postulates; addresses BBs, Wigner's friend, Parfit teletransport, simulation; "never bet on being a Boltzmann brain, however many there are"; shutting down a simulation needn't end inhabitants' experience [verified: https://arxiv.org/abs/2412.02826]
  - McQueen & Mueller, "Realism about the external world: an adversarial collaboration", arXiv 2607.16379 (2026): realist vs idealist dispute over coherence of algorithmic idealism and BB resolution [verified: https://arxiv.org/abs/2607.16379]
  - Short version "Could the physical world be emergent instead of fundamental, and why should we ask?", arXiv 1712.01816 [verified title: https://arxiv.org/pdf/1712.01816]
  - Sienicki, "Algorithmic Idealism I/III", arXiv 2412.20485, 2502.08653: extensions by a different author [verified titles]
- Objections:
  - Solipsistic flavour (Müller concedes); doesn't derive actual laws [verified: summary of arXiv 2005.03653]
  - Choice of universal machine: invariance only up to O(1) constants; asymptotic results.
  - Why observers at all? Framework takes observer states as given; no account of why *these* (evolved, embodied) states.
- **Relevance to T4/T5:** strongest formal candidate for C3. Observer–world relation fundamental; "world" is a statistical shadow of observer-state transitions. Anthropic reasoning built in: self-location replaced by first-person prediction. But *nothing living* in it. Observer states are bit strings; organism-ness is absent. To get T4 one would need extra structure (e.g. observer states that model and act on an environment, persist, reproduce). A natural gap to fill.

### 3.4 Rovelli: relational quantum mechanics

- Rovelli, "Relational quantum mechanics", Int. J. Theor. Phys. 35, 1637, 1996, arXiv quant-ph/9609002 [verified: https://arxiv.org/abs/quant-ph/9609002]
- Core: no observer-independent state or values; states/values are relative to another system [verified: abstract gist]
- Any physical system can be an "observer". No consciousness, no life [memory; SEP https://plato.stanford.edu/entries/qm-relational/].
- Later: "cross-perspective links" postulate (Adlam & Rovelli 2022) [memory] [check].
- Objections [memory]: what fixes stable shared facts; solipsism-of-systems; Wigner's friend tension.
- **Relevance to T4/T5:** relationality fundamental, but deliberately democratic. Living observers have no special status. Counter-model to T4: shows "observer-relative" ≠ "life-relative". Useful as the null option.

### 3.5 Everett: branch counting vs Born-as-self-location

- Sebens & Carroll, "Self-locating uncertainty and the origin of probability in Everettian QM", BJPS 69, 25–74 (2018), doi 10.1093/bjps/axw004, arXiv 1405.7577 [verified: https://arxiv.org/abs/1405.7577v2; pages from secondary citation, [check]]
  - Epistemic Separability Principle (ESP): purely environmental changes don't affect an agent's credences about local outcomes [verified]
  - Derives Born rule in the post-measurement, pre-observation window (agent knows branching happened, doesn't know which branch) [memory for the "window"; verified gist]
  - Rejects naive branch counting (equal weights regardless of amplitude) [verified]
  - Critique: Dawid & Friederich: ESP-QM not motivated independently of QM's success [verified: summary in search, https://philsci-archive.pitt.edu/16787 [check id]]
- Vaidman: self-location uncertainty after measurement; "measure of existence" ∝ |amplitude|² [memory]; Vaidman 1998 Int. Stud. Phil. Sci. "On schizophrenic experiences of the neutron..." [memory] [check]
- McQueen & Vaidman 2019, "In defence of the self-location uncertainty account of probability in the many-worlds interpretation"; venue likely SHPMP [check] [verified existence: https://digitalcommons.chapman.edu/philosophy_articles/39]
  - Distinguish absent / tainted / clean self-location uncertainty [verified: via Gao 2025 summary]
- Structural point: Born rule becomes an *anthropic/indexical* rule. Quantum probability = credence about which observer-copy one is.
- **Relevance to T4/T5:** single most developed case where a basic physical law is *derived* from a theory of self-locating credence. Shows Q2's machinery isn't a sideshow: it does physics. The Everettian measure question (which copies count, how weighted) is the same as the anthropic reference-class question. Branch-counting ≈ SIA-with-equal-weights; Born ≈ weighted measure. Nothing life-specific.

### 3.6 Wigner's friend no-go theorems

- Bong et al., "A strong no-go theorem on the Wigner's friend paradox", Nat. Phys. 16, 1199 (2020), arXiv 1907.05607 [verified: https://arxiv.org/abs/1907.05607]
  - If a superobserver can do arbitrary quantum operations on an observer, no theory satisfies Local Friendliness (absoluteness of observed events + locality + no-superdeterminism) [verified]
- Brukner 2018 "no-go for observer-independent facts" [memory]; Frauchiger & Renner 2018 [memory]
- Critique: Okon 2022 reassessment, arXiv 2204.12015 [verified: https://arxiv.org/abs/2204.12015]
- **Relevance:** if observed events aren't absolute, "observer" is a load-bearing concept in QM's ontology. Again agnostic about life. Requires "friend" to be a quantum system; whether that's a living observer is exactly the open empirical question (AI-friend proposals, [memory]).

---

## 4. Observers in quantum gravity (added; strongest "structural" results)

- Chandrasekaran, Longo, Penington, Witten (CLPW), "An algebra of observables for de Sitter space", JHEP 2023 (02) 082, arXiv 2206.10780 [verified: https://arxiv.org/abs/2206.10780v3]
  - Static-patch algebra with operators gravitationally dressed to an observer's worldline: Type II₁ von Neumann algebra [verified]
  - Entropy of semiclassical states = generalized entropy up to state-independent constant [verified]
  - Paper has sections "Including an observer", "What is an observer?" [verified: ToC]
  - Without an observer the de Sitter isometry constraints leave essentially only trivial invariant operators [memory] [check exact claim]
- Witten, "A background independent algebra in quantum gravity", JHEP 2024 (03) 077, arXiv 2308.03663 [verified: https://arxiv.org/abs/2308.03663]
  - Observer = timelike (geodesic) worldline; observable algebra = fields along worldline. Observer-based construction avoids background dependence [verified]
- Harlow, Usatyuk, Zhao, "Quantum mechanics and observers for gravity in a closed universe", arXiv 2501.02359, JHEP 2026 [verified: https://arxiv.org/abs/2501.02359]
  - Prior arguments: closed-universe Hilbert space is 1-dimensional (QES formula / gravitational path integral) [verified]
  - Proposal: an observer's experiences described by QM with Hilbert-space dimension ~ e^{S_Ob}, S_Ob = observer's degrees of freedom; errors exponentially small in S_Ob [verified]
  - So: complexity of the describable world is *relative to, and bounded by*, the observer.
- Follow-ups: "Observers and timekeepers: from Page–Wootters to the gravitational path integral", arXiv 2506.21489 [verified title]; "An algebra for covariant observers in de Sitter space", arXiv 2511.00622 [verified title]; "Closed universe, quantum entanglement and observers", arXiv 2610.10667 [verified title only]
- Objections / caveats [memory]:
  - "Observer" here = a clock/worldline with enough degrees of freedom. Not life, not consciousness.
  - Results are in semiclassical regimes, simplified models (JT gravity, etc.).
  - Some read this as technical (gauge-invariance needs a reference frame), not metaphysical.
- **Relevance to T4/T5:** most concrete current physics where "no observer ⇒ (near-)trivial physics" holds as a theorem-like result. Observer–world relation is structurally needed to define observables/entropy, not merely filtering. Gives C3 a non-speculative anchor. Gap: observer is a minimal physical reference frame; nothing ties it to *living*. A T4 bridge would need: observers with large S_Ob that persist = complex, self-maintaining systems. Speculative.

---

## 5. Boltzmann brains, measure problem, which observers count

### 5.1 Core literature

- Dyson, Kleban, Susskind 2002, "Disturbing implications of a cosmological constant" (JHEP; hep-th/0208013 [memory]): de Sitter as thermal system; fluctuations dominate [verified via discussion in Albrecht & Sorbo]
- Albrecht & Sorbo 2004, "Can the universe afford inflation?", hep-th/0405270: DKS formalism exhibits BB paradox; in their equilibrium-fluctuation framework inflation is exponentially favoured; many brains per inflated region lowers per-brain BB probability [verified: https://arxiv.org/abs/hep-th/0405270]
- Linde (attrib. [memory]), "Sinks in the landscape, Boltzmann brains, and the cosmological constant problem", hep-th/0611043 (JCAP 2007 [memory]) [verified title: https://arxiv.org/pdf/hep-th/0611043]
- Bousso, Freivogel, Yang 2008, "Boltzmann babies in the proper time measure", PRD 77, 103514, arXiv 0712.3324: proper-time cutoff predicts typical observers are early-universe fluctuations; no modification fixes it [verified: https://arxiv.org/abs/0712.3324]
- De Simone, Guth, Linde, Noorbala, Salem, Vilenkin 2010, "Boltzmann brains and the scale-factor cutoff measure of the multiverse", PRD 82, 063520, arXiv 0808.3778: BB/normal-observer ratio finite under scale-factor cutoff; expressed via BB nucleation rates and vacuum decay rates; conditions given [verified: https://arxiv.org/abs/0808.3778]
  - Condition shape [memory]: roughly, in every vacuum, BB nucleation rate must be below vacuum decay rate (Γ_BB < Γ_decay).
- Page 2006, "Is our universe likely to decay within 20 billion years?" [memory] [check]: BB problem → bound on vacuum lifetime.

### 5.2 Carroll 2017: cognitive instability

- Carroll, "Why Boltzmann brains are bad", arXiv 1702.00850; in Dasgupta & Weslake (eds), Current Controversies in Philosophy of Science [verified: https://arxiv.org/abs/1702.00850]
- Claims [verified: abstract]:
  - Problem isn't random observers per se; it's fluctuations producing observers locally identical to us.
  - Can't fix by choosing different distributions over observers.
  - BB-dominated theories are "cognitively unstable": cannot simultaneously be true and justifiably believed.
- Structure [memory]: if T predicts most observers with my data are BBs, my data (memories, records of experiments supporting T) are probably fluctuations ⇒ no justification for T. Self-undermining, not refuted.
- Responses:
  - Page, "Bayes keeps Boltzmann brains at bay", arXiv 1708.00449: accepts instability; argues ordinary Bayesian reasoning excludes BB theories [verified: https://arxiv.org/abs/1708.00449]
  - Chapter critique (doi 10.4324/9781315713151-4): instability alone insufficient to rule out "I am a BB" [verified existence only]
  - Müller 2024: never bet on being a BB regardless of number (algorithmic idealism) [verified: §3.3]

### 5.3 Typicality and xerographic distributions

- Hartle & Srednicki 2007, "Are we typical?", PRD 75, 123523, arXiv 0704.2630: no need to assume we're typical [verified: https://arxiv.org/abs/0704.2630]
- Page, "Typicality defended", arXiv 0707.4169 [verified]
- Srednicki & Hartle 2010, "Science in a very large universe", arXiv 0906.0042: xerographic distribution ξ over the N copies of our data D₀; typicality = uniform ξ = 1/N; ξ is a free part of the theory [verified: https://arxiv.org/abs/0906.0042]

### 5.4 Causal entropic principle (observers ≈ entropy production)

- Bousso, Harnik, Kribs, Perez 2007, "Predicting the cosmological constant from the causal entropic principle", PRD 76, 043513, arXiv hep-th/0702115 [verified: https://arxiv.org/abs/hep-th/0702115]
  - Weight vacua by entropy produced in a causal diamond, not by "observers per baryon" [verified]
  - Rationale: observers need thermodynamics (free-energy gradients) and causality [verified gist]
  - Dust heated by starlight dominates ΔS; predicted Λ distribution in excellent agreement with observation [verified]
  - Observers-per-baryon weighting called ill-defined and predicting too-large Λ [verified]
  - Formal: dP(Λ) ∝ P_prior(Λ) · ΔS_diamond(Λ) [memory for notation]

**Relevance to T4/T5:**
- BB problem = cleanest physics case where *which observers count* is decided by the observer's causal coupling to its world:
  - Evolved observer: records correlated with real past via low-entropy history.
  - BB: same internal state, records uncorrelated with world.
  - Physicists reject theories dominated by the latter. ⇒ de facto reference class = observers whose internal states are reliably coupled to an environment through a causal (evolutionary) history.
- This is a T4-shaped criterion: being a *coupled, evolved* observer is what makes self-location reasoning work at all. Candidate formal handle for C2.
- CEP: proxy for "observer" = free-energy dissipation. Living systems are paradigm dissipative structures. Thin but real bridge between "life energy" (T4 loose phrase) and anthropic weighting. Note: CEP counts dust heating, not life. Proxy, not identity.
- Caution: none of this says life is metaphysically special. It says self-locating inference is only coherent relative to world-coupled observers. Epistemic, not ontological, unless one adds C3.

---

## 6. Mathematical universe, universal priors, algorithmic observer-selection

### 6.1 Tegmark MUH / CUH

- Tegmark, "The mathematical universe", Found. Phys. 38, 101–150, 2008, arXiv 0704.0646 [verified: https://arxiv.org/abs/0704.0646]
  - External Reality Hypothesis ⇒ MUH: physical world is an abstract mathematical structure [verified]
  - Computable Universe Hypothesis (CUH): only computable, decidable structures exist; alleviates measure problem, may explain simple laws [verified]
  - Level IV multiverse: all structures exist. Self-aware substructures (SASs) find themselves in structures that permit them [memory].
- Measure problem: no natural measure over all mathematical structures [verified: critic view, https://www.math.columbia.edu/~woit/wordpress/?p=6551]
- **Relevance:** life-permittingness becomes pure selection over Level IV. Observer = SAS. No special observer–world coupling. Anthropic necessity becomes "indexical selection over all structures" (Q1). Measure needed is algorithmic-type (→ 6.2).

### 6.2 Schmidhuber / Solomonoff / Hutter

- Solomonoff 1964 universal prior [memory].
- Schmidhuber 1997, "A computer scientist's view of life, the universe, and everything", LNCS 1337, 201–208 [verified via reference list: https://arxiv.org/abs/quant-ph/0011122]
  - Great Programmer runs all programs; our universe one output; universal prior ⇒ simple universes favoured [memory]
- Schmidhuber 2000, "Algorithmic theories of everything", quant-ph/0011122: prior over computable universe histories = TOE; speed prior S (resource-bounded) [verified]
  - Speed prior: cumulative prior of data needing >O(n) resources ~ 1/n [verified, 2002 paper summary]
- Hutter, "A complete theory of everything (will be subjective)", arXiv 0912.5434, Algorithms 2010 [verified arXiv; venue [memory]]
  - As cosmologies grow, unlocalised theories lose predictive power ⇒ add observer's location and capacities [verified: abstract]
  - Complete theory = objective TOE + subjective observer process [verified]
  - Explicitly distinguishes observer localisation from anthropic principle; criticises AP, doomsday [verified]
  - Formal [memory]: pick theory minimising K(TOE) + K(observer locator | TOE); "theory of everything" length includes cost of finding us.
- **Relevance to T4/T5:**
  - Algorithmic observer-selection gives a principled measure where cosmology has none.
  - Hutter: an observer's place in the world costs bits. "Being located" is part of the theory. Observer–world relation enters the *likelihood* of physical theories.
  - Possible formal bridge to life: localising complex, self-maintaining, evolved observers may be cheap (they're salient, long-lived, high-mutual-information with environment) relative to BBs. Speculative; [no source].
  - Links to Müller (§3.3): Müller inverts Hutter, making observer state primary.

---

## 7. Simulation argument (brief)

- Bostrom, "Are you living in a computer simulation?", Phil. Q. 53 (211), 243–255, 2003 [verified: https://simulation-argument.com/simulation.pdf; doi 10.1111/1467-9213.00309]
- Trilemma [memory]: (1) almost all human-level civs go extinct before posthuman; (2) almost no posthuman civs run ancestor sims; (3) we're almost certainly simulated.
- Fraction [verified secondhand: https://web.stanford.edu/class/symbsys205/sims-bostrom.htm]: f_sim = f_P N̄ H / (f_P N̄ H + H) = f_P N̄ / (f_P N̄ + 1); f_P = fraction reaching posthuman, N̄ = mean ancestor sims per posthuman civ.
- Bostrom & Kulczycki 2011 "A patch for the simulation argument" corrects formula [verified existence: https://simulation-argument.com/patch.pdf]
- Uses "bland indifference principle" (SSA-like) [memory].
- Chalmers, Reality+ (2022), ch. 7 "Is God a hacker in the next universe up?" [verified: https://consc.net/reality+/excerpt.pdf ToC per search]
  - Simulator = "local god": creator of our universe, possibly omniscient/omnipotent locally; no reason to be wise or benevolent [verified: interview summaries, https://nautil.us/the-simulated-world-according-to-david-chalmers-238417]
  - Chalmers self-describes as atheist [verified: same]
- **Relevance to T4/T5:** template of an anthropic argument with a theological-flavoured conclusion. But yields a *person-agent* creator: violates T2. Useful foil. Also fails T4 (simulator unrelated to life-energy). Müller's take (shutdown needn't end experience) shows observer-first frameworks change simulation conclusions.

---

## 8. Smolin's cosmological natural selection (brief; another agent covers)

- Smolin, "Did the universe evolve?", CQG 9(1), 173–191, 1992, doi 10.1088/0264-9381/9/1/016 [verified: https://scilit.com/publications/26ab8da5315dc32d424363ebe31eb88f]
- Black holes spawn baby universes with slightly mutated parameters; universes maximising BH production dominate [verified: secondary summaries]
- Life-permittingness = side effect of BH-fecundity (stars, carbon, etc.) [memory]
- Predictions: e.g. neutron-star max mass bound ~1.6 M_sun; claimed by some to be in tension with ~2 M_sun pulsars [memory] [check]
- **Relevance:** only item in this note where selection over universes is *Darwinian* (reproduction + heritable variation) rather than observational. Gives a literal "evolution" link (T4) without observers. Observers are by-products. A C1-type explanation that doesn't need anthropics.

---

## 9. Synthesis

### 9a. Three most promising formal frameworks

For a paper treating "being a living observer coupled to a world" as non-trivially connected to the life-permitting character of the universe:

1. **Algorithmic observer-first (Müller + Hutter).**
   - Primitive: observer-state sequence with universal-prior chances. World = emergent statistical regularity.
   - Why promising: already formal; theorems exist (persistence, emergence of "external world"); BB and simulation treated; live adversarial debate (McQueen & Mueller 2026) defines the objections.
   - What a paper could add: restrict observer states to those that model + act on an environment, maintain themselves, reproduce. Ask: does the universal prior then favour worlds with life-permitting regularities? Is "life-permitting" ≈ "supports compressible, persistent observer-state sequences"?
   - Risk: no life in base framework; solipsism; O(1)-machine dependence.

2. **Reliability-weighted self-location (BB constraint + cognitive instability + CEP + xerographic distributions).**
   - Primitive: Bayesian self-location with explicit observer weights ξ. Constraint: weights must make the theory cognitively stable.
   - Why promising: physicists already use it to reject theories; Srednicki–Hartle make ξ an explicit theory component; CEP gives a thermodynamic proxy.
   - What a paper could add: theorem that cognitive stability forces weight onto observers whose records are causally coupled to a low-entropy history, i.e. evolved, world-coupled observers. Then T5 becomes: "the life-permitting character is what makes any self-location credence coherent". Candidate formalisation of C2.
   - Risk: may reduce to triviality (any coherent observer is "coupled"); CEP's proxy is dust, not life.

3. **Observer-dressed quantum gravity (CLPW, Witten 2023, Harlow–Usatyuk–Zhao).**
   - Primitive: observables / Hilbert space defined only relative to an observer worldline/subsystem; dimension ~ e^{S_Ob}.
   - Why promising: the only mainstream physics result found where "no observer ⇒ trivial physics" is close to a theorem. Gives C3 a non-speculative anchor.
   - What a paper could add: interpret S_Ob as a resource; ask whether large-S_Ob persistent observers require complex, life-like structure; link life-permitting constants to the existence of high-S_Ob observers.
   - Risk: "observer" is a clock, not an organism; results model-dependent; may be gauge-fixing not metaphysics.

Honourable mention: Snyder-Beattie hard-steps Bayesian model as the *evidential* testbed for C1 (computable, SSA/SIA switch built in). Better for a negative or conditional result than for a positive one.

### 9b. Open questions

- Hard steps: does the "intelligence rare" verdict survive under each principle in Q2 (SSA-narrow, SSA-broad, SIA, FNC, ADT)? Snyder-Beattie say SIA flips it. Compute the map.
- Hard-steps hindsight-erasure lemma: formalise + Lean-check? "Conditional on success, gaps are ≈ L/(n+1) independent of λ_i."
- Does Mills et al.'s co-evolution model change the anthropic inference, or only the λ_i's time-dependence? Snyder-Beattie's oxygen variant suggests the latter.
- Is there a principled reference-class criterion "observer whose records are reliably world-coupled"? Does it coincide with "evolved observer"? Can a BB-style argument be turned into a theorem singling out organisms?
- In Müller's framework: what extra postulate would make observer states *organism-like*? Do such states raise the universal-prior weight of life-permitting regularities?
- In Harlow et al.: is S_Ob of a living observer special in any way beyond being large and persistent? Probably not; check.
- Everett: Born-as-self-location makes physics depend on a self-location rule. Does the same rule (ESP-style) fix the anthropic reference class? If yes, Q2 gets a physics-grounded answer.
- Loeb timing + grabby aliens: is human earliness evidence against C1 (life-favouring law) under SSA? Under SIA?
- Simulation/Chalmers: is there a non-agent version (G as "the level-up process") that satisfies T2? Probably collapses into MUH.
- Which of these frameworks give T5 *non-trivially* (Q3), vs. restating the indexical a priori (Kaplan point in status.md)?

### 9c. Bibliography (with URLs)

Hard steps / timing
- Carter, B. 1983. The anthropic principle and its implications for biological evolution. Phil. Trans. R. Soc. A 310, 347–363. doi:10.1098/rsta.1983.0096. https://sseh.uchicago.edu/doc/Carter_Phil_Trans_1983.pdf
- Watson, A. J. 2008. Implications of an anthropic model of evolution for emergence of complex life and intelligence. Astrobiology 8(1), 175–185. doi:10.1089/ast.2006.0115. https://ueaeprints.uea.ac.uk/25502/
- Hanson, R. ~1998. Must early life be easy? The rhythm of major evolutionary transitions. Unpublished ms. [check] http://mason.gmu.edu/~rhanson/
- Hanson, R. 1998. The Great Filter – are we almost past it? https://mason.gmu.edu/~rhanson/greatfilter.html
- Snyder-Beattie, A. E., Sandberg, A., Drexler, K. E., Bonsall, M. B. 2021. The timing of evolutionary transitions suggests intelligent life is rare. Astrobiology 21(3). https://pmc.ncbi.nlm.nih.gov/articles/PMC7997718
- Mills, D. B., Macalady, J. L., Frank, A., Wright, J. T. 2025. A reassessment of the "hard-steps" model for the evolution of intelligent life. Sci. Adv. 11, eads5698. https://arxiv.org/abs/2408.10293 (first author initials [check])
- Spiegel, D. S., Turner, E. L. 2012. Bayesian analysis of the astrobiological implications of life's early emergence on Earth. PNAS 109, 395–400. https://arxiv.org/abs/1107.3835
- Kipping, D. 2020. An objective Bayesian analysis of life's early start and our late arrival. PNAS. doi:10.1073/pnas.1921655117. https://arxiv.org/abs/2005.09008
- Inference Review. "A lonely universe" (critique of Snyder-Beattie et al.). Author [check]. https://inference-review.com/article/a-lonely-universe

Cosmic timing / aliens
- Lineweaver, C. H. 2001. An estimate of the age distribution of terrestrial planets in the universe. Icarus. https://arxiv.org/abs/astro-ph/0012399
- Lineweaver, C. H., Fenner, Y., Gibson, B. K. 2004. The Galactic habitable zone and the age distribution of complex life in the Milky Way. Science 303, 59–62. https://arxiv.org/abs/astro-ph/0401024
- Lineweaver, C. H., Egan, C. A. 2007. The cosmic coincidence as a temporal selection effect... https://arxiv.org/abs/astro-ph/0703429
- Loeb, A., Batista, R. A., Sloan, D. 2016. Relative likelihood for life as a function of cosmic time. JCAP 08, 040. https://arxiv.org/abs/1606.08448
- Hanson, R., Martin, D., McCarter, C., Paulson, J. 2021. If loud aliens explain human earliness, quiet aliens are also rare. ApJ 922, 182. https://arxiv.org/abs/2102.01522

Observer-centric QM
- Wheeler, J. A. 1989/1990. Information, physics, quantum: the search for links. https://philarchive.org/archive/WHEIPQ
- Fuchs, C. A., Mermin, N. D., Schack, R. 2014. An introduction to QBism with an application to the locality of quantum mechanics. Am. J. Phys. 82, 749. https://arxiv.org/abs/1311.5253
- Müller, M. P. 2020. Law without law: from observer states to physics via algorithmic information theory. Quantum 4, 301. https://quantum-journal.org/papers/q-2020-07-20-301/
- Müller, M. P. 2024. Algorithmic idealism: what should you believe to experience next? https://arxiv.org/abs/2412.02826
- McQueen, K. J., Mueller, M. P. 2026. Realism about the external world: an adversarial collaboration. https://arxiv.org/abs/2607.16379
- Rovelli, C. 1996. Relational quantum mechanics. IJTP 35, 1637. https://arxiv.org/abs/quant-ph/9609002
- Sebens, C. T., Carroll, S. M. 2018. Self-locating uncertainty and the origin of probability in Everettian QM. BJPS 69. https://arxiv.org/abs/1405.7577
- McQueen, K. J., Vaidman, L. 2019. In defence of the self-location uncertainty account of probability in the many-worlds interpretation. https://digitalcommons.chapman.edu/philosophy_articles/39
- Bong, K.-W. et al. 2020. A strong no-go theorem on the Wigner's friend paradox. Nat. Phys. 16, 1199. https://arxiv.org/abs/1907.05607

Quantum gravity observers
- Chandrasekaran, V., Longo, R., Penington, G., Witten, E. 2023. An algebra of observables for de Sitter space. JHEP 02, 082. https://arxiv.org/abs/2206.10780
- Witten, E. 2024. A background independent algebra in quantum gravity. JHEP 03, 077. https://arxiv.org/abs/2308.03663
- Harlow, D., Usatyuk, M., Zhao, Y. 2025/2026. Quantum mechanics and observers for gravity in a closed universe. JHEP 2026, 108. https://arxiv.org/abs/2501.02359

Boltzmann brains / measure
- Dyson, L., Kleban, M., Susskind, L. 2002. Disturbing implications of a cosmological constant. JHEP. [arXiv id from memory: hep-th/0208013] [check]
- Albrecht, A., Sorbo, L. 2004. Can the universe afford inflation? https://arxiv.org/abs/hep-th/0405270
- [Linde, A., per memory] 2007. Sinks in the landscape, Boltzmann brains, and the cosmological constant problem. https://arxiv.org/abs/hep-th/0611043
- Bousso, R., Freivogel, B., Yang, I.-S. 2008. Boltzmann babies in the proper time measure. PRD 77, 103514. https://arxiv.org/abs/0712.3324
- De Simone, A., Guth, A. H., Linde, A., Noorbala, M., Salem, M. P., Vilenkin, A. 2010. Boltzmann brains and the scale-factor cutoff measure of the multiverse. PRD 82, 063520. https://arxiv.org/abs/0808.3778
- Carroll, S. M. 2017. Why Boltzmann brains are bad. https://arxiv.org/abs/1702.00850
- Page, D. N. 2017. Bayes keeps Boltzmann brains at bay. https://arxiv.org/abs/1708.00449
- Hartle, J. B., Srednicki, M. 2007. Are we typical? PRD 75, 123523. https://arxiv.org/abs/0704.2630
- Srednicki, M., Hartle, J. 2010. Science in a very large universe. https://arxiv.org/abs/0906.0042
- Bousso, R., Harnik, R., Kribs, G. D., Perez, G. 2007. Predicting the cosmological constant from the causal entropic principle. PRD 76, 043513. https://arxiv.org/abs/hep-th/0702115

MUH / algorithmic
- Tegmark, M. 2008. The mathematical universe. Found. Phys. 38, 101–150. https://arxiv.org/abs/0704.0646
- Schmidhuber, J. 1997. A computer scientist's view of life, the universe, and everything. LNCS 1337, 201–208. [no URL checked]
- Schmidhuber, J. 2000. Algorithmic theories of everything. https://arxiv.org/abs/quant-ph/0011122
- Hutter, M. 2010. A complete theory of everything (will be subjective). https://arxiv.org/abs/0912.5434

Simulation / Smolin
- Bostrom, N. 2003. Are you living in a computer simulation? Phil. Q. 53, 243–255. https://simulation-argument.com/simulation.pdf
- Bostrom, N., Kulczycki, M. 2011. A patch for the simulation argument. https://simulation-argument.com/patch.pdf
- Chalmers, D. J. 2022. Reality+: Virtual Worlds and the Problems of Philosophy. Norton/Allen Lane. Excerpt: https://consc.net/reality+/excerpt.pdf
- Smolin, L. 1992. Did the universe evolve? CQG 9, 173–191. doi:10.1088/0264-9381/9/1/016
