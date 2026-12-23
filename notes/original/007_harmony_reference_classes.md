# 007: Psychophysical harmony × reference classes × self-location rules (gap G1/G2)

Status: draft v1, 2026-12-09, Opus 5.5 (research agent). Red-team pending.
Depends on: 002 §2, §5b (G1/G2); 003 I2, I6, I8; 004 (telos criterion); `lit/consciousness_and_anthropics.md` §1, §8; `debates/ssa_vs_sia/verdict.md` (rules, R5).
Tags: [verified: URL] = checked this session; [verified-lit: URL] = verified by the lit-note session (re-fetch failed here); [memory]; [check]; [derivation] = my algebra, shown here; [guess].
Labels: theorems T7.x, lemmas L7.x, claims H7.x (new, local to this note; promote to `status.md` if adopted).

## 0. Results (one line each)

- **T7.1 Single universe.** No selection explanation of any harmony type, under any rule or reference class: Λ = 1/η_k. Only a Sober-style "condition on r-membership as background" move screens it off.
- **T7.2 SIA.** Reference class cancels, so selection never explains harmony. SIA can only *swamp* it with plenitude: any rival with ≥ 1/η_k times more subjects wins (ψ-multiverse, Saad-style many-subjects ensembles). Caveat to verdict R5.
- **T7.3 CC in a big ψ-ensemble.** Explains every harmony type (saturation). Inherits CC's big-world failure.
- **T7.4 SSA_r in a ψ-ensemble.** Λ = 1/π_r(k), with π_r(k) = share of r-members under k-harmonious laws. This is the only column where the reference class does work.
- **T7.5 π table.** r1, r2: π ≈ η_k for all k (nothing explained). r3 (Gómez-Torrente): explains h1, h2 by construction; h5 ≈ yes; h4 coarse only; **h3 no**.
- **L7.D Valence decomposition.** h3 = h3a ∘ h2: (valence ↔ felt conation) then (felt conation ↔ action). Selection under r3 and natural selection under interactionism (James) can explain the routing h2. **Neither can touch h3a.**
- **H7.V (key claim, refined).** h3a is unexplained by observer selection under every reference class that has an independent justification (I8), under every rule except CC-ensemble and SIA-plenitude. It's explained only if h3a is *necessary* (functionalism, motivational / phenomenal-powers theories of valence). Then there's no datum.
- **H7.M Magnitude is measure-relative.** Lookup-table measure over ψ: residue ≈ T bits (T = number of independently valenced types). Universal prior: residue ≈ 1 bit (polarity) + K(valence-part | rest of ψ). Probably small.
- **BQ2.** Harmony is the I6 exception made concrete. It supports two intensional claims:
  - N1: experience is a function of *functional organisation*. ≈ K(φ_func | physics) bits vs substrate-pegged laws.
  - N2: valence polarity is necessitated by or directed at conative role. Between 1 and T bits.
- **BQ3.** "Harmony" as a predicate on ψ is *identical* to its mimic, Chalmers-style functional psychophysical laws (I2, D-God (a)). A harmony-G gains only the polarity bit(s) over the mimic.
- **Corollary 7.C (shared predicate).** If ψ is a fundamental law stated over a cogniser predicate φ_cog, then fine-tuning's K(φ_obs) discount (002 §4) is already paid inside ψ. The telos=life support rises to ≈ log₂(1/p_ft). This is Schmid's psychonomic harmony, in 004's terms. Tentative.

## 1. Formal setup

### 1.1 Objects
- L = physical laws (fixed throughout, life-permitting). Universe u has physical history x_u and a set C_u of **physical cognisers** (functional observers: integrated world-model + action selection + report). |C_u| = N.
- Each cogniser c has a functional-state trajectory f_c(t) ∈ F. F includes:
  - representational content rep(f);
  - motor command mot(f);
  - conative polarity con(f) ∈ [−1, 1] (approach > 0, avoid < 0);
  - report rep_out(f).
- **Psychophysical law** ψ ∈ Ψ assigns a set of subjects S_ψ(u). Each subject s has:
  - a physical base b(s): a cogniser, a part of one, a gerrymandered aggregate, or a non-cogniser (panpsychism);
  - a phenomenal stream q_s(t), with perceptual content, felt intention int(q), felt conation fcon(q) and valence val(q) ∈ [−1, 1].
