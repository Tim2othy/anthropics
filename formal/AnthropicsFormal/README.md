# AnthropicsFormal

Lean 4 + Mathlib statement and proof files for the anthropics project.

- Build: `lake build` from this folder (elan is at `~/.elan/bin`; add it to PATH in Git Bash: `export PATH="$HOME/.elan/bin:$PATH"`).
- First build after cloning: `lake exe cache get` (downloads prebuilt Mathlib, ~7 GB in `.lake/`, gitignored).
- `AnthropicsFormal/Basic.lean`: finite self-location models. All proved, no `sorry`:
  - `sia_eq_ssa_tilted`: SIA weight = SSA weight on a prior tilted by reference-class size.
  - `ssa_narrow_eq_exist`: narrow-reference-class SSA = existence-only conditioning.
  - `ssa_factor_bounds`: the multiverse Bayes factor `(1-(1-p)^n)/p` under SSA/existence-only lies in `[1, n]`, so it never exceeds SIA's `n`.
  - `ssa_factor_saturates`: that factor is ≤ `1/p` for every `n`.
  - `brier_minimizer`: the aggregated-Brier-optimal credence is the normalised weight. SIA = sum over E-observers; SSA = per-world average. Calibration doesn't pick a side.
  - `kbridge`: a life-directed law beats indifference iff `K(obs) + c < log₂(1/p_ft)` (note 002 §4).
