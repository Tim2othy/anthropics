# Status: current best answer

Updated: 2026-12-09 (session 1, after lit review + note 002).
Keep short. Replace content when it changes. History goes in `log.md`.

## One-line answer so far

- The anthropic "necessity" is a priori but contingent (Kaplan, Carter's original indexical sense). On its own it doesn't support G.
- Evidential T5:
  - Existence confirms the *disjunction* "life-directed principle ∨ multiverse ∨ huge universe" under all main rules (Isaacs–Hawthorne–Russell 2022).
  - G wins only on priors. Under a description-length prior, its net support ≈ log₂(1/p_ft) − K(observer-predicate) bits (note 002 §4).
  - So T5 hinges on how algorithmically simple "observer / consciousness" is.
- Constitutive T5 (C2) is robust but gets no evidential support. Its weak point is T6.
- Q5:
  - The bare fact is screened off by selection.
  - The excess order we see is evidence about the measure (simplicity), not about consciousness.
  - Consciousness is anthropically "weird" iff physicalism is false; then harmony is an unexplained datum (C5).

## Live candidates (kill list)

| id | name | gist | T5 type | status | main threat |
|---|---|---|---|---|---|
| C1 | Fecundity / teleology | law or tendency biasing reality toward life | evidential | depends on K(obs) vs log(1/p_ft); strong form faces D1 (suboptimality, Adams 2019) and D3 (early-ness) | life-target dilemma; D2 is principle-dependent |
| C2 | Transcendental coupling | G = organism–world coupling present in every perspective | constitutive (Kaplanian) | robust, thin; no evidential support | triviality; T6; non-organism observers |
| C3 | Observer-first metaphysics | world regularities from observer statistics (Müller, QBism) | structural | unexplored; Müller has no life in it (gap) | speculative |
| C4 | Deflation | no G; felt significance = a-priori-ness + selection | none | live | explain why the intuition is widespread |
| C5 | Harmony G | principle guaranteeing experience fits function | evidential (from experience) | new, needs prior-art check (Cutter–Crummett) | only live if physicalism false |

Framing device for T6: **G = the measure** (Leibniz: "simplest in hypotheses, richest in phenomena" ≈ simplicity prior × SIA). Note 002 §3.

## Established (with confidence)

- Under SSA-narrow / FNC, existence alone can't tell multiverse from life-favouring law (Isaacs–Hawthorne–Russell 2022; `formal/toy_models.py`).
- Under SIA, the verdict depends on arbitrary size parameters; infinite hypotheses dominate.
- An accompanying (non-likelihood-raising) G gets no support from fine-tuning under any rule.

## In progress

- SSA vs SIA debate (`notes/debates/ssa_vs_sia/`): two advocates; judge to follow.
- Lit: `consciousness_and_anthropics.md` (prior art for note 002).

## Blocked / needs the user

- See `open_questions.md` → "For the user."
