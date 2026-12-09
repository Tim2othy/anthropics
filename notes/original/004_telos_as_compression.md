# 004: The telos criterion. "What is the universe for?" as a compression question

Status: draft v1, 2026-12-09, Opus 5.5. Most ambitious claim in the repo so far. Red-team pending.
Depends on: 002 §4 (K-bridge), 003 (I2 mimic, I4 aim-without-aimer, §9 sufficiency).

## 0. One-paragraph version

Under a universal (description-length) measure, "teleology" and "selection" are not rival hypotheses about what exists; they are rival *descriptions* of the same laws (I2). The universal prior sums over descriptions, so the evidentially meaningful question becomes: **does the shortest description of our laws of physics go through a predicate φ?** That happens iff φ compresses the laws by more than it costs to state: I(L : φ) > K(φ). Define the universe's **telos** as the predicate maximising I(L : φ) − K(φ). Then the impersonal God of the source claim (T1, T2, T4, T5) exists, in the only evidentially meaningful sense left by I2, iff the telos is **life / observers**. Rival teloi: black-hole production (Smolin), entropy production in causal diamonds (Bousso's CEP), discoverability (Collins), complexity, or nothing at all (no predicate pays for itself). This is computable in the limit and approximable from physics. It turns "does God exist?" into a research programme in algorithmic information theory plus physics.

## 1. Setup

- L = our laws, including constants, as a finite string (to precision δ). Law-form F (e.g. SM + GR Lagrangian) plus parameter digits.
- K(·) = prefix Kolmogorov complexity on a fixed universal machine. K(·|·) conditional. I(x : y) = K(x) − K(x | y) (algorithmic mutual information, up to O(log)).
- φ = a predicate on law-sets, e.g. "permits observers," "maximises BH production."
- Universal prior over law-sets: m(L) ≈ 2^{−K(L)}.

## 2. The criterion

- Two-part description of L via φ: [φ] + [L given φ]. Length K(φ) + K(L | φ).
- Direct: K(L).
- φ is **explanatory for L** iff K(φ) + K(L | φ) < K(L), i.e. iff **I(L : φ) > K(φ)** (up to O(log)).
- **Telos(L) := argmax_φ [I(L : φ) − K(φ)]**, if the max is > 0. Otherwise L has no telos: brute, or explained only by its own simplicity.
- Relation to the K-bridge (002 §4):
  - If L's parameters are otherwise "random digits", knowing φ = "permits observers" pins the parameters to the life window. That saves ≈ log₂(1/p_ft) bits.
  - So I(L : φ_obs) ≈ log₂(1/p_ft), and the criterion reads K(φ_obs) < log₂(1/p_ft). Same inequality. 002 §4 was a special case.

## 3. Why this is "the God question" (after I2)

- I2 shows "God exists" is evidentially only a claim about distribution or description classes.
- Under a universal measure, the hypotheses "laws chosen for life" and "laws are what they are, and we're there" yield the same L. Both are in the universal mixture.
- What differs is *which description dominates*. Telos = life ⇔ the life-referring description is the dominant contribution to m(L).
- Interpretation: **life is explanatorily prior to the laws**, in the precise sense that the laws are best compressed by reference to life. That is the cleanest non-mystical cash-out of "the universe is *for* life" I can find.
- Check against T1–T6:
  - T1: an objective, observer-independent fact about L (up to machine constant).
  - T2: no agent. I4 says agent descriptions are dominated by ≈ K(agent).
  - T4: telos = life is exactly the life connection.
  - T5: the fine-tuning data is the evidence (it determines I(L : φ_obs)).
  - T6: arguable. "The universe is fundamentally oriented toward life" is the classic content of impersonal-God talk (Spinoza's *conatus* writ large, Teilhard, Leslie, Nagel's natural teleology). T3 isn't addressed.

## 4. Discriminating teloi: the predictions differ

Each candidate telos predicts different *fine structure* in L:

| telos φ | what L should look like | known evidence [check all] |
|---|---|---|
| none (simplicity only) | simplest law-form; parameters simple numbers or random | 26 apparently arbitrary SM parameters (against "simple numbers") |
| permit observers (Select-first) | simplest law-set that permits observers; **no superfluous structure** | 3 fermion generations ("who ordered the muon?"); weakless-universe claim (Harnik–Kribs–Perez 2006) says the weak force isn't needed → against minimal Select-first |
| maximise observers | parameters at the life-optimum | Adams 2019: universe could be more habitable → against |
| maximise BH production (Smolin CNS) | parameters at a local BH-max | contested; ~2 M☉ neutron stars vs Smolin's 1.6 M☉ bound → against? |
| max entropy production in causal diamond (Bousso CEP) | Λ etc. at the CEP optimum | CEP predicts Λ about right (Bousso, Harnik, Kribs, Perez 2007) → **for**, on Λ |
| discoverability (Collins) | parameters optimised for observers to *measure* the universe | contested; anecdotal (eclipses, CMB) |
| permit observers, simplicity-weighted (Leibniz / UDASSA) | simple laws rich in observers; extra structure OK if cheap | compatible with generations if cheap in K |

