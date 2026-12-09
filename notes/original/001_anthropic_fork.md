# 001: The anthropic fork (first-pass analysis of T5)

Status: draft, first session (2026-12-09). Claude Opus 5.5.
Not yet checked against the lit notes. Claims marked [check] need a source or a proof.
Toy numbers: `formal/toy_models.py`.

## Summary

- The "necessarily" in the source claim is Kaplan-style **a priori but contingent**, like "I am here now." On its own it can't carry metaphysical weight.
- So a non-trivial T5 has to go one of two ways:
  - **evidential** (our existence confirms G), or
  - **constitutive** (G is the observer–world coupling that every perspective presupposes).
- The evidential route forks by self-location principle:
  - SSA-narrow / FNC: existence confirms only "life-permission somehow." It ties G with the multiverse.
  - SIA: existence confirms "most observers." The verdict depends on arbitrary size parameters; infinite hypotheses take over.
  - SSA-broad: can *penalise* life-rich worlds where observers like us are rare.
- The evidential route has **empirical content**. Teleology/fecundity and multiverse-plus-selection predict different things (optimum vs edge; abundance vs silence). The preliminary evidence leans toward selection [check].
- The constitutive route is robust but thin. T6 (why call it "God") becomes the weak point.
- Four candidate "solutions" C1–C4 below. The rest of the project should try to kill each one.

## 1. Q1: which kind of necessity?

The sentence "we find ourselves in a universe that necessarily had to be capable of supporting life" has three readings:
- **De re (metaphysical):** the universe could not have been life-hostile.
  - Not supported by anthropics. Physics treats the constants as contingent, or at least doesn't show they're necessary.
- **De dicto conditional:** necessarily, if there are observers, their universe supports them.
  - Trivially true. Analytic.
- **Indexical / Kaplanian:** "the universe *I* am in supports life."
  - Same profile as "I am here now" (Kaplan, *Demonstratives*, 1977/1989): true in every context where it's used, so a priori; yet contingent, because the content could have been false.
  - Any observer can know it without looking. It is still a contingent fact about the cosmos.
- Diagnosis: the *felt* necessity is the Kaplanian kind. It is real, but it's a fact about the form of any perspective. It isn't a fact about the cosmos's aims.
  - [check] whether the anthropic literature already frames WAP in exactly Kaplan's character/content terms. Likely partly. Search "anthropic principle" + "a priori" + "contingent" + Kaplan.
- Consequence: T5 can't come from the necessity alone. It needs either evidence (§2) or a constitutive story (§4).

## 2. Evidential route: formal setup

- Finite set of worlds W. Prior P(w).
- n_E(w) = number of observer-moments in w with my total evidence E.
- n_R(w) = size of the reference class R in w, with R ⊇ observers with E.
- A G-hypothesis is a set of worlds, or a world-generating process.

The four rules, as weights on w after learning "I exist with E":
- SSA, reference class R: weight P(w) · n_E(w)/n_R(w).
- SSA-narrow (R = E-observers): weight P(w) · 1[n_E(w) > 0].
- SIA: weight P(w) · n_E(w).
- FNC (Neal 2006): weight P(w) · P(some observer in w has E). With deterministic contents this equals SSA-narrow. With random detail it's ≈ 1 − (1−ε)^{n(w)}, so SIA-like for small n and saturating for large n.

Likelihood ratios for G vs ¬G:
- **Λ_∃** (SSA-narrow, FNC) = P(n_E>0 | G) / P(n_E>0 | ¬G).
  - Bounded above by 1 / P(n_E>0 | ¬G).
- **Λ_SIA** = E[n_E | G] / E[n_E | ¬G].
  - Unbounded. Any hypothesis with infinitely many observers swamps every finite one.
- **Λ_SSA,R** = E[n_E/n_R | G] / E[n_E/n_R | ¬G].
  - Can be < 1 for a G that makes the universe teem with life unlike us.
- These are elementary. Still worth Lean-checking as the "statement files" of the project (see roadmap W3).

## 3. Which G-hypotheses, and what each rule says

Hypotheses (toy model in `formal/toy_models.py`):
- S0: single universe, indifferent laws. Life-permitting with chance p_ft ≪ 1 (fine-tuning).
- M: multiverse, indifferent laws. Some universe is life-permitting with chance ≈ 1.
- Gp: "life-permission law." The laws are guaranteed life-permitting, with no further bias. A weak teleology.
- Gf: "fecundity law / life energy." The world-process is biased toward abundant life. Strong teleology. Closest to the source claim's "life energy."

Results:
- Existence-only (Λ_∃):
  - S0 is crushed by a factor of ~p_ft.
  - M, Gp, Gf tie.
  - **Existence alone can't tell selection from teleology.** This is Leslie's disjunction, made exact. [check: Leslie, *Universes* 1989]
- SIA:
  - Ranks by expected observer count.
  - M beats Gf iff N_multi · p_ft > fecundity boost. Both sides are arbitrary.
  - Infinite multiverses always win.
  - So the SIA verdict on T5 is hostage to free parameters and to the measure problem.
- SSA-broad:
  - A Gf whose abundant life is mostly non-human-like lowers the fraction n_E/n_R, so Gf is *disconfirmed*.
  - Odd but real: on SSA, a cosmos full of life-energy makes *our* existence less expected.
- Inverse-gambler debate (Hacking 1987; White 2000):
  - "*This* universe is life-permitting," with "this" rigid, doesn't confirm M.
  - Centered self-location does confirm M.
  - So the debate ≈ rigid designation vs centered evidence. [check] whether this is stated in the literature (Bradley? Manson & Thrush?).

