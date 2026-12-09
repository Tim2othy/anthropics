# 003: Limitation theorems for anthropic reasoning about God, existence, consciousness

Status: draft v1, 2026-12-09, Opus 5.5 (orchestrator). Red-team pending. Lean status per theorem is listed below.
Depends on: 001, 002, debates/ssa_vs_sia/verdict.md.

## 0. Framework (F)

- W = set of possible worlds (finite in §1–6; infinite in §7).
- A **hypothesis** H = prior weight P(H) + distribution D_H over W. (Possibly a generator program; see note 004.)
- Each world w has count profile c(w) = (n_E(w), n_R(w)):
  - n_E = observer-moments with my total evidence E;
  - n_R = reference-class size.
- **Count-based rule** (CBR): likelihood L_f(H) = E_{w∼D_H}[f(c(w))] for some f ≥ 0.
  - SIA: f = n_E. SSA_R: f = n_E/n_R. Existence-only / deterministic FNC: f = 1[n_E>0].
  - FNC with random detail: f = 1 − (1−ε)^{n_E}.
  - All four rules from the debate are CBRs.
- **General evidential rule** (GER): L(H) = E_{w∼D_H}[g(w)] for any g: W → ℝ≥0.
  - g may depend on anything about the world: counts, contents of experiences, physics.
  - Every CBR is a GER.

## I1. Count-profile invariance (mechanism-blindness)

