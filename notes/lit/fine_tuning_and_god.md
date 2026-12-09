# Lit note: fine-tuning, observation selection, non-classical "God" conclusions

Status: first pass, 2026-12-09, Claude Opus 5.5 (research agent).
Scope: physics of fine-tuning; design and multiverse responses; observation-selection debate; non-personal / non-classical conclusions (main part).
Provenance tags: [verified: URL] = checked online this session; [memory] = training knowledge only; [check] = unsure, verify before use.
Labels T1–T6, Q1–Q4 from `docs/problem.md`; C1–C4 from `docs/status.md`.
Main source for sections 1–3: SEP "Fine-Tuning" (Friederich) [verified: https://plato.stanford.edu/entries/fine-tuning/].

## 0. Summary for T5

- Fine-tuning reaches "God" only through a likelihood ratio: P(life-permitting | G) ≫ P(life-permitting | ¬G).
- The observation-selection debate is about whether we may condition on "we exist" and still get that ratio. Firing squad (Leslie) vs Sober.
- Non-classical options found, rough spectrum:
  - mind-like but limited: Goff's cosmopsychism / limited designer;
  - mindless teleology: Nagel's natural teleology;
  - value itself as cause: Leslie, Rescher, Rice (axiarchism);
  - physical selection: Smolin (CNS); life-driven reproduction: Crane, Gardner, Vidal;
  - non-human-centred purpose: Mulgan.
- Recurring dilemma: a G that raises P(life) must encode a life-target.
  - Encoded as aim or representation → agent-like, which strains T2.
  - Encoded as a brute law → prior penalty about equal to the likelihood gain.
- The only family that ties fine-tuning to evolution (T4) is cosmological natural / artificial selection.
  - It mostly *replaces* observation selection. It does not use it.
  - Its "G" is a reproductive process. T6 is weak there.

## 1. Physics of fine-tuning

### 1.1 Main examples
- Cosmological constant Λ.
  - QFT estimates exceed the observed value by 10^50 to 10^123 [verified: https://plato.stanford.edu/entries/fine-tuning/].
  - Galaxy formation tolerates only a few orders of magnitude above the actual value. Weinberg 1987; Barnes 2012 [verified: SEP above].
  - Weinberg 1987 used this to predict a small positive Λ before its 1998 discovery [memory].
- Hoyle state (7.65 MeV resonance of C-12).
  - Hoyle et al. 1953, "A state in C12 predicted from astrophysical evidence," Phys. Rev. 92 [verified: SEP above].
  - Popular story: an anthropic prediction. Historians dispute this framing, e.g. Kragh 2010 [memory] [check].
  - Lattice EFT work (Epelbaum et al. ~2013) on how sensitive carbon production is to the light-quark mass [memory] [check].
  - Carbon/oxygen production is sensitive to the strong force [verified: SEP above].
- Others listed in SEP [verified: SEP above]:
  - gravity vs electromagnetism (Carr & Rees 1979; Adams 2008);
  - up/down quark mass difference;
  - weak force (Harnik et al. 2006 "weakless universe"; Grohs et al. 2018);
  - density parameter (Rees 2000);
  - fluctuation amplitude Q ~ 10^-5 (Tegmark & Rees 1998);
  - low initial entropy (Penrose 2004).
- Multi-parameter studies: Tegmark, Aguirre, Rees & Wilczek 2006, Phys. Rev. D 73; Barr & Khan 2007 [verified: SEP above].

### 1.2 Skeptics
- Stenger 2011, *The Fallacy of Fine-Tuning* [verified: SEP above].
  - Form of the laws follows from point-of-view invariance.
  - Fine-tuning claims vary one parameter at a time; varying several opens more life-permitting room.
- Barnes 2012, "The fine-tuning of the universe for intelligent life," PASA 29(4) [verified: SEP above].
  - Reply to Stenger: confuses invariance with symmetry.
  - Multi-parameter studies still give small life-permitting regions.
- Adams 2019, "The degree of fine-tuning in our universe – and others," Physics Reports 807 [verified: SEP above].
  - Life-permitting range is considerable, often orders of magnitude.
  - Universe could be more life-friendly than it is, i.e. not maximally habitable.
  - Adams 2008, "Stars in other universes" (JCAP): stars work over a wide parameter range [memory] [check title/venue].
- Relevance: Adams's "not optimal" point is direct evidence against life-maximising G (see C1 test "optimum vs edge" in `docs/status.md`).

### 1.3 Normalizability / measure problem
- McGrew, McGrew & Vestrup 2001, "Probabilities and the fine-tuning argument: a sceptical view," Mind 110 [verified: SEP above].
  - Parameter space unbounded (e.g. ℝ⁺).
  - No uniform, countably additive probability on it.
  - Every finite interval gets probability 0, life-permitting or not. So "fine-tuned" has no content.
- Colyvan, Garfield & Priest 2005, "Problems with the argument from fine-tuning," Synthese 145(3) [verified: SEP above].
  - Similar. Plus: the choice of parametrisation (Λ vs log Λ) is arbitrary.
- Koperski 2005, BJPS 56: the zero-probability result is less damaging than it looks [verified: SEP above].
- Juhl 2006: physical probability of alternative laws is trivially 0 or 1 [verified: SEP above].
- Monton 2006: epistemic reading hits old evidence, since we already know life exists [verified: SEP above].
- Standard replies [memory]:
  - natural cutoff at the Planck scale makes the space bounded;
  - use the theory's own "naturalness" measure (dimensionless parameters of order 1);
  - Collins: restricted "epistemically illuminated" range.
- Relevance: hits *every* evidential T5, classical or not. Not specific to G-type.

## 2. Fine-tuning argument for classical design (brief)

- Bayesian form: P(LP | Theism) ≫ P(LP | naturalistic single universe) [verified: SEP above].
- Collins 2009, Blackwell Companion to Natural Theology: likelihood principle; restricted ranges; ur-probability fix for old evidence [verified: SEP above].
- Swinburne 2003 (in Manson ed., *God and Design*), 2004 *The Existence of God* 2nd ed. [verified: SEP above].
  - God has reason to create embodied rational beings. So P(LP | God) is non-trivial.
- Objections [verified: SEP above]:
  - We can't predict what a designer would do (Sober 2003; Narveson 2003; Manson 2020).
  - Reply: even a low P(LP | D) beats the naturalist's tiny value (Rota 2016; Hawthorne & Isaacs 2018).
  - Weisberg 2010, 2012 vs White 2011: does fine-tuning add anything beyond "laws allow life"?
- Barnes in Lewis, Barnes & Goff 2025: theism makes LP far more probable, *if* God plausibly wants embodied life [verified: https://www.cambridge.org/core/product/E134326EB1A48C040F593BDAC266AFC2/core-reader].
- Relevance to T1–T6: supports T1, T5. Violates T2. T3, T4 absent.

## 3. Multiverse response and observation selection

### 3.1 Inverse gambler's fallacy (IGF)
- Hacking 1987, "The inverse gambler's fallacy: the argument from design," Mind 96 [verified: SEP above].
  - Original target: Wheeler's oscillating universe.
  - Gambler sees a double-six and infers many earlier rolls. Fallacy.
- White 2000, "Fine-tuning and multiple universes," Noûs 34(2) [verified: SEP above].
  - Specific evidence E_this: "*this* universe is LP."
  - P(E_this | Multiverse) = P(E_this | single). Many others don't change this one's odds.
  - Only E_some ("some universe is LP") favours M. Total-evidence rule says use E_this.
- Charge endorsed by Draper, Draper & Pust 2007 and Landsman 2016 [verified: SEP above].
- Charge rejected by McGrath 1988, Leslie 1988, Juhl 2005, Manson & Thrush 2003, Bradley 2009, Epstein 2017, Isaacs, Hawthorne & Russell 2022 [verified: SEP above].
  - Manson & Thrush 2003, PPQ 84: 67–83. Coined "this-universe objection" and argue *against* it, via the planets analogy ("some universe" approach) [verified: https://www.arxiv.org/pdf/0802.4013 (Palonen's summary)].
  - Bradley 2009, "Multiple universes and observation selection effects," APQ 46.
    - Selection procedure matters. We could only have been in an LP universe.
    - That makes the case like a fishing net, not a single roll. So M is confirmed [memory for argument detail].
  - Juhl 2005, "Fine-tuning, many worlds, and the 'inverse gambler's fallacy'," Noûs 39(2) [verified: SEP above].
  - Isaacs, Hawthorne & Russell 2022, "Multiple universes and self-locating evidence," Phil Review 131(3) [verified: SEP above].
    - Self-locating framing. With SIA-like reasoning, fine-tuning does favour M [memory for detail] [check].
- Palonen 2009 (arXiv 0802.4013) sides with White's "this universe" reading on Bayesian grounds [verified: https://www.arxiv.org/pdf/0802.4013].
- Goff 2024, "Is the fine-tuning evidence for a multiverse?," Synthese 204, art. 3 [verified: https://dc2.philarchive.org/rec/GOFITF].
  - Defenders escape IGF only if our universe is "essentially" fine-tuned. Eternal inflation + string landscape doesn't deliver that [verified via search snippet of Durham repository copy; check exact wording].
  - Lewis, Barnes & Goff 2025 renames it the "fallacy of understated evidence." Selection effects can defeat evidence but do not license using weaker evidence when stronger is available [verified: Cambridge core-reader URL above].
- Friederich 2019, J. Gen. Phil. Sci. 50, "Reconsidering the inverse gambler's fallacy charge…" [verified: SEP above].
- Friederich 2021, *Multiverse Theories: A Philosophical Perspective*, CUP [verified: SEP above].
  - SEP position: the question may lack a determinate answer by standard rationality criteria [verified: SEP above].

### 3.2 Sober's observation-selection objection and the firing squad
- Sober 2003, "The design argument," in Manson ed. *God and Design*, 27–54 [verified: SEP above].
  - Condition on the observation process. We could only observe LP constants.
  - So P(observe LP | Design) = P(observe LP | Chance) = 1, and the likelihoods are equal.
- Sober 2009, "Absence of evidence and evidence of absence: evidential transitivity in connection with fossils, fishing, fine-tuning, and firing squads," Phil Studies 143(1): 63–90 [verified: SEP above]. User's guess at the title was correct.
- Leslie's firing squad, Leslie 1989 *Universes*, pp. 13f. [verified: SEP above].
  - Prisoner survives 50 marksmen. "Of course I'm alive, else I couldn't notice" seems wrong.
  - He should suspect they meant to miss.
  - Sober's analysis implies he shouldn't, absent independent evidence. Leslie, Weisberg, Kotzen find that implausible [verified: SEP above].
- Weisberg 2005, "Firing squads and fine-tuning: Sober on the design argument," BJPS 56(4) [verified: SEP above].
- Kotzen 2012, "Selection biases in likelihood arguments," BJPS 63(4) [verified: SEP above].
- Barrett & Sober 2020, Draper 2020: defend the total-evidence requirement against Epstein 2017 [verified: SEP above].
- Juhl 2007: priors built on life's existence risk "double-dipping" [verified: SEP above].
- Palonen's variant: blindfolded prisoner, 2-marksman vs 1000-marksman squad. Sober's rule makes them equiprobable, which is intuitively wrong [verified: arXiv 0802.4013].
- Structural point for T5 [own gloss, not from a source]:
  - The firing squad works because "intent to miss" *raises P(survival)*.
  - A non-personal G gets the same boost only if it too raises P(observers).
  - G's that merely "accompany" life (life energy, coupling) get no boost from either side of this debate.

## 4. Non-classical "God" conclusions (main section)

### 4.1 Philip Goff: cosmopsychism, cosmic purpose, limited god
- Sources:
  - Goff 2019, "Did the universe design itself?," Int. J. Phil. Religion 85(1): 99–122, open access [verified: https://dc2.philarchive.org/rec/GOFDTU].
  - Goff 2023, *Why? The Purpose of the Universe*, OUP [verified: https://academic.oup.com/book/47090].
  - Aeon essay [verified: https://aeon.co/essays/why-our-universe-can-have-cosmic-purpose-without-god].
  - Lewis, Barnes & Goff 2025, Religious Studies 62 S1 (issue on panpsychism and pan(en)theism) [verified: Cambridge URL above].
- Thesis:
  - Fine-tuning plus the problem of evil → cosmic purpose, but not the omni-God.
  - Preferred view: "the universe is itself a conscious mind with its own goals" [verified: Aeon].
  - 2025 version: a "pantheistic God of limited power." God is identified with the universe and can't alter its structure after creation. Wanted intelligent life; could only get it via the right constants [verified: Cambridge URL above].
- Argument structure (reconstructed from the sources):
  - P1 Fine-tuning: chance odds tiny; Goff cites under 1 in 10^136 [verified: Aeon].
  - P2 Anthropic reply fails: the firing-squad intuition [verified: Aeon].
  - P3 Multiverse fails: IGF / "understated evidence"; "this universe" evidence; heterogeneous eternal inflation even disconfirmed [verified: Aeon; Synthese 2024].
  - P4 Omni-God fails on evil. "Cosmic Sin Intuition": immoral for an all-powerful being to create a universe like ours [verified: Snoke review, https://reference-global.com/download/article/10.2478/biocosmos-2024-0003.pdf].
  - P5 Compared alternatives: teleological laws (after Nagel), evil god ("problem of good"), limited designer, cosmopsychism [verified: Aeon].
  - C Cosmopsychism / limited value-responsive designer is best, partly on parsimony: no separate supernatural designer [verified: Aeon].
- Mechanism (Snoke's quotes of the book) [verified: Snoke review]:
  - Wave function of the universe as a conscious entity "aware of the complete future consequences" of its options, choosing the best.
  - "Limited designer created rational matter" with the aim of it evolving into complex rational organisms.
  - Earlier "pan-agentialism" (particles with rudimentary agency, Bohmian setting) [memory for the term; Snoke confirms the particle-level agency view].
- Use of observation selection:
  - Explicitly rejects the selection-effect deflation (firing squad).
  - Uses the "this universe" asymmetry against the multiverse, but *not* against cosmopsychism. Asymmetric use is a target.
- Objections:
  - Snoke 2024, BioCosmos 1: 39–41 [verified: Snoke URL].
    - The limited designer "sounds very much like a god." It is the theodicy of liberal religion.
    - Teleology needs awareness of the end state, so "purpose without a purposer" is incoherent.
    - Bohmian particle-agency physics is "not even wrong."
    - Ignores biological fine-tuning.
  - Donahue 2025/26, "Of simulations and conscious universes: explaining fine-tuning without God," Can. J. Phil. 55(5–6): 484–501 [verified: https://www.cambridge.org/core/product/25F08274C9B7FB3859A13405B938D09C/core-reader].
    - Evil returns: the universe could have prevented atrocities without breaking law.
    - Initial conditions (entropy, Q) are tuned too. Exempting them hurts the view.
    - Restrictions are ad hoc, like "specific demon" hypotheses that move improbability into the prior.
    - More brute facts than theism (citing Chan & Chan).
  - Chan & Chan 2024, Int. J. Phil. Religion 96: two key premises dubious, so the argument for agentive cosmopsychism fails [verified via search snippet: https://repository.eduhk.hk/en/publications/on-philip-goffs-case-for-agentive-cosmopsychism/].
  - Another paper: agentive cosmopsychism can't explain "fundamental fine-tuning," i.e. the features needed for the act of tuning itself [verified via search snippet only; author/venue unknown] [check].
  - Self-causation worry: a universe-mind setting its own constants, from where? [memory; general objection].
- Relevance to T1–T6:
  - T1 yes. T5 yes, central.
  - T2 partial: no "guy in the sky," but still a mind with goals. Borderline.
  - T4 weak: life is the *aim*, not the substance.
  - T6 yes; Goff himself ties it to liberal Anglicanism (per Snoke).
  - T3 not argued (only via panpsychist kinship, [memory]).
  - Closest published match to T1∧T2∧T5∧T6. Maps to C1 with a mental twist.

### 4.2 Thomas Nagel: natural teleology
- Source: Nagel 2012, *Mind and Cosmos: Why the Materialist Neo-Darwinian Conception of Nature Is Almost Certainly False*, OUP [verified: Snoke ref list; Orr review https://www.nybooks.com/articles/2013/02/07/awaiting-new-darwin/].
- Thesis [verified: Orr review]:
  - Unknown teleological laws make life and consciousness "significantly higher probability than is entailed by the laws of physics alone."
  - The universe is biased toward "the formation of complex organisms and consciousness."
  - No designer intentions. Theism rejected.
- Argument structure [memory, standard reading]:
  - P1 Consciousness, reason and value are real and irreducible.
  - P2 Under materialist neo-Darwinism, their appearance is "a vast accident" / improbable.
  - P3 An adequate natural order should make them unsurprising.
  - C Natural order includes teleological tendencies, possibly with neutral monism / panpsychism.
- Fine-tuning: not central. The argument is from mind and the origin of life, not physical constants [verified: Orr review doesn't mention fine-tuning]. Nagel's in-text remarks on cosmological fine-tuning [check].
- Observation selection: implicitly rejects "we'd only exist where it happened" as an explanation [memory] [check].
- Objections:
  - Orr 2013 (NYRB) [verified]: personal incredulity; RNA world; extinction is the norm; most life isn't conscious; complexity reversals.
  - Sober, "Remarkable facts: ending science as we know it," Boston Review [verified title via search snippet; content not read].
  - Pinker, Dennett also critical [verified via search snippet: https://wikipedia.com/wiki/Mind_and_Cosmos].
  - Leidenhag 2019: compares Nagel and Crosby; "panteleology" leans on the limits of science [verified via search snippet: https://www.pure.ed.ac.uk/ws/files/81127093/LeidenhagAJTP2019DoesNaturalismMakeRoomFOrTeleology.pdf].
  - Snoke: a teleological law without awareness of the end is "purpose without a purposer" [verified: Snoke].
- Relevance to T1–T6:
  - T1, T2 yes. T4 strong: the teleology targets life and mind.
  - T5 only indirectly: life-bias in the laws is the same posit that would explain fine-tuning.
  - T3, T6 not addressed; Nagel avoids religious language.
  - Paradigm of C1 (fecundity/teleology).

### 4.3 Axiarchism: Leslie, Rescher, Rice
- Leslie.
  - Leslie 1979, *Value and Existence*; 1989, *Universes*; 1997, "A Neoplatonist's pantheism," Monist 80(2): 218–231; 2001, *Infinite Minds: A Philosophical Cosmology*, Clarendon; 2007, *Immortality Defended* [verified via Steinhart refs: https://www.ericsteinhart.com/articles/onleslie.pdf; NDPR page for 2007 book].
  - Thesis: ethical requiredness can itself be creative. Axiarchic principle, roughly: if it ought to be that p, then p [verified: Steinhart].
  - "Extreme axiarchism," Crombie-influenced: all things exist as a direct product of ethical need [verified via snippet of Closer to Truth interview: https://closertotruth.com/news/an-interview-with-john-leslie/].
  - Result: infinitely many divine minds, each thinking a universe. Our universe is a pattern within one such mind. Leslie calls this pantheism [verified: Steinhart; Leslie 2001: 184–185 as cited].
  - Fine-tuning: *Universes* (1989) argues that God or a multiverse are the live explanations [verified: SEP]. His "God" may be the Neoplatonic creative principle of value, not a person [memory] [check exact 1989 wording].
  - Leslie both defends the multiverse inference against IGF (1988) and the firing squad against Sober [verified: SEP].
  - Objections:
    - Argument from evil: Mackie 1982; Puccetti 1993 "Does the universe exist because it ought to?" [verified: Steinhart refs]. Leslie's reply: many universes, with better ones compensating for worse [verified: Steinhart].
    - Price 2007, "Starving the theological cuckoo" (review): either bad science or useless [verified: Steinhart refs].
    - Steinhart: the proper class of infinite minds has "fatal mathematical flaws." Repaired as a hierarchy, and polytheist [verified: Steinhart abstract]. Venue of Steinhart's paper [check].
    - Donahue 2025/26: abstracta can't cause; the formal version explains nothing beyond logical necessity; lower prior than theism [verified: Donahue URL].
- Rescher.
  - *The Riddle of Existence* 1984; "Optimalism and axiological metaphysics," Rev. Metaphysics 2000 [verified: Steinhart refs].
  - Law of optimality: "whatever possibility is for the best is ipso facto the possibility that is actualized" [verified: Steinhart quoting Rescher 2000: 815].
  - Explicitly non-theistic, non-agent explanation [memory].
  - Rescher, *Axiogenesis* (~2010) [memory] [check].
- Hugh Rice, *God and Goodness*, OUP 2000 [verified: https://www.powells.com/book/god-and-goodness-9780198250289 (blurb via search snippet)].
  - Rational to believe the universe exists because it is good that it should.
  - "Abstract conception of God": God's will identified with what is good. Functional, not a person [verified via search snippet].
  - Freeman's review: on this view no world implies no God [verified via search snippet: https://www.timeshighereducation.com/node/91583].
- Use of observation selection: mostly none. Axiarchism explains existence and goodness. Fine-tuning is one datum among others.
- Relevance to T1–T6:
  - T1, T2 yes; T6 strong, since G = the Good.
  - T5 weak-moderate: explains LP as good, but no selection reasoning.
  - T4 weak. T3 not addressed.
  - Note: "life-permitting" ≈ "value-permitting" is needed. The source claim's life-centredness isn't automatic.

### 4.4 Tim Mulgan: ananthropocentric purposivism
- Mulgan 2015, *Purpose in the Universe: The Moral and Metaphysical Case for Ananthropocentric Purposivism*, OUP [verified: https://academic.oup.com/book/12633; NDPR https://ndpr.nd.edu/news/purpose-in-the-universe-the-moral-and-metaphysical-case-for-ananthropocentric-purposivism/].
- Thesis: "there is a cosmic purpose, but humans are irrelevant to that purpose" [verified: NDPR, Seachris].
- Structure [verified: NDPR; OUP blurb via snippet]:
  - Theist arguments for a purpose: explananda S (why something), FL (friendly to life), MDP (mystical doxastic practices).
  - Atheist arguments against a *human-centred* purpose: evil, diversity, scale of the universe.
  - G*: personal or impersonal cosmic source, not caring for humans.
- Multiverse considered among naturalist alternatives [verified: NDPR]; reply's details [check].
- Whether the purpose concerns life in general or something else entirely: unclear from reviews [check primary text].
- Reviews: Seachris (NDPR, theist), Forrest 2017 (Phil Quarterly), Rennick 2017 (AJP), Egerstrom 2017 (Utilitas) [verified via search snippets].
- Objections (Seachris) [verified: NDPR]:
  - the "capacities argument" is unstable, since it would make any finite being irrelevant;
  - truncated timeline (redemption);
  - evidential weightings disputed.
- Relevance to T1–T6:
  - T1, T2 yes. T5 yes via FL.
  - T6 contested: an indifferent purpose is a poor object of gratitude.
  - T3 interesting: MDP is an explanandum, so mystical practice is treated as evidence.
  - T4 unclear.
  - Useful foil: shows fine-tuning can support purpose without anthropocentrism. Life-centredness then needs separate support.

### 4.5 Cosmological natural selection (CNS) and life-driven variants
- Common structure: universes reproduce; constants inherited with small mutations; differential reproduction.
  - Fine-tuning explained by selection, *not* by observer selection.
  - Only family that literally links *evolution* (T4) with cosmology (T5).

#### 4.5.1 Smolin: fecund universes
- Smolin 1992, "Did the universe evolve?," Class. Quantum Grav. 9: 173–191; 1997, *The Life of the Cosmos*, OUP [verified: Smolin refs in https://ar5iv.labs.arxiv.org/html/hep-th/0612185].
- Thesis:
  - Black holes spawn baby universes, with constants slightly altered.
  - Universes that make more black holes have more descendants.
  - So typical universes have near-maximal black hole production.
- Life link [verified: ar5iv hep-th/0612185]:
  - Massive stars form in giant molecular clouds, which are cooled by CO and shielded by carbon dust and ice.
  - So black hole production needs carbon chemistry.
  - Smolin frames the target as stars plus carbon chemistry, not intelligent life.
  - Calls CNS "the only explanation ever offered for this fact that is not anthropic."
  - Life is a by-product of black hole fitness.
- Predictions (Smolin 2006) [verified: ar5iv hep-th/0612185]:
  - neutron star upper mass ~1.6 M☉ (kaon condensate);
  - single-field inflation;
  - little early star formation without carbon.
  - Note [memory] [check]: neutron stars of ~2 M☉ were measured from 2010 on (e.g. PSR J1614−2230). This seems to refute the 1.6 M☉ prediction, unless the kaon-condensate premise is dropped.
- Status vs anthropics: Smolin 2006, "The status of cosmological natural selection," arXiv hep-th/0612185. Argues CNS gives falsifiable landscape physics *without* the anthropic principle [verified: arXiv abstract https://arxiv.org/abs/hep-th/0612185].
- Objections:
  - Rothman & Ellis 1993, "Smolin's natural selection hypothesis," QJRAS 34: 201–212. Parameter changes could raise black hole counts, or leave them insensitive [verified via snippet; ref verified in Smolin 2006].
  - Harrison 1995, Silk 1997, Rees 1997: tweaks raising black hole number. Smolin: "too naive analyses of astrophysical processes" [verified: ar5iv].
  - Vilenkin 2006, "On cosmic natural selection," arXiv hep-th/0610051. A larger Λ raises black hole formation via de Sitter quantum nucleation, which falsifies maximisation [verified: https://arxiv.org/abs/hep-th/0610051].
    - Smolin's reply: relies on unreliable IR/UV quantum-gravity assumptions and a 60-orders-of-magnitude extrapolation. Restrict the ensemble [verified: ar5iv].
  - Susskind 2004 (hep-th/0407266) [verified via snippet]:
    - Eternal inflation is a more efficient reproducer, so Smolin's logic predicts maximal Λ.
    - Also needs only small parameter changes at the bounce.
  - Linde: eternal inflation swamps the ensemble. Smolin: take the subensemble with many black-hole ancestors [verified: ar5iv].
  - Vaas 2002 (arXiv gr-qc/0205119; 1998 talk) [verified: https://arxiv.org/abs/gr-qc/0205119]:
    - life and black holes need not be linked, so life is an epiphenomenon;
    - weak Darwinian analogy: no environment, no competition;
    - unfalsifiable.
  - Heredity mechanism unknown; requires quantum gravity bounce [memory; also general].
- Relevance to T1–T6:
  - T1: a real process. T2 yes. T4: evolutionary *form*, but life is incidental.
  - T5: explains LP without observers. Arguably *anti*-T5 for any life-centred G, because it screens off.
  - T6 very weak: nobody reveres black-hole fecundity.
  - Good test case for C1 vs selection: it predicts an optimum, for black holes.

#### 4.5.2 Crane: meduso-anthropic principle
- Crane 1994, "Possible implications of the quantum theory of gravity: an introduction to the meduso-anthropic principle," arXiv hep-th/9402104 [verified: https://ar5iv.labs.arxiv.org/html/hep-th/9402104 (via snippet)].
- Thesis: advanced civilisations make black holes on purpose, so they are part of the universe's reproductive cycle. Synthesis with Smolin's conjectures. Name from the jellyfish life cycle (medusa stage) [verified via snippet].
- Life is no longer incidental. Intelligence is a reproductive organ.
- Self-described as speculative. Reception: "close to science fiction" [verified via snippet].
- Relevance: T4 + T5 tightly linked. T2 yes. T6 weak, though see Gardner and Vidal.

#### 4.5.3 Gardner: Selfish Biocosm
- Gardner 2000, "The selfish biocosm," Complexity 5(3): 34–45 [verified via Crossref snippet]; *Biocosm*, 2003 [verified via snippet]; 2005, "The physical constants as biosignature: an anthropic retrodiction of the Selfish Biocosm hypothesis," Int. J. Astrobiology [verified: https://resolve.cambridge.org/core/journals/international-journal-of-astrobiology/article/physical-constants-as-biosignature-an-anthropic-retrodiction-of-the-selfish-biocosm-hypothesis/D6C434B74DB849F28ABC7A90A64C6089].
- Thesis:
  - Highly evolved intelligences spawn baby universes.
  - Constants act like DNA, a template for life-friendly offspring.
  - Life-friendliness is "incidental consequences of a cosmic replication cycle" [verified via snippet].
- Argument: LP constants are a "biosignature," so they are retrodicted by SB. Pitched as an alternative to the weak-anthropic plus landscape explanation [verified: IJA abstract via snippet].
- Uses observation selection? Rejects WAP as sufficient. Replaces it with a lineage explanation.
- Objections:
  - Gardner was a lawyer-author, not a cosmologist. Admits much is speculative [verified via snippet: Leonardo review https://www.leonardo.info/reviews_archive/jun2004/bioc_harle.html].
  - Regress: the first LP universe still needs explaining [memory; general].
  - Physics of universe-making unknown.
  - Kurzweil-style transhumanist framing ("intelligent life is the architect of the universe") [verified title: kurzweilai.net].
- Relevance to T1–T6:
  - T4 + T5 strong: life is the *cause* of LP.
  - T2 yes, but past intelligences are agents: a "guy in the sky" demoted to ancestors.
  - T6: Gardner gives quasi-religious significance [memory] [check].

#### 4.5.4 Vidal: cosmological artificial selection (CAS)
- Vidal 2014, *The Beginning and the End: The Meaning of Life in a Cosmological Perspective*, Springer Frontiers [verified: arXiv 1301.1648 with DOI 10.1007/978-3-319-05062-1].
- Thesis [verified: arXiv abstract]:
  - fine-tuning is a "conjecture";
  - proposes "artificial cosmogenesis" as a research programme;
  - compares CNS with the broader CAS;
  - ultimate good = "infinite continuation of the evolutionary process."
- CAS: intelligent life eventually engineers offspring universes, fine-tuning them. This could rescue life from heat death [verified: Vaas commentary via snippet].
- Vidal insists CAS is naturalistic and concedes epistemological, logical and metaphysical difficulties [verified via snippet: arXiv 1301.1648].
- Objections:
  - Vaas 2012, "Cosmological artificial selection: creation out of something?," Found. Sci. 17: 25–28 [verified via snippet: https://link.springer.com/doi/10.1007/s10699-010-9218-3].
  - Vidal reply: "Fine-tuning, quantum mechanics and cosmological artificial selection," same issue [verified via snippet].
  - Regress / first-universe problem [memory]. Feasibility of universe-making [memory].
- Relevance to T1–T6:
  - T4 + T5 strongest structural fit: evolution of life → fine-tuning of offspring.
  - T6: Vidal's "ultimate good" is evolutionary continuation. A naturalised object of value.
  - T2 yes, but the engineers are agents.
  - T3 none.

#### 4.5.5 Anthropics within CNS/CAS (own gloss, [check] against lit)
- CNS weights universes by descendants. Observer-weighting is then a separate step.
- Under CAS, P(LP) is high *and* observers are common in fertile lineages. SIA and SSA may differ on typicality.
- Q2 hook: does CNS/CAS make "we are in an LP universe" confirm the lineage hypothesis more under SIA than under SSA?

### 4.6 Pantheist / panentheist uses of fine-tuning
- Leslie: explicit pantheism of infinite minds, value-driven (4.3) [verified: Steinhart].
- Goff 2025: "pantheistic God of limited power" (4.1) [verified].
- Hunt 2025, "God, fine-tuning and the multiverse: an argument from pantheism," AGATHEOS (Euro. J. Phil. Religion, publicera.kb.se) [verified via snippet: https://publicera.kb.se/aejpr/article/view/47929/51734]. Author's first name [check].
  - Bayesian. The multiverse doesn't undercut fine-tuning; Abrahamic theism does no better.
  - Pantheism read through integrated information theory explains fine-tuning better.
- Religious Studies 2026 special issue "Panpsychism and Pan(en)theism" includes Lewis, Barnes & Goff [verified].
- Steinhart: axiarchic polytheism / pantheism [verified].
- Older: Barrow & Tipler 1986, *The Anthropic Cosmological Principle*; Tipler's Omega Point; Wheeler's participatory anthropic principle [memory]. The latter fits C3. Snoke mis-cites Barrow & Tipler's title as "The Cosmological Anthropic Principle."
- Mark Johnston, *Saving God: Religion after Idolatry*, Princeton 2009 [verified: NDPR https://ndpr.nd.edu/reviews/saving-god-religion-after-idolatry/].
  - Panentheist "Highest One," inseparable from Nature. Creatures as manifestations. "Legitimate naturalism." Anti-supernaturalism; idolatry = projecting human wants onto God [verified: NDPR, Baker].
  - Fine-tuning / anthropics: none, per the review [verified: NDPR]. Evolution only in passing.
  - Relevance: T1, T2, T6 strong. T3 partly ("Samplers of Presence"). T5 none. Model for T6 without T5.
  - Baker's objection: panentheism collapses into pantheism, or God becomes causally idle under causal closure [verified: NDPR].
  - Other critiques: Bishop 2012, EJPR critical notice; Chignell & Zimmerman, Christianity Today [verified via snippet].

## 5. Summary table

| Position | Personal agent? | Uses fine-tuning? | Uses observation selection? | Tied to life/evolution? | Fit with source claim |
|---|---|---|---|---|---|
| Classical design (Collins, Swinburne) | yes | yes, central | rejects OSE deflation (firing squad) | aims at embodied life; no evolution link | poor: fails T2 |
| Multiverse + WAP | no G | yes | yes, central | no | none: G eliminated (C4-ish) |
| Goff: cosmopsychism / limited god | mind-like, limited; borderline | yes, central | rejects OSE deflation; uses IGF vs multiverse | life as aim; evolution as the method | good on T1, T5, T6; borderline T2; weak T3, T4 |
| Nagel: natural teleology | no | marginal [check] | implicitly rejects "accident" | strong: biased toward life and mind | good on T1, T2, T4; weak T5, T6 |
| Leslie: extreme axiarchism | infinite divine minds (Neoplatonic) | yes (*Universes*) | yes: firing squad, anti-IGF | weak | T6 strong; T2 ambiguous; T4 weak |
| Rescher / Rice: axiology | no / "abstract God" | minor | no | no | T2, T6 ok; T5 weak |
| Mulgan: AP | open (personal or impersonal) | yes (FL) | discusses multiverse [check] | not human-centred; life role unclear | T5 yes; T6 strained; T3 via mysticism |
| Smolin: CNS | no | yes: explains it | replaces OSE | evolutionary form; life incidental | T4 form only; T5 by screening; T6 nil |
| Crane: meduso-anthropic | civilisations (agents) | yes | replaces | yes: intelligence reproduces universes | T4 + T5 linked; T6 weak |
| Gardner: Selfish Biocosm | past intelligences | yes | rejects WAP as sufficient | yes, strong | T4 + T5 strong; T2 shifted; T6 weak |
| Vidal: CAS | future/past intelligences | yes (calls it a conjecture) | partly | yes, strongest; value = evolution | T4, T5, T6-ish; no T3 |
| Hunt: pantheism via IIT | no (pantheist) | yes | Bayesian; anti-multiverse | via consciousness (IIT) | T1, T2, T5, T6 claimed [check] |
| Johnston: Highest One | no (panentheist) | no | no | marginal | T1, T2, T6, part T3; no T5 |

## 6. Strongest anti-T5 arguments (steelmanned)

- A1 Screening by observation selection (Sober-style, best version).
  - Restrict to G's that don't change P(observers exist). E.g. G = "life energy" accompanying any life.
  - Then P(we observe LP | G) = P(we observe LP | ¬G) = 1.
  - The firing squad doesn't help: the rescue there works only for hypotheses that raise P(survival).
  - So: any "accompanying" G (C2-type) is unconfirmable by fine-tuning under *every* self-location rule.
  - Cost: T5 is evidential only for G's that act on cosmic parameters.
- A2 Dilemma of the life-target (Snoke; Donahue's "specific demon").
  - For P(LP | G) ≫ P(LP | ¬G), G must single out the LP region.
  - Horn 1: G represents or aims at that region → it is mind-like (Goff). Strains T2.
  - Horn 2: G is a brute law "constants ∈ LP region" → the prior of such a law ≈ the measure of the LP region. Bayesian Ockham cancels the gain.
  - Escape needed: a *simple* principle that entails LP, e.g. "maximise value" (axiarchism) or "maximise reproduction" (CNS). Then argue simplicity independently.
  - Formalisable: description-length prior on law-space. A good W3 target.
- A3 Normalizability (McGrew et al.; Colyvan et al.).
  - With no measure there is no likelihood, so no evidential T5 of any kind.
  - Symmetric: also kills the multiverse argument and design.
  - Steelman: parametrisation dependence (Λ vs log Λ) flips verdicts. Results need robustness across measures.
- A4 Physical alternatives absorb the likelihood.
  - Landscape + eternal inflation (+ SIA: Isaacs et al.) or CNS gives P(LP) ≈ 1 among observed universes.
  - Even if IGF bites (White, Goff), CNS doesn't face IGF: our universe is a descendant, so the lineage raises P(*this* universe LP).
  - So the best non-observer explanation of LP is a reproduction process. It satisfies T2 but fails T6. G is not needed.
- A5 Suboptimality.
  - Adams 2019: the universe could be more habitable. Life is sparse in space and time; mostly lifeless cosmos (Mulgan's scale argument).
  - A life-aimed G predicts the optimum; selection predicts the edge or merely adequate (`docs/status.md` D1).
  - Data so far look like "adequate, not optimal" [verified: SEP on Adams].
  - CNS: optimised for black holes, with life as a side effect (Vaas).
- A6 Indexical necessity is cheap (Q1).
  - "Necessarily had to support life" is Kaplanian a-priori-contingent (see note 001).
  - Any G making it *nomically* necessary inherits A2's prior cost, and invites "why that law?"
- A7 Third-person evidence, first-person access (T3 gap).
  - Fine-tuning evidence concerns early-universe parameters. Nothing in it predicts that G is "tunable into."
  - Even a confirmed G (a parameter-setting principle) has no phenomenological signature. T5 and T3 pull apart.
- A8 T6 trade-off.
  - The more deserving of worship (value-responsive, purposive), the more agent-like: T2 strain.
  - The less agent-like (law, process), the less worship-worthy: T6 fails.
  - Goff and Leslie sit at the agent end; Smolin at the process end. No published view clearly sits in the middle.

## 7. Open questions

- O1 Is there a non-agent G with a prior not penalised by A2? Candidates: axiarchic "maximise value"; CNS-like "maximise reproduction"; IIT-type "maximise integration" (Hunt). Can description-length priors be made precise?
- O2 Does CAS (Gardner/Vidal) give T4 ∧ T5 jointly with a non-trivial likelihood ratio? What is its regress cost for the first universe?
- O3 How do SSA vs SIA vs FNC treat CNS/CAS ensembles weighted by descendants rather than observers? Link to Q2 and note 001 §2.
- O4 Is Goff's asymmetric use of the "this universe" evidence consistent? IGF against the multiverse, but not against cosmopsychism. Test: is P(this universe LP | cosmopsychism) defined without an "essential" tie?
- O5 Fine-tuning for *life* vs *observers* vs *carbon chemistry* vs *black holes*. Which target does each G predict? (D1 "optimum vs edge" in status.)
- O6 Biological fine-tuning (origin of life; Koonin 2007 per Snoke) as a separate datum for T4-type G [check Koonin refs].
- O7 Mulgan's mystical-practice datum (MDP): the only route found where T3 evidence enters the same Bayesian ledger as fine-tuning.
- O8 Did Nagel engage fine-tuning in *Mind and Cosmos*? Did Leslie 1989 frame "God" as Neoplatonic value? Primary-text check needed.
- O9 Has anyone checked Smolin's 1.6 M☉ prediction against ~2 M☉ pulsars in print, and what was Smolin's response? [check]

## 8. Bibliography (with URLs where checked)

- Adams, F. C. 2019. "The degree of fine-tuning in our universe – and others." Physics Reports 807. [via SEP]
- Barnes, L. A. 2012. "The fine-tuning of the universe for intelligent life." PASA 29(4). [via SEP]
- Barnes, L. A. 2020. "A reasonable little question: a formulation of the fine-tuning argument." Ergo 6. [via SEP]
- Barrow, J. D. & Tipler, F. J. 1986. *The Anthropic Cosmological Principle*. OUP. [memory]
- Bradley, D. J. 2009. "Multiple universes and observation selection effects." APQ 46. [via SEP]
- Chan, ? & Chan, ? 2024. "On Philip Goff's case for agentive cosmopsychism." IJPR 96. https://repository.eduhk.hk/en/publications/on-philip-goffs-case-for-agentive-cosmopsychism/ [first names check]
- Collins, R. 2009. "The teleological argument." In Craig & Moreland (eds.), *Blackwell Companion to Natural Theology*. [via SEP]
- Colyvan, M., Garfield, J. L. & Priest, G. 2005. "Problems with the argument from fine-tuning." Synthese 145(3). [via SEP]
- Crane, L. 1994. "Possible implications of the quantum theory of gravity: an introduction to the meduso-anthropic principle." https://arxiv.org/abs/hep-th/9402104
- Donahue, M. K. 2025/2026. "Of simulations and conscious universes: explaining fine-tuning without God." Can. J. Phil. 55(5–6): 484–501. https://www.cambridge.org/core/product/25F08274C9B7FB3859A13405B938D09C/core-reader
- Draper, K., Draper, P. & Pust, J. 2007. "Probabilistic arguments for multiple universes." PPQ 88(3). [via SEP]
- Friederich, S. 2019. "Reconsidering the inverse gambler's fallacy charge against the fine-tuning argument for the multiverse." J. Gen. Phil. Sci. 50. [via SEP]
- Friederich, S. 2021. *Multiverse Theories: A Philosophical Perspective*. CUP. [via SEP]
- Friederich, S. "Fine-Tuning." SEP. https://plato.stanford.edu/entries/fine-tuning/
- Gardner, J. N. 2000. "The selfish biocosm." Complexity 5(3): 34–45. [Crossref via snippet]
- Gardner, J. N. 2003. *Biocosm*. [via snippet; publisher check]
- Gardner, J. N. 2005. "The physical constants as biosignature." Int. J. Astrobiology. https://resolve.cambridge.org/core/journals/international-journal-of-astrobiology/article/physical-constants-as-biosignature-an-anthropic-retrodiction-of-the-selfish-biocosm-hypothesis/D6C434B74DB849F28ABC7A90A64C6089
- Goff, P. 2019. "Did the universe design itself?" IJPR 85(1): 99–122. https://dc2.philarchive.org/rec/GOFDTU
- Goff, P. 2023. *Why? The Purpose of the Universe*. OUP. https://academic.oup.com/book/47090
- Goff, P. 2024. "Is the fine-tuning evidence for a multiverse?" Synthese 204, art. 3. https://dc2.philarchive.org/rec/GOFITF
- Goff, P. (Aeon essay). "Why our universe can have cosmic purpose without God." https://aeon.co/essays/why-our-universe-can-have-cosmic-purpose-without-god [date check]
- Hacking, I. 1987. "The inverse gambler's fallacy: the argument from design." Mind 96(383). [via SEP]
- Hoyle, F. et al. 1953. "A state in C12 predicted from astrophysical evidence." Phys. Rev. 92. [via SEP]
- Hunt, ? 2025. "God, fine-tuning and the multiverse: an argument from pantheism." AGATHEOS. https://publicera.kb.se/aejpr/article/view/47929/51734 [author check]
- Isaacs, Y., Hawthorne, J. & Russell, J. S. 2022. "Multiple universes and self-locating evidence." Phil. Review 131(3). [via SEP]
- Johnston, M. 2009. *Saving God: Religion after Idolatry*. Princeton UP. https://ndpr.nd.edu/reviews/saving-god-religion-after-idolatry/
- Juhl, C. 2005. "Fine-tuning, many worlds, and the 'inverse gambler's fallacy'." Noûs 39(2). [via SEP]
- Juhl, C. 2006. "Fine-tuning is not surprising." Analysis 66(4). [via SEP]
- Juhl, C. 2007. "Fine-tuning and old evidence." Noûs 41(3). [via SEP]
- Koperski, J. 2005. "Should we care about fine-tuning?" BJPS 56(2). [via SEP]
- Kotzen, M. 2012. "Selection biases in likelihood arguments." BJPS 63(4). [via SEP]
- Landsman, K. 2016. "The fine-tuning argument." In *The Challenge of Chance*. [via SEP]
- Leslie, J. 1979. *Value and Existence*. [via Steinhart refs]
- Leslie, J. 1988. "No inverse gambler's fallacy in cosmology." Mind 97(386). [via SEP]
- Leslie, J. 1989. *Universes*. Routledge. [via SEP]
- Leslie, J. 1997. "A Neoplatonist's pantheism." Monist 80(2): 218–231. [via Steinhart refs]
- Leslie, J. 2001. *Infinite Minds: A Philosophical Cosmology*. Clarendon. [via reviews]
- Lewis, G., Barnes, L. & Goff, P. 2025/2026. "Cosmological fine-tuning: the view from 2025." Religious Studies 62(S1): S100–S110. https://www.cambridge.org/core/product/E134326EB1A48C040F593BDAC266AFC2/core-reader
- Manson, N. A. & Thrush, M. J. 2003. "Fine-tuning, multiple universes, and the 'this universe' objection." PPQ 84: 67–83. [via SEP; Palonen]
- McGrath, P. J. 1988. "The inverse gambler's fallacy and cosmology—a reply to Hacking." Mind 97(386). [via SEP]
- McGrew, T., McGrew, L. & Vestrup, E. 2001. "Probabilities and the fine-tuning argument: a sceptical view." Mind 110(440?). [SEP gives 449, check issue no.]
- Monton, B. 2006. "God, fine-tuning, and the problem of old evidence." BJPS 57(2). [via SEP]
- Mulgan, T. 2015. *Purpose in the Universe*. OUP. https://academic.oup.com/book/12633 ; review: https://ndpr.nd.edu/news/purpose-in-the-universe-the-moral-and-metaphysical-case-for-ananthropocentric-purposivism/
- Nagel, T. 2012. *Mind and Cosmos*. OUP. Review: Orr, NYRB 2013, https://www.nybooks.com/articles/2013/02/07/awaiting-new-darwin/
- Palonen, V. 2009. "Bayesian considerations on the multiverse explanation of cosmic fine-tuning." https://arxiv.org/abs/0802.4013
- Price, H. 2007. "Starving the theological cuckoo" (review of Leslie 2001). Spontaneous Generations 1. [via Steinhart refs]
- Puccetti, R. 1993. "Does the universe exist because it ought to?" Dialog 32(4). [via Steinhart refs]
- Rescher, N. 1984. *The Riddle of Existence*. [via Steinhart refs]
- Rescher, N. 2000. "Optimalism and axiological metaphysics." Rev. Metaphysics 53. [via Steinhart refs; volume check]
- Rice, H. 2000. *God and Goodness*. OUP. [bookseller snippets]
- Rothman, T. & Ellis, G. F. R. 1993. "Smolin's natural selection hypothesis." QJRAS 34: 201–212. [via Smolin 2006]
- Smolin, L. 1992. "Did the universe evolve?" CQG 9: 173–191. [via Smolin 2006]
- Smolin, L. 1997. *The Life of the Cosmos*. OUP. [via Smolin 2006]
- Smolin, L. 2006. "The status of cosmological natural selection." https://arxiv.org/abs/hep-th/0612185
- Snoke, D. W. 2024. Review of Goff, *Why?*. BioCosmos 1: 39–41. https://reference-global.com/download/article/10.2478/biocosmos-2024-0003.pdf
- Sober, E. 2003. "The design argument." In Manson (ed.), *God and Design*, 27–54. [via SEP]
- Sober, E. 2009. "Absence of evidence and evidence of absence…" Phil. Studies 143(1): 63–90. [via SEP]
- Steinhart, E. "Axiarchic polytheism." https://www.ericsteinhart.com/articles/onleslie.pdf [venue/year check]
- Stenger, V. 2011. *The Fallacy of Fine-Tuning*. Prometheus. [via SEP]
- Susskind, L. 2004. Cosmic natural selection. https://arxiv.org/abs/hep-th/0407266 [title check]
- Swinburne, R. 2004. *The Existence of God*, 2nd ed. Clarendon. [via SEP]
- Tegmark, M., Aguirre, A., Rees, M. & Wilczek, F. 2006. "Dimensionless constants, cosmology, and other dark matters." PRD 73. [via SEP]
- Vaas, R. 2002. "Is there a Darwinian evolution of the cosmos?" https://arxiv.org/abs/gr-qc/0205119
- Vaas, R. 2012. "Cosmological artificial selection: creation out of something?" Found. Sci. 17: 25–28. https://link.springer.com/doi/10.1007/s10699-010-9218-3
- Vidal, C. 2014. *The Beginning and the End*. Springer. https://arxiv.org/abs/1301.1648
- Vilenkin, A. 2006. "On cosmic natural selection." https://arxiv.org/abs/hep-th/0610051
- Weinberg, S. 1987. Anthropic bound on Λ. PRL. [via SEP; title check]
- Weisberg, J. 2005. "Firing squads and fine-tuning: Sober on the design argument." BJPS 56(4). [via SEP]
- White, R. 2000. "Fine-tuning and multiple universes." Noûs 34(2): 260–267. [via SEP]