## 3b. Discriminators beyond existence: T5 becomes empirical

Since existence ties M with Gp/Gf, the further evidence decides:
- **D1. Optimum vs edge.**
  - Gf predicts constants near the *life-maximising* point.
  - M + selection predicts constants *typical among life-permitting values*. Often that means near an edge of the window where the prior measure piles up.
  - Weinberg 1987 predicted Λ this way, roughly in line with the later observed value [check].
  - Several authors argue our universe is *not* maximally habitable (Adams 2019; Sandora et al. multiverse-habitability series 2022–) [check].
  - → evidence against strong Gf. Weak Gp is untouched.
- **D2. Abundance vs silence.**
  - Gf predicts abundant observers.
  - Fermi silence and Carter's hard-steps model suggest intelligent life is rare [check: Snyder-Beattie et al. 2021].
  - Under SIA this is sharp: SIA + silence ⇒ Great Filter ahead (Grace; Olum) [check].
- **D3. Typicality of when we exist.**
  - Most habitable time may lie in the far future, around red dwarfs (Loeb et al. 2016 "Relative likelihood for life as a function of cosmic time") [check].
  - Being early is evidence against "the universe maximises life-hosting," on many measures.
- Preliminary verdict:
  - Strong fecundity-G (C1-strong) faces three empirical headwinds.
  - Weak Gp survives, but Gp predicts nothing beyond what M also predicts. That doesn't make it false, but it's evidentially idle.
  - Needs full checking. This is the most "publishable" thread: the source claim turned into testable predictions.

## 4. Constitutive route

Idea:
- G isn't a hypothesis that existence confirms.
- G *is* the organism–world coupling that every observation presupposes.
- Anthropics shows this coupling is present in **every possible perspective** (Kaplanian necessity, §1).

Formulation C2 ("transcendental coupling"):
- G = the relation of a self-maintaining living system to an environment that sustains it and that it models. (Autopoiesis / enactivism / FEP vocabulary; see lit note `life_and_naturalistic_god.md` once written.)
- T1: the coupling relation is real.
- T2: not a person.
- T3: it's always present but usually in the background. Contemplative attention can foreground it. That gives a candidate precise sense of "tuning in."
- T4: built in. Observers are organisms. [check: is every possible observer an organism? AI observers? Boltzmann brains?]
- T5: Kaplanian. No experience lacks it. That's the precise sense in which "we find ourselves" in a life-supporting world.
- T6: weak point. Why "God" and not "the fact that I'm alive"? Candidates: Tillich's "ground of being" relativised to experience; Spinoza.

Main objections to C2:
- Triviality / deflation: it renames the obvious.
- Boltzmann brains and AI minds: observers that aren't organisms in an ecology break T4. Either restrict "observer" or weaken G.
- T6 may just be stipulation.

## 5. Candidate solutions to test (kill list)

- **C1 Fecundity/teleology (evidential).**
  - G = a law or tendency biasing reality toward life.
  - Substantive and testable. D1–D3 currently lean against the strong form [check].
  - The weak form (Gp) is idle against M.
- **C2 Transcendental coupling (constitutive).**
  - Robustly true. T5 only Kaplanian. T6 contested.
- **C3 Observer-first metaphysics.**
  - The world's regularities are derived from observer-state statistics (Müller 2020 "Law without law"; QBism; Wheeler).
  - Life-permission is then not a coincidence but built in by construction.
  - Speculative. Needs the physics lit note.
- **C4 Deflation.**
  - No G. The felt anthropic significance is the Kaplanian a-priori-ness misread as metaphysical necessity, plus selection.
  - This is a legitimate final answer: it would "solve" the problem negatively.
- Hybrids are likely. E.g. C4 for T5 plus C2 for T1–T4: "the anthropic link is an illusion of necessity, but the coupling it points at is real and is what people tune into."

## 5b. Revisions after lit review (same session)

- **Prior art:** §2–3 is largely in Isaacs, Hawthorne & Russell 2022 (Phil Review 131(3)).
  - All three rules confirm the multiverse on fine-tuned life.
  - Closed-form Bayes factors: FNC [1−(1−pq)^n]/(pq); SIA n; SSA [1−(1−p)^n]/p.
  - So the M/Gp tie under Λ_∃ is known. Don't claim it as new.
- **D2 correction:** hard-steps rarity (Snyder-Beattie et al. 2021) reverses under SIA, where intelligence comes out common. So D2 is principle-dependent, not a neutral headwind for C1.
  - Mills et al. 2025 (Sci Adv) dispute the existence of hard steps.
- **Life-target dilemma** (`lit/fine_tuning_and_god.md`): G is confirmed only if it raises P(life). Accompanying G's (C2) get nothing under any rule. Made quantitative in note 002 §4.
- **Saturation:** under FNC, a large-universe rival already makes "my data exist somewhere" near-certain. Existence then gives G no extra support. Candidate no-go for Q3.

## 6. Next steps from this note

- Verify every [check] against sources. Merge with the lit notes.
- Lean: state and prove Λ_∃ ≤ 1/P(n_E>0|¬G) and the SSA-broad sign-flip lemma (finite case).
- A proper quantitative D1–D3 assessment from the cosmology literature (Sandora, Adams, Loeb, Weinberg/Martel–Shapiro–Weinberg).
- Steelman C1 against D1: maybe Gf maximises something other than observer count (complexity? diversity? the integral of free-energy throughput?). Each choice gives different predictions. List them.
- C2: decide on a definition of "observer" (organism? any self-model?) and test it against Boltzmann brains and AIs.