- ν = a measure over Ψ (the "indifference" measure). Two cases are tracked throughout:
  - ν_tab: lookup-table measure. Independent assignments per experience type.
  - ν_U: universal prior over ψ-programs given L, P(ψ) ∝ 2^{−K(ψ|L)}.
- Causal regime:
  - EPI = epiphenomenalism / closure. x_u, C_u, f_c don't depend on ψ.
  - INT = interactionism. A downward law δ: Q → motor influence, also contingent.

### 1.2 Harmony types (predicates on a subject s with b(s) = cogniser c)
- **h1 epistemic / perceptual:** content(q_s) ≅ rep(f_c), and rep tracks x_u (structure-preserving; spectrum inversion allowed).
- **h2 volitional:** int(q_s) ≅ mot(f_c). Felt intentions match what the body does.
- **h3 valence:** sign val(q_s) = sign con(f_c), |val| monotone in |con|. Pain bad and avoided; pleasure good and sought.
  - h3a (intra-phenomenal): sign val(q) = sign fcon(q). Felt badness comes with felt aversion.
  - h2′ (h2 restricted to conation): fcon(q_s) ≅ con(f_c).
- **h4 structural / unity:** b(s) = one cogniser's integrated processing unit (not a part, not an aggregate), and the unity of q_s mirrors that integration.
  - h4c (coarse): b(s) contains the integrated world-model.
  - h4f (fine): exact boundaries; no co-located extra subjects.
- **h5 reportive:** rep_out(f_c) about q is true of q_s.
- η_k := ν{ψ : h_k holds for the cogniser-based subjects of ψ}. ψ is a *law*, so harmony is per law, correlated across subjects. Joint η_all ≤ min_k η_k.

**L7.D (decomposition) [derivation].** On valenced episodes: h3a ∧ h2′ ⇒ h3, and h2′ ∧ h3 ⇒ h3a. So **given h2, h3 ⇔ h3a.** Valence harmony = an intra-phenomenal link (h3a) composed with volitional routing (h2).
- INT analogue, h3a-down: δ maps negative-valence q to avoidance output.