- Key observation: superfluous-for-life structure (extra generations, possibly the weak force) is evidence *against* telos = observers in its minimal form. "Who ordered the muon?" becomes a datum about teleology.
  - Caveat: CKM CP violation needs ≥ 3 generations. Whether that matters for baryogenesis or life is a [check]. SM CP violation is insufficient for baryogenesis anyway.
- Key observation: if CEP or BH-production compresses L better than φ_obs, the universe's telos is thermodynamic or gravitational, not life. Life is then a by-product (Smolin's view). That would be a precise *negative* answer to T4 + T5.
- Most likely outcome given current evidence [guess]: no predicate pays for itself robustly, because normalisation of the parameter measure is contested and Λ's "400 bits" depends on the prior. Possibly a partial telos for Λ alone, contested between φ_obs and CEP.

## 5. What has to be computed (the research programme)

- R1. Estimate K(L): length of the SM + GR Lagrangian in a reasonable formal language, plus bits for the ~26–30 parameters at measured precision. Upper bound: a few kilobits.
- R2. Estimate I(L : φ) for each candidate φ: per parameter, log₂(prior range / φ-allowed range). Only parameters φ actually constrains count. Use the fine-tuning lit (Barnes, Adams, Tegmark–Aguirre–Rees–Wilczek 2006).
- R3. Estimate K(φ) for each φ, in a language with the law-form available (a physics simulator as oracle or library):
  - φ_BH, "count black holes formed": maybe short.
  - φ_CEP: "entropy produced in causal diamond": short-ish.
  - φ_obs, "contains observers": unknown. **The crux.** Candidates: von Neumann self-replicator + self-model; autopoiesis; FEP Markov-blanket systems; assembly index threshold.
- R4. Compare I − K across teloi. Report as a table with honest error bars (orders of magnitude in bits).
- R5. Machine-dependence: changing the universal machine shifts K by O(1). Results are meaningful only for gaps ≫ the translation constant. Choose a "natural" reference language (e.g. a minimal lambda calculus plus a physics library) and test robustness.
- R6. Normalisability: the universal prior *is* a normalisable measure over parameters (it answers McGrew–Vestrup), at the price of machine-dependence. Make this explicit.

## 6. Connection to the big questions

- BQ3 (God): reduced to "is Telos(L) = life?" Computable in the limit, approximable now. Anthropic data = R2.
- BQ1 (why do we exist): if Telos(L) = life, "we exist because the laws are the simplest description of a life-containing world." Otherwise "we exist because the laws (simple for other reasons) happen to permit us, and we're where observers are" (selection). Both conditional on the universal measure (I5b: the measure itself isn't explained).
- BQ2 (consciousness): K(φ_obs) requires an extensional theory of observers / consciousness. The God question and the consciousness question are entangled. **If consciousness has a short physical characterisation, the universe's telos is more likely life. If it's gerrymandered, less likely.** (002 §4 counterintuitive result, now in general form.)

## 7. Objections (to be expanded by red team)

- O1. K is uncomputable. Reply: approximable from above. Order-of-magnitude comparisons are all that's needed.
- O2. Machine-dependence (R5). Serious when the gaps are small.
- O3. Why the universal prior? Reply: it's the S2 choice; justified independently of anthropics (Solomonoff induction, Occam). This is where I5b bites: the whole criterion is conditional on the measure.
- O4. "Telos = best-compressing predicate" is a stipulative definition of teleology. Reply: it captures *explanatory priority*, the core of teleology claims, minus agency (I4). Whether people mean more by "God" is T6 / W7.
- O5. Overfitting: with enough candidate predicates, some φ compresses by chance. Reply: K(φ) already penalises. But the search over φ is a multiple-comparisons problem: the *selection* of φ costs log(#candidates) bits. Include that.
- O6. Compression by φ_obs may be unavoidable because we observe from inside (selection bias in what L we know). Reply: L is the full law-set, not just our sample. Still, the precision of L is set by observers' measurements. Check.
- O7. Prior art: Schmidhuber 1997; Hutter "A complete theory of everything (will be subjective)" 2010; Müller; Standish; UDASSA (Wei Dai / Hal Finney). None, as far as known, defines telos as argmax [I(L : φ) − K(φ)] [check: high priority].
