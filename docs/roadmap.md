# Roadmap

Workstreams. Pick one. Mark progress in `log.md`, not here, unless a workstream changes.

## W1 Literature base

- Done (session 1, first pass): `notes/lit/` formal anthropics, fine-tuning & God, life & naturalistic God, observers in physics/evolution.
- Next:
  - Verify the `[memory]` items.
  - Deepen: Kaplan-style readings of the anthropic principle (Q1).
  - Deepen: multiverse habitability (Sandora et al.) for D1.
  - Deepen: Goff 2023 critics.
  - Deepen: religious-experience epistemology (T3).
- Look for anyone who has already argued something close to C2 or C1-for-a-non-personal-God. A prior-art check is essential before claiming originality.

## W2 Q1, the kind of necessity

- Make §1 of note 001 rigorous. Kaplan character/content. Two-dimensional semantics (Chalmers, Stalnaker).
- Deliverable: a short self-contained argument, plus objections.

## W3 Formal core (the "Lean statement files")

- Finite-world model of SSA (any R), SIA, FNC. Define likelihood ratios Λ.
- Lemmas:
  - (a) existence-only bound Λ_∃ ≤ 1/P(n_E>0|¬G);
  - (b) SSA-broad sign flip;
  - (c) SIA dominance by observer count;
  - (d) the M / Gp tie under Λ_∃.
- Lean 4 + Mathlib installed (session 1). Project: `formal/AnthropicsFormal/`. Done: tilt identity, multiverse factor bounds, saturation, Brier minimiser, K-bridge.
- Next: the targets in `notes/debates/ssa_vs_sia/verdict.md` §5.

## W4 Empirical discriminators D1–D3

- Turn C1 variants into predictions. What does each "life-maximising" G maximise (observer count, biomass, complexity, free-energy throughput, diversity)?
- Compare with cosmology: Λ value vs Weinberg window, stellar-parameter habitability, hard-steps timing, Fermi silence, our early-ness.
- Deliverable: a table of G-variant × prediction × observation × verdict.

## W5 C2 and T3 (coupling and tuning in)

- Precise definition of the "organism–world coupling" (autopoiesis, FEP Markov blankets, enactivism).
- What "tuning in" would be under that definition. Is it testable (contemplative neuroscience, predictive processing)?
- Stress cases: Boltzmann brains, AI observers, non-organic observers.

## W6 C3 observer-first physics

- Müller's algorithmic idealism; QBism; Wheeler. Does any of them make life-permission non-coincidental in a way that supports T1–T6?

## W7 T6, deserving the name

- Criteria for "God"-worthiness from the concept-of-God literature (Tillich, Spinoza, Johnston, religious naturalism).
- Which candidate meets which criterion?

## W8 Synthesis and paper

- After W2–W7, pick the thesis. Ask the user before committing.
- Paper skeleton in `paper/`, as bullets and placeholders (user writes the prose). Format TBD with the user (Typst with `@local/preamble`?).
- Adversarial review: spawn critic agents, one per strongest objection.
