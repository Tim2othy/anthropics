# Status: current best answer

Updated: 2026-12-09 (session 1, after SSA/SIA debate + first Lean file).
Keep short. Replace content when it changes. History goes in `log.md`.

## Project stance on self-location principles (adopted from debate verdict)

- The core SSA/SIA dispute is **undecided**: one disagreement (head-count boost vs dead-center independence), with a proven trilemma. See `notes/debates/ssa_vs_sia/verdict.md`.
- So **report every T5/Q5 result as a table indexed by principle and reference class**. Headline only the results that hold under all count-based rules.
- Calibration doesn't decide it: SIA and SSA are each Brier-optimal for a different aggregation rule (`brier_minimizer`, Lean-proved).

## One-line answer so far

- The anthropic "necessity" is a priori but contingent (Kaplan; Carter's original indexical sense). On its own it doesn't support G.
- **Robust (all rules):**
  - existence confirms "something raises P(life)" over a single indifferent universe;
  - it can't tell teleology from selection once their observer-count predictions match (mechanism-blindness);
  - an accompanying G (C2) gets a factor of exactly 1.
- Net support for a life-directed G under a description-length prior ≈ log₂(1/p_ft) − K(observer-predicate) bits (note 002 §4; `kbridge`, Lean-proved). T5 hinges on how simple "observer" is.
- Q5:
  - single universe → existence confirms "consciousness-permitting laws not too rare" (corrected; note 002 §1);
  - big multiverse → screened off, except under SIA;
  - the excess order we see is evidence about the measure (simplicity), not about consciousness;
  - consciousness is anthropically "weird" iff physicalism is false; then valence harmony is a residue selection can't explain under any reference class (C5).

## Live candidates (kill list)

| id | name | gist | T5 type | status | main threat |
|---|---|---|---|---|---|
| C1 | Fecundity / teleology | law or tendency biasing reality toward life | evidential | depends on K(obs) vs log(1/p_ft); fecund-G sign flips between SIA and SSA-broad | life-target dilemma; D1 suboptimality (Adams 2019) |
| C2 | Transcendental coupling | G = organism–world coupling present in every perspective | constitutive (Kaplanian) | robust, thin; evidential factor exactly 1 | triviality; T6; non-organism observers |
| C3 | Observer-first metaphysics | world regularities from observer statistics (Müller, QBism) | structural | unexplored; Müller has no life in it (gap) | speculative |
| C4 | Deflation | no G; felt significance = a-priori-ness + selection | none | live | explain why the intuition is widespread |
| C5 | Harmony G | principle guaranteeing experience fits function | evidential (from experience) | prior art: Cutter–Crummett 2025; our gap: 3-way reference-class split | only live if physicalism false |

Framing device for T6: **G = the measure** (Leibniz: "simplest in hypotheses, richest in phenomena" ≈ simplicity prior × SIA; gap G4, nobody has derived this). Note 002 §3.

## Formal (Lean, `formal/AnthropicsFormal/`)

- Proved: `sia_eq_ssa_tilted`, `ssa_narrow_eq_exist`, `ssa_factor_bounds`, `ssa_factor_saturates`, `brier_minimizer`, `kbridge`.
- Next targets (verdict §5): the trilemma; count-profile invariance (mechanism-blindness); the Q5d sign lemma; multi-hypothesis scoring theorem.

## Blocked / needs the user

- See `open_questions.md` → "For the user."