- Statement: if D_H and D_H′ induce the same distribution over count profiles c, then L_f(H) = L_f(H′) for every CBR f.
- Proof: L_f depends on D_H only through the pushforward c_*D_H.
- Consequences:
  - Teleology vs selection, God vs multiverse, design vs brute law: if they agree on the distribution of (n_E, n_R), anthropic evidence can't separate them, under any principle.
  - An accompanying G (one that doesn't change counts, like C2) gets a factor of exactly 1.
- Lean: target `count_profile_invariance` (agent assigned).

## I2. The mimic theorem: no evidence ever favours God over its Godless twin

- Def: for any hypothesis G, its **mimic** M_G is the hypothesis with D_{M_G} := D_G, read as brute law or brute chance, with no God.
- Theorem: for every GER g, L(G) = L(M_G). Hence P(G | E) / P(M_G | E) = P(G) / P(M_G).
- Corollary (ceiling): P(G | E) ≤ P(G) / (P(G) + P(M_G)) for all evidence E, anthropic or not.
- **Dilemma corollary (D-God).** Any God-hypothesis is one of these:
  - (a) It is individuated by its world-distribution. Then "God exists" is evidentially just the claim "the true distribution is in class 𝒢". The word "God" adds a label, not a prediction. All evidential work concerns the distribution class.
  - (b) It is not individuated by its world-distribution, so it makes a difference to nothing in W. Then no evidence of any kind bears on it.
- So **anthropics can never prove God exists beyond the prior ratio against God's own mimic.** Nor can any other evidence. The only lever is the prior P(G) : P(M_G).
- The anthropic content of the God question is therefore entirely: (i) which distribution class is true, and (ii) the prior comparison G vs M_G. Note 004 handles (ii) with a description-length prior, which turns it into a question about *descriptions*, not existence.
- Objection to log: "God could be the *reason* the distribution holds; the mimic leaves it unexplained." Reply: explanation-as-evidence only works through priors (simplicity, naturalness). That's exactly where note 004 puts it.
- Lean: target `mimic_posterior_ratio` (agent assigned).

## I3. Specific Gods are refutable; God-in-general is not

- Let 𝒢 = {G_θ} be a family of God-hypotheses, each with its own distribution.
- A specific G_θ predicting e.g. maximal observer counts can get likelihood ≪ its rivals.
  - Example: fecund God vs Fermi silence under SSA-broad; vs Adams-suboptimality under any rule (D1).
- But for every G_θ, M_{G_θ} has equal likelihood (I2). And the class "some G_θ" includes G_θ whose distribution matches the best non-God hypothesis.
- Statement: sup_θ L(G_θ) ≥ L(N) for any non-God N in the closure of the family. So evidence can never push P(𝒢) below its prior share among likelihood-matched hypotheses.
- Slogan: **anthropics can falsify particular Gods (those with sharp count predictions), never God-in-general.**
- Asymmetry worth noting: "life-maximising God" is testable and currently disfavoured (D1). "Life-permitting God" is untestable relative to its mimic.

## I4. The aim without the aimer is always cheaper (personal God dominated)

- Setting: description-length prior P ∝ 2^{−K} over generator descriptions (note 004).
- Personal God description: agent A with values V selects law-set L. Length ≈ K(A) + K(V) + K(L | V, A).
- Impersonal teleology: select L by predicate V directly. Length ≈ K(V) + K(L | V) + c.
- If the agent's choice is a function of V (it optimises V), then K(L | V, A) ≥ K(L | V) − O(1), so personal ≥ impersonal + K(A) − O(1).
- Theorem (informal): **a personal God that chooses by values V is dominated by the impersonal V-selection principle by ≈ K(A) bits** (the cost of specifying the agent machinery).
- Escape routes:
  - (e1) The agent compresses *other* data too (morality, history, miracles, religious experience). Then it's not anthropic evidence.
  - (e2) Swinburne: God = "maximal" being, so K(A) is tiny. That needs K(omni-agent) small. "Maximally good" needs K(good), and the question becomes K(good) vs K(life).
  - (e3) V is not computable.
- This is the life-target dilemma (`lit/fine_tuning_and_god.md`), formalised. It supports T2: anthropic considerations, insofar as they support anything, support aim-without-aimer over a personal God.
- Lean: abstract version with an axiomatised K satisfying subadditivity. Feasible (agent assigned).

## I5. Anthropics cannot explain why there are observers at all (BQ1 limit)

- Every CBR and GER conditions on E, and E entails n_E > 0 somewhere.
- So P(observers exist | E) = 1 under every rule. Anthropic reasoning takes existence as input; it can never output an explanation of it.
- What it *can* do: explain why the observed world has the features that existence requires (selection). Combined with a measure, it can also say which generator/measure our existence supports (note 004).
- Regress (I5b): every anthropic update presupposes a measure μ over worlds or observer-moments.
  - Choosing μ from data needs a hyper-measure.
  - So **the anthropic measure can't be justified by anthropic reasoning alone.**
  - Non-circular constraints that remain:
    - self-consistency (I8);
    - simplicity (a prior choice, not a derivation).
- Consequence for BQ1 ("why do we exist?"): anthropics reduces it to "why is μ what it is / what is the generator?" It can't answer that last question.

## I6. Anthropics sees only the extension of consciousness, never its nature (BQ2 limit)

- Theories of consciousness T, T′ enter CBRs only via the counts they imply: n_E (subjects with my experience) and n_R (reference-class subjects).
- Theorem: if T and T′ agree on n_E(w) and n_R(w) for all w, they're anthropically indistinguishable under every CBR.
  - Under SIA only n_E matters (reference class cancels). So SIA discriminates theories only via "where else does exactly my experience occur" (simulations, copies, BBs).
  - Under SSA-broad, n_R also matters (panpsychism penalty; Standish "ants").
- So **anthropics can, at most, constrain *which systems* are conscious (extension, counts), and only principle-relatively. It can never say *what consciousness is* (intension).**
- Exception, not anthropic per se: content-based evidence (psychophysical harmony) is a GER, not a CBR. It bears on the psychophysical laws via what experiences are like, not via counts. That's the one route to "nature" questions, and it's ordinary evidence about the content of E, not self-location.
- Q5 consequence: "consciousness is weird" can be supported only via harmony-type content data, never via fine-tuning or counting.

## I7. Measure dependence in infinite worlds (no anthropic conclusion without a measure)

- Setting: countably infinite observer-moments. A_E = those with my evidence in region/hypothesis A, B_E similar, both infinite.
- Theorem (rearrangement): for every r ∈ [0,1] there's an enumeration of A_E ∪ B_E whose limiting fraction in A_E is r.
- So in infinite worlds, every SSA/SIA-type conclusion (what fraction of my copies are in A) is fixed by the choice of ordering/measure, not by the world.
- **Anthropic reasoning in an infinite (multi)verse is exactly as informative as the measure, and the measure is not given by anthropics (I5b).**
- Lean: elementary but fiddly. Natural density of a set under an enumeration. Agent assigned as a stretch goal.

## I8. Positive: the self-undermining exclusion (what anthropics CAN do)

- If, under hypothesis H, most E-observer-moments are unreliable (their E was produced by processes uncorrelated with their world, e.g. Boltzmann brains), then H is cognitively unstable: accepting H on evidence E undercuts trust in E (Carroll 2017).
- Rule (exclusion): rational agents assign ~0 to self-undermining H. This is not a CBR. It's a meta-constraint on the measure μ.
- This is the main non-circular constraint on μ (I5b). It gives: μ must make reliable, coupled observers dominate. That is a structural link between anthropics and T4 (observers coupled to their world).
- Strength: weak. It rules out theories, not in.

## 9. What anthropics would need, to be decisive (sufficiency conditions)

For a big question to be answerable anthropically, all of these must be fixed:
- **S1 aggregation rule.** SSA vs SIA vs question-relative.
  - Verdict: undecided; each is Brier-optimal for a different aggregation (`brier_minimizer`).
  - Needed: an argument for which aggregation the question (e.g. "does God exist") demands.
- **S2 measure μ** over worlds / observer-moments, normalisable, valid in infinite settings (I7). Candidate: universal (Solomonoff) prior over generators (UDASSA-like). Needs justification beyond anthropics (I5b).
- **S3 observer predicate φ.** A physical characterisation of "observer / conscious subject", plus its complexity K(φ). Needs a theory of consciousness at least extensionally (I6).
- **S4 law-space.** A normalisable measure over possible laws, or equivalently K(L) and K(L | φ) for our laws L. This determines the fine-tuning information I(L : φ).
- **S5 equivalence-class discipline.** Every God hypothesis must be stated as a distribution class or a description class (I2), or it's evidentially inert.
- If S1–S5 hold, note 004 shows "does an (impersonal) God exist?" reduces to a computable-in-the-limit comparison: I(L : φ) vs K(φ).

## 10. Answers in one line each (current)

- Can anthropics prove God exists? **No.** Not beyond the prior ratio vs God's mimic (I2). Every evidential God question reduces to a question about distributions or descriptions.
- Can anthropics disprove God? **Only specific Gods** with sharp count predictions (I3). The life-maximising variant is currently disfavoured (D1).
- Does anthropics favour a personal God over an impersonal telos? **No. The reverse,** by K(agent) bits (I4).
- Can anthropics explain why we exist? **No.** It takes existence as input (I5). It reduces BQ1 to "what is the measure / generator."
- Can anthropics say what consciousness is? **No.** Only its extension, principle-relatively (I6). Nature questions need content evidence (harmony).
- Can anthropics settle anything in an infinite universe? **Only relative to a measure** (I7).
- What can it do for sure? Exclude self-undermining theories (I8). Confirm "something raised P(life)" over a single indifferent universe (robust result, verdict §3).

## 11. Known weak points (for red team)

- I2 is close to trivial once stated. Its value is the dilemma framing (D-God). Check whether it's in the literature (Sober's "testability" objections to design? Hume?).
- I4 depends on "the agent chooses as a function of V." A libertarian-free-will God escapes, at the cost of the agent compressing nothing.
- I5b: maybe the measure can be fixed by non-anthropic physics (e.g. the Born rule as self-location measure: Sebens–Carroll). Then anthropics inherits it from physics, not circularly.
- I6: GERs that are partly count-based (FNC with content-dependent ε) blur the CBR/content line.
- I7: physics may supply a preferred ordering (causal-patch measures). Then the theorem shows dependence on that physics, not arbitrariness.
