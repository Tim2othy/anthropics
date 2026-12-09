# formal/

- `toy_models.py`: posteriors for S0/M/Gp/Gf under existence-only (SSA-narrow/FNC) and SIA. Run directly.
- `AnthropicsFormal/`: Lean 4 + Mathlib Lake project. See its README for build steps and the theorem list.
  - Statements first, proofs second. Same idea as the math project's statement files: the claim is exact even before it's proved.
  - A `sorry` is allowed in work in progress, but list it in `docs/status.md`. Never claim a theorem is proved unless `lake build` passes without `sorry` for it.