### 1.3 Hypotheses about ψ
| id | hypothesis | P(h1) | P(h2) | P(h3a) | P(h4) | P(h5) |
|---|---|---|---|---|---|---|
| H_R | single universe, ψ ∼ ν | η_1 | η_2 | η_3a | η_4 | η_5 |
| H_R^M | M universes, ψ_i ∼ ν iid (ψ-multiverse; Gómez-Torrente's CP-worlds) | per universe as H_R | | | | |
| H_H | harmony-directed: ψ ∼ ν restricted to Ψ_H (G, axiarchy, or brute) | 1 | 1 | 1 | 1 | 1 |
| H_P | physicalism / functionalism (harmony automatic) | 1 | 1 | 1 (analytic) | theory of individuation | 1 |
| H_DF | functional-law dualism (Chalmers: organisational invariance + structural coherence), valence polarity σ unfixed | ≈1 | ≈1 | ½ (ν_U, one law) to 2^{−T} (per-type σ) | ≈1 | ≈1 |
| H_PP | motivational valence / phenomenal powers (Mørch): h3a necessary, rest contingent | η_1 | η_2 | 1 | η_4 | η_5 |
| H_S | Saad ensemble: J principles per cogniser (grains / kinds), each ∼ ν | ≥1 harmonious grain if Jη ≳ 1 | | | | |

- H_DF's σ column is [my reading]. Chalmers's structural coherence fixes structure. I find nothing in it that fixes the polarity of valence [check: TCM ch. 6–7].

### 1.4 Reference classes
- **r1** physical cognisers (one centre per c), whether or not they experience. Under EPI, n_r1 = N for every ψ.
- **r2** any conscious subject: |S_ψ(u)|, including parts, aggregates and micro-subjects.
- **r3** epistemically reliable conscious subjects (Gómez-Torrente's SEPE). Members satisfy h1 ∧ h2 ∧ reliable introspection and conscious reasoning.
- **r4** subjects who can notice and reason about harmony *or its absence*: h1 + introspection + conscious reasoning. No h2 needed: a passive observer can still notice.
- **r5** practically rational conscious agents: r3 ∧ felt conation responds to felt reasons, including valence.

**Non-triviality condition (NT).** A reference class r gives a *non-trivial* selection explanation of h_k only if r's restriction is forced by a principle that doesn't mention h_k.
- Candidate principle: I8 (cognitive instability, Carroll 2017 [verified-lit: https://arxiv.org/abs/1702.00850]). If most subjects with my evidence lack property X, my evidence is unreliable, so accepting the hypothesis is self-undermining.
- Otherwise r_k := {k-harmonious subjects} explains h_k vacuously, for every k.
- Check:
  - r3 passes for h1. If my perceptual experience doesn't track the world, my evidence for any hypothesis is undercut.
  - r3 passes weakly for h2. A passive conscious observer with h1 and no h2 is still reliable. Gómez-Torrente's "testing needs volition" argument is about the *richness* of evidence, not its reliability.
  - r5 **fails** for h3a. "Most subjects like me have anti-hedonic wills" undercuts none of my evidence.

### 1.5 Rules and "explained"
- Count-based rules from the verdict: ρ_SIA = n_E; ρ_SSA,r = n_E/n_r; ρ_CC = 1[n_E > 0]. L(H) = E_H[ρ].
- E_k = "I am a subject whose experience exhibits h_k" (plus the rest of my evidence, held fixed).
- Λ_k := L(H_H)/L(H_R or H_R^M). **Selection explains h_k** :⇔ Λ_k ≈ 1 without H_R gaining extra subjects. **Swamps** :⇔ Λ_k ≤ 1 because the rival has more subjects.

## 2. Theorems

**T7.1 (single universe) [derivation].** Under H_R, a disharmonious ψ gives n_E = 0, so ρ = 0 under every rule. Hence L(H_R) = η_k · ρ(harmonious world) and L(H_H) = ρ(harmonious world).
- So Λ_k = 1/η_k for SIA, SSA_r (any r) and CC.
- Selection needs an ensemble. Same structure as 001's S0 result and the verdict's correction to 002 §1.
- Exception: Sober-style conditioning. Treat "I am an r-member" as background, not evidence [memory: Sober 2003, "The design argument"; contested by Leslie's firing squad, memory]. Then P(h_k | H_R, r non-empty) = 1 for every h_k that r entails. Under r3 that screens h1 and h2, never h3a. So H7.V survives even Sober.

**T7.2 (SIA) [derivation].**
- H_R^M vs H_H^M (same M): n_E ≈ M η_k ē vs M ē. So Λ_k = 1/η_k, for every r (r cancels; verdict: SIA is R-independent).
- H_R^M vs single-universe H_H: Λ_k = 1/(M η_k). **SIA prefers the random ψ-multiverse once M > 1/η_k.** Presumptuous-philosopher structure.
- So under SIA harmony is never *selected*, but always *swampable*. Verdict R5 ("harmony survives SIA") holds only at equal subject counts. Add this caveat.

**T7.3 (CC, ensemble).** If M η_k ≫ 1, P(n_E > 0) → 1 under both hypotheses. Λ_k → 1 for every k and every r. That's verdict R5's CC failure, and it's the same saturation that fails Bostrom's big-world test.

**T7.4 (SSA_r, ensemble) [derivation].** Let M → ∞ under H_R^M. By the law of large numbers:
- n_E/M → η_k ē_k, where ē_k = E[n_E | ψ ∈ Ψ_k];
- n_r/M → r̄ := E_ν[n_r].
- With r̄_k := E[n_r | ψ ∈ Ψ_k], and assuming the composition is the same inside harmonious laws under both hypotheses (ē/r̄_k equal):

  Λ_k = (ē_k/r̄_k) / (η_k ē_k / r̄) = 1/π_r(k),  where π_r(k) := η_k r̄_k / r̄.

- So **selection explains h_k under SSA_r iff π_r(k) ≈ 1, i.e. iff almost every r-member lives under a k-harmonious law.**

**T7.5 (π table, EPI) [derivation].**

| | h1 | h2 | h3 (= h3a given h2) | h4c / h4f | h5 |
|---|---|---|---|---|---|
| r1 | η_1 | η_2 | η_3 | η_4 | η_5 |
| r2 | ≈η_1 | ≈η_2 | ≈η_3 | ≤η_4 (aggregates outnumber) | ≈η_5 |
| r3 | **1** (def.) | **1** (def.) | η_{3a\|r3} | ≈1 / η_4f | ≈1 (from h2 + reliable introspection) |
| r4 | 1 | η_{2\|1} | η_{3\|1} | ≈1 / η_4f | η_{5\|1} |
| r5 (fails NT) | 1 | 1 | 1 | ≈1 / η_4f | ≈1 |

- r1: n_r1 = N for every ψ, so π = η_k. This is the Cutter & Crummett situation, see §5.
- r2: only zombie laws (n_r2 = 0) leave the denominator. Harmonious laws aren't systematically richer in subjects.
  - For h4: if non-unified laws yield G ≫ N subjects (aggregates), then π_r2(h4) ≈ η_4 N / (η_4 N + (1 − η_4) G) < η_4. Worse than r1.
- r3, h5: an r3 subject forms report-intentions from introspected q (reliable conscious reasoning is part of r3). By h2 the body executes them. So h5 holds.
- r3, h4c: SEPE needs a rich, coherent model, so b(s) must include the world-model. h4f isn't selected: extra non-SEPE co-located subjects aren't in r3, so r3 says nothing about them.
- r3, h3: by L7.D, h3 ⇔ h3a given h2. If ν makes the valence component independent of the perceptual and volitional components, π_r3(h3) = η_3a.

**T7.6 (INT relocation lemma; James) [derivation].**
- Setup: one universe. Evolution tunes the physical wiring w (injury signal → brain state → q via ψ → motor output via δ). Fitness forces δ∘ψ∘w to give avoidance on injury.
- Any q with an avoidance-producing δ-image serves equally well. So P(h3 | evolution, δ) = share of negative-valence q's among avoidance-producing q's.
- If δ is valence-coherent (h3a-down: phenomenal powers), evolution yields h3. That's James 1879 [verified-lit: https://psychclassics.yorku.ca/James/automata].
- If δ is random with respect to valence, P(h3) = η_3a.
- Organisms are fit under any δ with enough avoidance-producing qualia. So n_r1 barely depends on h3a-down: π_r1(h3a-down) ≈ η_3a.
- ⇒ **Natural selection and r1 observer selection relocate the valence datum to h3a-down. They don't remove it.**
- This matches Cutter & Crummett: "Dropping causal closure in favor of interactionist dualism doesn't avoid the problem." Evolution acts only on physical functioning [verified: https://newworkinphilosophy.substack.com/p/brian-cutter-and-dustin-crummett].
- Same lemma for the blog proposal: universe-reproducing beings select ψ, so "most universes … would have psychophysical harmony" [verified: https://benthams.substack.com/p/why-im-an-atheist-despite-psychophysical]. The proposal needs INT. It selects routing, not h3a. Crummett's comment there makes the same point: the disposition to create universes faces the same disharmony [verified: same URL].

**T7.7 (Saad ensemble) [derivation].** H_S: each cogniser carries J subjects (grains / kinds), each with independent harmony probability η. Assume Jη ≳ 1. Compare H_H (one harmonious subject per cogniser).
- SIA: n_E(H_S) ≈ N·Jη vs N, so Λ ≈ 1/(Jη) ≤ 1. **Saad works. Indeed SIA favours H_S once Jη > 1.**
- CC: both ≈ 1. Works.
- SSA_r2: L(H_S) = n_E/n_r ≈ NJη/(NJ) = η vs L(H_H) ≈ 1. Λ ≈ 1/η. **Fails**: micro-subject dilution.
- SSA_r3: works for h1 and h2. For h3a the fraction is η_3a among SEPE grains, so it fails unless J ≳ 1/η_all (SIA again).
- Consistent with Saad's concession: "Harmonious correlations are identically distributed" among conscious organisms, so self-location among organisms gives no edge [verified: https://pmc.ncbi.nlm.nih.gov/articles/PMC9684220/]. Also consistent with Li & Saad's ensemble result (SSA-type loss for panpsychism) [verified-lit: https://ora.ox.ac.uk/objects/uuid:942f350b-c494-4f24-920b-1b0c8da50548].
- Saad's fn. 24 mechanism ("at least one of these principles will yield harmonious correlations" in the kind of subject it applies to) is exactly the CC / SIA mechanism [verified: same PMC URL].

## 3. Valence: verify or refute "h3 unexplained under every reference class"

### 3.1 Statement
- **H7.V.** Under EPI or INT, with h3a contingent, the observed valence harmony gets Λ ≥ 1/η_3a (up to the composition factor) in favour of {H_H, H_P, H_PP} over {H_R, H_R^M, H_DF-with-random-σ}. This holds for:
  - every rule in a single universe (T7.1);
  - SSA_r for r ∈ {r1, r2, r3, r4} in any ψ-ensemble (T7.4, T7.5);
  - SIA at equal subject counts (T7.2).
- Exceptions:
  - (x1) CC-ensemble (T7.3);
  - (x2) SIA with plenitude ≥ 1/η_3a (T7.2, T7.7);
  - (x3) SSA_r5 (fails NT);
  - (x4) h3a necessary.
- (x1) and (x2) aren't selection explanations specific to valence. They explain *every* fine-tuned datum equally, at the known costs of those rules. So: **valence harmony is unexplained by observer selection proper. It's at most swamped by rule-specific pathologies.**
- Verdict on the expected result:
  - **verified for h3a**;
  - **refuted for the routing component h2**, which r3 (and evolution under INT) explains;
  - **void if h3a is necessary.**

### 3.2 The obvious replies
| reply | what it does formally | verdict |
|---|---|---|
| (a) Valence is functionally defined (pain := whatever plays the avoidance role) | Moves to H_P: h3a analytic, P = 1 | Not a *selection* explanation. It's horn 1 of 002 §2. Concedes that harmony favours H_P over contingent dualism by 1/η_3a. Cutter & Crummett reject the variant "pain is bad in virtue of its contingent descriptive role" [verified: substack URL; their reasons not seen, check]. |
| (b) Evolution (James) | T7.6 | Explains h2 / routing given h3a-down. Under EPI it can't touch ψ at all. Relocates the datum, doesn't remove it. |
| (c) Illusionism | Denies that phenomenal valence exists. E is re-described as functional and reportive | Removes the datum: Λ undefined, not 1. Pays in prior: denies the evidence the argument starts from. Predicts h5-type reports by construction. Gets no *confirmation* from harmony. |
| (d) "Reasoning about pain presupposes it feels bad" | Three readings | Concept-role reading: true but idle. An inverted subject applies "pain" to the role-player, which feels good to it. Phenomenal reading: false. An r4 subject can wonder "why does this agony come with my seeking it?" So r4 contains disharmonious reasoners. Normative-rationality reading: that's r5, which fails NT. |
| (e) Disharmony needs *more* brute links (Both Sides Brigade blog [verified-lit: https://bothsidesbrigade.substack.com/p/a-new-i-think-objection-to-psychophysical]) | Changes ν, not the rule | A measure reply. It lowers the residue (§3.3) but isn't selection. With ν_U it's partly right: the inverted law is no longer than the harmonious one, so the residue is about 1 bit, not 0. |
| (f) Inverted valence is incoherent: felt badness *is* felt aversion (motivational theory, Mørch's phenomenal powers [verified-lit snippet: https://philarchive.org/archive/MRCPPT]) | Moves to H_PP: h3a necessary | **The one route that makes valence harmony selection-explicable.** Then h3 ⇔ h2 (L7.D), and h2 is selected by r3 / evolution. Cost: gives up the full contingency premise, since there's a necessary phenomenal-conative link. Wright's objection: it's only conditional necessity ("if pain causes anything, it causes avoidance") [verified-lit: https://reference-global.com/article/10.2478/disp-2023-0005]. |

### 3.3 Magnitude (H7.M) [derivation + guess]
- ν_tab: polarity is independent per valenced type (pain, nausea, itch, grief, shame, taste-pleasure, …; T types). η_3a = 2^{−T}, with T in the tens to hundreds [guess]. Huge.
- ν_U, unconditional: harmonious valence needs ψ to reference conative role. η_3 ≈ 2^{−(K(φ_con | L) + 1)}. Large, but H_DF and H_P explain all of it except the sign bit.
- ν_U, conditional on r3 having selected a functional perceptual law ψ_perc (SSA_r3 column): η_{3a|r3} ≈ 2^{−(K(ψ_val | ψ_perc) + 1)}.
  - If ψ is one functional map, K(ψ_val | ψ_perc) may be small [guess]. Then the residue is a few bits.
- So **the strength of the valence-harmony argument is set by the measure over ψ.**
  - Cutter & Crummett-style "astronomical" improbability presupposes something like ν_tab.
  - The project's own measure (S2: universal prior) gives a residue of about 1 bit + K(ψ_val | ψ_perc).
  - Crux question: is valence governed by one law or many? Open; probably empirical-phenomenological (does valence have a single dimension across modalities?).

## 4. BQ2: what harmony says about the nature of consciousness

- 003 I6: count-based rules see only extension. Harmony is a GER on the *content* of E. T7.1–T7.5 show which part of that content survives selection.
- Likelihood ordering (valence datum; other types in brackets):

| theory | P(h3 obs) | P(h1, h2, h5) | net |
|---|---|---|---|
| functionalism / type-A physicalism (H_P) | 1 | 1 | top, no tuning |
| type-B physicalism | 1 if metaphysical probability; η_3a if epistemic | same | contested. Cutter & Crummett claim an epistemic gap suffices [verified: substack URL]. Needs epistemic probabilities over a posteriori identities [my reading]. |
| interactionism + phenomenal powers (H_PP) | 1 (via James) | η (h1: selected under r3) | high |
| Russellian monism / powerful qualities | ≈1 if quiddity grounds role (≈H_PP); else η_3a (+ combination problem) | depends | split |
| Saad panpsychist ensemble (H_S) | SIA ≈1; CC ≈1; SSA_r2 ≈ η | same | rule-relative (T7.7) |
| Chalmers functional-law dualism (H_DF) | ½ (ν_U) to 2^{−T} (ν_tab) | ≈1 | 1 bit (ν_U) to T bits below H_P |
| epiphenomenal dualism, random ψ (H_R) | η_3a | η (SSA_r3: 1) | bottom |
| harmony-G / axiarchy (H_H) | 1 | 1 | top on likelihood; prior per §5 |

- Two intensional conclusions, the I6 exception's actual content:
  - **N1: experience is a function of functional organisation, not substrate.** Gain ≈ K(φ_func | L) bits over substrate-pegged laws. For perceptual content this part is selection-explicable under SSA_r3 (T7.5). For valence it isn't.
  - **N2: valence polarity is necessitated by or directed at conative role.** Gain ≈ log₂(1/η_3a) over contingent-polarity views: 1 bit (ν_U, one law) to T bits (ν_tab). No principled selection reduces it (H7.V).
- So "what is consciousness?" gets exactly one anthropics-robust datum: **valence is (or is necessarily bound to) motivation.** Its strength is measure-dependent.
- Counterpoint for the record: N2 is equally a point for functionalism and for H_PP. Harmony doesn't separate them. They differ on h1 / h4 contingency, which r3 selection partly neutralises.

## 5. BQ3: harmony-G vs its mimic

- 003 I2: for every harmony-G, its mimic M (Ψ_H as brute law) has equal likelihood for all evidence. **Chalmers's organisational invariance + structural coherence (+ a positive valence sign) *is* that mimic**, already in the literature as naturalistic dualism [verified-lit: Chalmers 1996 ch. 6, https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Chalmers_The_Conscious_Mind.pdf; organisational invariance ch. 7, memory].
- So the question is the prior (004).
- **Is "harmony" a short predicate that compresses ψ?**
  - H_min := "q = structure-preserving image of f; sign val = sign con". K(H_min) ≈ K(φ_func | L) + O(1).
  - If ψ really is that map, K(ψ | H_min) = O(1), so I(ψ : H_min) ≈ K(ψ | L) ≈ K(H_min). Then I − K ≈ 0.
  - **Harmony isn't a telos over ψ. It *is* ψ's form** (D-God (a): a label on a description class). A harmony-G gains over H_DF only the polarity bit(s), and pays K(agent) more if personal (I4).
- A G worth the name needs a predicate φ *not specific to ψ* that compresses (L, ψ) jointly. Criterion: K(φ) + K(L, ψ | φ) < K(L, ψ).
  - φ_obs ("permits observers") predicts life-permitting L. It predicts nothing about h3a: anti-hedonic observers are observers. **Harmony adds 0 bits to telos = observers.**
  - φ_val ("contains practically rational / valuable conscious lives") predicts h3a too, if pain gives reasons. The harmony contribution is log₂(1/η_3a): ≈ 1 bit under ν_U, which is tiny next to K(φ_val) − K(φ_obs) (a normativity predicate) [guess].
  - **Under the project's measure, valence harmony can't tip 004's criterion toward a value-telos.** Under ν_tab it could, but ν_tab isn't a description-length measure, so using it there is inconsistent.
  - Under H_P, ψ isn't separate (K(ψ | L) = O(1)). Harmony adds 0 bits to any telos.
- **Corollary 7.C (shared predicate) [derivation; red-team priority].**
  - Suppose ψ is a fundamental law stated over φ_cog (≈ φ_obs). That's H_DF, which harmony N1 supports given non-physicalism.
  - Compare two descriptions of (L, ψ):
    - (i) "φ_cog; ψ over φ_cog; L := a law in form F with φ_cog-instances (index within the window)". Length ≈ K(F) + K(φ_cog) + K(L | F, window).
    - (ii) "L explicit; ψ over φ_cog". Length ≈ K(F) + K(digits) + K(φ_cog | L).
  - With K(φ_cog | L) ≈ K(φ_cog) and K(digits) − K(L | F, window) ≈ log₂(1/p_ft), (i) is shorter by ≈ log₂(1/p_ft).
  - **The K(φ_obs) discount of 002 §4 / 004 vanishes**: the predicate is paid for once, inside ψ.
  - Reading: this is Schmid's psychonomic harmony ("why psychophysical principles fit the universe's states so that conscious experience results") [verified abstract: https://www.citedrive.com/en/discovery/the-problem-of-psychonomic-harmony/], in compression terms.
  - Consequence: if consciousness has its own fundamental law stated in functional vocabulary, fine-tuning favours "something aimed L at ψ's domain" by the full log₂(1/p_ft). That reverses 002's heuristic "weirder consciousness ⇒ weaker case".
  - Still mechanism-blind (verdict R2): a multiverse plus ψ-based self-location gets the same O(1) cost. So the corollary strengthens "something raised P(life)", not teleology over selection.
  - Caveat: if ψ is stated over a broader predicate (e.g. "Φ > 0"), L only needs to permit *that*, and fine-tuning for *cognisers* gets the discount K(φ_cog | φ_Φ) back.

## 6. Literature engagement

- **Cutter & Crummett 2025** (OSPR 11, 33–71 [verified chapter page: https://academic.oup.com/book/59814/chapter/511171360; pages from lit note]).
  - Kinds: normative (hedonic, epistemic, instrumental), semantic, metaphysical-statements [verified: substack URL]. In our terms normative ≈ h3 + h1 + h2, and semantic ≈ h5.
  - Claim: immune to multiverse responses, §4 [verified that the claim exists: substack URL; argument not seen, check].
  - Our split makes immunity precise. It holds under SSA_r1/r2 and SIA-at-equal-counts for all types, and under SSA_r3 for h3a only. It fails under CC-ensemble, under SIA-plenitude, and for h1/h2 under SSA_r3.
- **Gómez-Torrente 2025** (Elenchos 8(2); draft "Consciousness, psychophysical harmony, and anthropic reasoning" [verified-lit: https://elenchos.sfu.org.uy/index.php/home/article/download/196/172/367; https://philpapers.org/archive/GOMCPH.pdf, 403 here]).
  - His harmony is h1 + h2 only. His class is r3 (SEPE), justified as a presupposition of inquiry.
  - Our additions:
    - (i) that justification is I8 and is strong for h1, weak for h2 (NT);
    - (ii) r3 also yields h5 and h4c;
    - (iii) r3 provably doesn't yield h3a (L7.D + T7.5), so his account covers at most h2's share of valence harmony;
    - (iv) his metaphysical multiverse needs SSA_r3 specifically. Under SIA the reference class is irrelevant, and under CC everything is explained.
- **Saad 2022** (Synthese 200: 497 [verified: PMC URL]). An ensemble explanation, not observer selection. T7.7: it works under SIA and CC and fails under SSA_r2, consistent with his self-location concession. Under SIA its plenitude also swamps h3a: the only principled route found by which a non-G hypothesis absorbs *valence* harmony.
- **Schmid 2026** (PPR, doi 10.1111/phpr.70153 [verified abstract: citedrive URL]). Psychonomic harmony.
  - Bare version ("some experience results at all") is selected under SSA_r2 and CC: any subject entails non-vacuous ψ [derivation].
  - Rich version ("ψ fits *cogniser* states") is Corollary 7.C.
  - His multiverse-failure argument: [check, full text 403].
- **Cutter & Saad 2024** (Noûs 58(2): 482–504, doi 10.1111/nous.12463 [verified via search snippet: https://dspace.library.uu.nl/handle/1874/452448]). Nomological harmony, the physical analogue. Under r1, any observer entails some law–state fit, so it's selected under SSA/CC [my reading; their view on selection: check].
- **James 1879** [verified-lit]. T7.6: his argument works iff h3a-down. So it's an argument *for* H_PP or interactionism with valence-coherent δ, not a dissolution.
- **Chalmers 1996** [verified-lit]. Picks psychophysical laws by simplicity (no X-factors), not selection. His laws are the I2 mimic of a harmony-G (§5). The polarity of valence is not obviously fixed by structural coherence [check].
- Pautz (normative harmony; functionalist exit [verified-lit via Saad fn. 26]); Mørch (H_PP); Li & Saad 2022 (T7.7 consistency). All [verified-lit].

## 7. Master table

Cells: **E** = selection explains (Λ ≈ 1); **S** = swamped by plenitude (Λ ≤ 1 only with ≥ 1/η more subjects); **U** = unexplained (Λ ≈ 1/η_k or 1/π); **T** = trivial / fails NT. Ensemble = ψ-multiverse or Saad-style plenitude available. Regime EPI. INT only changes h3 via T7.6 (routing E by evolution, h3a still U).

| type | single univ., any rule | SIA (equal count / plenitude) | CC ensemble | SSA_r1 | SSA_r2 | SSA_r3 | SSA_r4 | SSA_r5 |
|---|---|---|---|---|---|---|---|---|
| h1 perceptual | U | U / S | E | U | U | **E** (NT ok) | E | T |
| h2 volitional | U | U / S | E | U | U | E (NT weak) | U | T |
| h3 valence = h3a∘h2 | U | U / S | E | U | U | **U** (h3a) | U | T |
| h4c coarse unity | U | U / S | E | U | U (worse) | E | E | T |
| h4f fine unity | U | U / S | E | U | U (worse) | U | U | U |
| h5 reportive | U | U / S | E | U | U | E | U | T |
| psychonomic (bare) | U | U / S | E | E (EPI: n/a) | E | E | E | E |

- If h3a is necessary (H_PP / H_P): row h3 becomes row h2.
- Measure column (H7.M): the size of every U is log₂(1/η). For h3a: T bits (ν_tab) vs ≈ 1 + K(ψ_val | ψ_perc) bits (ν_U, conditional on r3).

## 8. Three most defensible claims for a paper

1. **Valence decomposition theorem (L7.D + T7.4–T7.6).**
   - Valence harmony factors into a volitional routing (h2) and an intra-phenomenal link (felt valence ↔ felt conation, h3a).
   - Observer selection (Gómez-Torrente's epistemic class) and natural selection (James) can explain only the routing.
   - h3a is unexplained under every reference class with an independent (cognitive-stability) justification, under SSA in any ensemble, and under every rule in a single universe.
   - Fills G2. Refutable by: a non-ad-hoc class entailing h3a, or a proof that h3a is necessary.
2. **Rule-relativity of the "multiverse immunity" claim (T7.1–T7.3, T7.7).**
   - Cutter & Crummett's immunity holds under SSA with cogniser or subject classes and SIA at equal counts.
   - It fails under CC in big ensembles and under SIA-plenitude: Saad-style many-subjects panpsychism swamps *all* harmony, valence included.
   - It fails for perceptual and volitional harmony under SSA with the epistemic class.
   - So harmony arguments inherit the SSA/SIA dispute exactly where the fine-tuning argument does. Fills G1 and corrects verdict R5.
3. **Measure-relativity of harmony's strength (H7.M) and the I2 collapse of harmony-G (§5).**
   - The improbability of valence harmony is astronomical only under lookup-table measures over psychophysical laws.
   - Under a description-length measure its unexplained part is ≈ 1 polarity bit + conditional complexity.
   - Chalmers's functional psychophysical laws are the evidentially identical mimic of a harmony-G.
   - So harmony supports a claim about the *nature* of valence (N2: bound to motivation), robustly but weakly, and supports a God only via a joint (L, ψ) compression that it can't carry alone.
- Runner-up, more novel but riskier: Corollary 7.C (the K(φ_obs) discount disappears under functional-law dualism).

## 9. Open / next

- [check] Cutter & Crummett §4 text (PhilArchive 403). Do they consider SSA with an epistemic class, or CC saturation?
- [check] Schmid 2026 full text: the multiverse-failure argument; does it address Corollary 7.C?
- [check] Gómez-Torrente English draft: any treatment of hedonic harmony?
- Is valence one law or many (sets T)? Literature on a common valence dimension across modalities (affective neuroscience; "common currency" hypothesis [memory]).
- Red-team Corollary 7.C: does K(φ_cog | L) ≈ K(φ_cog) hold, or does L plus a "life window" pointer already encode φ_cog?
- Lean: T7.4 (SSA ensemble Λ = 1/π) is a short limit lemma, sibling of `ssa_factor_saturates`. T7.2 plenitude swamping is a one-liner.
- Promote H7.V, H7.M and 7.C to `status.md` (C5 row) if adopted. Note the R5 caveat in the verdict's follow-up list.
