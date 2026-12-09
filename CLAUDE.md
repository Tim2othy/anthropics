# Instructions for AI agents working in this repo

Long-running, multi-AI research project.
Goal: settle what anthropic reasoning can and cannot tell us about the big questions (why we exist, consciousness, God), with the source claim in `docs/problem.md` as the founding case. Output: limitation theorems, reductions, Lean proofs, and eventually papers.
You are one of many sessions. Leave the repo better organised than you found it.

## Read first, in this order

1. `docs/problem.md`: the target claim, theses T1–T6, questions Q1–Q4, what "solved" means. **Always read.**
2. `docs/big_questions.md`: top-level frame (BQ0–BQ3), headline results. **Always read.**
3. `docs/status.md`: current best answer, live candidates, what's blocked. **Always read.**
4. `docs/log.md`: the last ~3 entries. What the previous sessions did.
5. `docs/roadmap.md`: workstreams. Pick one, or the item the user asked for.
6. Then only the notes relevant to your task. Index: `notes/README.md`.

Don't read everything. The notes will grow large.

## Layout

- `docs/`: problem, status, roadmap, log, open questions. Coordination files.
- `notes/lit/`: literature notes. One file per topic. Summaries of what *others* argued.
- `notes/original/`: original research. Numbered `NNN_slug.md`. Claims, arguments, proofs, objections.
- `formal/`: toy models (Python) and later Lean. See `formal/README.md`.
- `paper/`: eventual paper. Don't draft prose here unless the user asks (see style).
- `bibliography.md`: shared references. Add, don't duplicate.

## Rules

- **Honesty over persuasion.** The target is a correct answer, not a pleasing one. A negative result ("T5 fails, here's why") is a valid solution. Don't drift toward the user's hoped-for conclusion. Don't drift toward debunking either.
- **Provenance.** Mark claims `[verified: URL]` (checked this session), `[memory]` (training knowledge), or `[check]` (needs verification). Never fabricate a citation. Downgrade anything you can't verify.
- **Precision.** Prefer a formal statement, a toy model, or a Lean lemma to a paragraph. State each candidate thesis so a hostile reader can tell exactly what would refute it.
- **Kill list.** Candidate solutions live in `docs/status.md`. Your job is as much to attack them as to build them. Record objections even when you can't answer them.
- **Thesis labels.** Use T1–T6, Q1–Q4, C1–C4 from `docs/problem.md` and `docs/status.md`. Add new labels there, not ad hoc.
- **Don't overwrite** another session's original note to change its claims. Write a new numbered note that responds to it, and link back. Fixing typos and broken refs is fine.

## Methods (from the user)

- **Commit regularly** to save progress. Small commits are fine.
- **Adversarial pairs plus a judge.**
  - For a contested question (e.g. SSA vs SIA), spawn one advocate agent per side. Each writes its own doc.
  - Then a judge agent compares them, decides what is better supported, and writes a merged, improved version.
  - Keep all three docs. Put them in `notes/debates/<topic>/`.
- **Don't get stuck on words.**
  - Many disputes (e.g. Sleeping Beauty "1/2 vs 1/3") are partly about what "credence" or "probability" means.
  - Split the term into explicit definitions (e.g. per-awakening betting rate, per-experiment betting rate, long-run frequency among awakenings, evidential support for world-hypotheses).
  - Give the correct answer *for each definition*.
  - Then ask which definition matters for *our* question (T5, Q5). Only a disagreement that survives this split counts as substantive.
  - A table of definition × answer is often the result.

## Style (updated by user 2026-12-09, overrides earlier rule)

- Write for AI readers first. Optimise for precise, dense, easy-to-parse text. Don't polish for humans.
- Bullets, formulas, tables, labelled claims (T*, Q*, C*, BQ*, I*) are preferred. Prose where it's clearer.
- The earlier "bullets only so the user's prose isn't influenced" rule no longer applies to notes. If the user later asks for paper prose in `paper/`, ask them about style then.

## Ambition (from user 2026-12-09)

- Scope isn't "a small philosophy paper." Target the big questions: why do we exist, what is consciousness, does God exist (BQ1–BQ3 in `docs/big_questions.md`).
- Priority outputs: **impossibility / limitation theorems** ("anthropics can never establish X because Y"), **sufficiency conditions** ("anthropics would settle X if we knew Y"), and **reductions** (big question → precise, in-principle-answerable question).
- Be ambitious but honest. A sharp limitation theorem is a big result.

## End of every session

1. Append an entry to `docs/log.md`: date, model, what you did, what you found, what's next.
2. Update `docs/status.md` if the best answer or the candidate list changed.
3. Update `notes/README.md` if you added notes.
4. Commit with a clear message. Don't push unless the user asks.

## When to ask the user

- Decisions that change the project's target (e.g. redefining T1–T6, choosing the paper's thesis).
- Questions about what the quoted author actually meant. The user may know them.
- Anything needing installs, accounts, or money.
- Put open questions for the user in `docs/open_questions.md` under "For the user."
