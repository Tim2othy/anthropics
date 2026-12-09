# Research log

Newest at the bottom. One entry per session (or per major step). Date, model, what was done, findings, next.

## 2026-12-09, session 1, Claude Opus 5.5 (orchestrator)

- Set up the repo: `CLAUDE.md` (agent guide), `docs/` (problem, status, roadmap, open questions, log), `notes/`, `formal/`.
- Decomposed the source claim into T1–T6 and Q1–Q4 (`docs/problem.md`).
- Original note `001_anthropic_fork.md`:
  - Q1 = Kaplanian a priori-but-contingent necessity.
  - Evidential vs constitutive T5.
  - SSA/SIA/FNC fork; D1–D3; candidates C1–C4.
- Toy model `formal/toy_models.py`.
- Four lit agents spawned. Three finished:
  - `formal_anthropics.md`. Key prior art: Isaacs, Hawthorne & Russell 2022 (Phil Review). Closed-form Bayes factors; the existence-only result in note 001 is already known.
  - `life_and_naturalistic_god.md`. Five candidate G definitions (G-A … G-E). Gaia-vs-selection debate as an empirical analogue of C1-vs-selection.
  - `observers_physics_evolution.md`. Hard-steps rarity flips under SIA, so D2 is principle-dependent: **correction to note 001**. Boltzmann brains as a "coupling" criterion. Müller C3. Observer-dressed quantum gravity.
- User guidance received mid-session:
  - Commit regularly.
  - Use adversarial advocate agents plus a judge.
  - Dissolve definitional disputes by splitting definitions.
  - New core question Q5: what follows from the universe having to permit consciousness (is consciousness "weird"; much vs little structure).
- Continued same session, after the user's guidance:
  - Lit: `consciousness_and_anthropics.md`. Prior art for note 002: Cutter–Crummett 2025 (harmony), Li & Saad 2022, Standish "Ants are not conscious". Gaps G1–G10. Key: G4 (Leibniz = simplicity × SIA, unclaimed), G1/G2 (3-way reference-class split for harmony).
  - Note 002 written (Q5; K(obs) bridge).
  - SSA vs SIA debate: two advocates plus a judge (`notes/debates/ssa_vs_sia/`). Verdict:
    - the core dispute is undecided; a trilemma is proved;
    - the calibration argument dissolves;
    - project stance = principle-indexed result tables;
    - found an error in note 002 §1 (rarity not screened off in a single-universe model). Corrected.
  - User OK'd Lean. Installed elan 4.5.0 / Lean 4.36.0; Lake project `formal/AnthropicsFormal` with Mathlib. `Basic.lean`: 6 theorems, all proved, no sorry. `lake build` passes.
- Next:
  - Lean: the trilemma, count-profile invariance, Q5d sign lemma (verdict §5).
  - New note 003: 3-way reference-class split for psychophysical harmony (gap G1/G2); valence residue → C5.
  - New note 004: Leibniz criterion = simplicity prior × SIA (gap G4); reconcile with Standish's minimal-world prediction (G10) → Q5c.
  - Estimate K(obs) (W4/W5).
  - Unverified items: Cutter–Crummett §4 full text.
