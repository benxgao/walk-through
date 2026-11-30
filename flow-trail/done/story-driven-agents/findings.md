# Findings: story-driven agents

What this card learned. Conclusions live in [`README.md`](./README.md). Ordered by what it costs a
reader **not** to know — not by when it was found.

## F1 — 0.5.0 shipped functions that no need recorded

- **Saw** (2026-11-30, this repository) — `grep -n '@ship' walkthrough/journey.md` printed seven
  lines, every one `@ship 0.4.0`, while `grep '"version"' .claude-plugin/plugin.json` printed
  `"version": "0.5.0"` and `CHANGELOG.md` § `[0.5.0]` lists four new capabilities: `@ship`/`@plan`
  with `## Roadmap`, the silent-change lint rule, the install handshake, and
  `scripts/seek-walkthrough.sh`. A reader of the journey alone would conclude the product is still the
  0.4.0 record.
- **Means** — the record is not stale because nobody wrote prose; it is stale because a whole release
  added behavior and no need says it exists. This is the failure the recorder direction is meant to
  stop, observed in the product that is supposed to prevent it.
- **Cost if unknown** — every later session reads a record, sees seven shipped needs, and cannot tell
  whether `walkthrough-lint.sh` still warns on a silent change, whether the two installs find each
  other, or whether `roadmap` is answerable at all. Each answer is re-derived from code, which is what
  the folder exists to avoid.
- **Not in the code because** — the code shows the four capabilities exist; nothing in it says which
  release introduced them, so the mapping from behavior to version can only live in the record.
- **Cited by** — `README.md` § Decisions, the recorder-first row; `walkthrough/journey.md` :: `## 9 · What the product already does`.
- **Dies when** — needs for those four capabilities carry `@ship 0.5.0` beside their own source, and
  the Roadmap lists them as shipped.

## F2 — The admission test forbids the sentence a recorder must write

- **Saw** (2026-11-30, `walkthrough/AGENTS.md`) — rule 1 reads "A restatement of the code is a defect"
  and rule 3 reads "It is about the product, not the implementation. The code says the rest, and says
  it verifiably." A recorder pass produces sentences of exactly the shape rule 1 rejects: "the install
  writes a pointer into `AGENTS.md`" restates behavior that `scripts/install.sh` implements.
- **Means** — a session following the current rule will refuse to record an available function, or
  record it as a wish. Both outcomes are wrong for the new first priority, and neither leaves a trace
  a reader can notice.
- **Cost if unknown** — the recorder silently under-reports: the functions easiest to verify are the
  ones the rule tells an agent to skip, so the record stays thin precisely where evidence is best.
- **Not in the code because** — the rule is a boundary about what the record is for, and the boundary
  now disagrees with the priority; only reading both together shows it.
- **Cited by** — `README.md` § Decisions, the admission-test row; `templates/AGENTS.md` :: `A behavior the code already`.
- **Dies when** — the admission test admits a described behavior with a source, and still rejects a
  file name, a flag or an internal step that no reader would act on.

## F3 — Two entry points still describe the old job

- **Saw** (2026-11-30) — `SKILL.md` line 3 opens "Use when someone is working out what a product
  should do **before it is built**", and `SKILL.md` line 8 names six verbs, none of which inspects a
  product that already exists. `README.md` repeats "the six verbs: install, discover, review, answer,
  decide, roadmap".
- **Means** — a person asking "record what this product actually does" matches neither the trigger
  phrases nor a route, so the recorder has no entry point even when the format allows it.
- **Cost if unknown** — the recorder runs only when someone remembers to run it by hand, which is the
  condition that let the journey go stale between 0.4.0 and 0.5.0.
- **Not in the code because** — a trigger is a sentence a person says; the repository cannot state
  which sentences should start it.
- **Cited by** — `README.md` § Decisions, the entry-point row; `SKILL.md` :: `## record`.
- **Dies when** — `SKILL.md` carries a route for recording an existing product and names the phrases
  that start it; `README.md` counts the verbs that exist.

## F4 — A closed metric row can stop being runnable without anyone noticing

- **Saw** (2026-11-30, `verify-outcome.sh --run`) — `18 rows: 10 ok, 3 loose, 0 planned, 7 drifted,
  3 command failures`. Three `walkthrough-trigger` rows have prose in the Command cell
  (`grep -c seek_flow_trail scripts/install.sh → 2, and …`) and exit `2`, `127`, `1`; one
  `done/walkthrough` row asserted `cmp -s templates/AGENTS.md walkthrough/AGENTS.md`, which became
  false the day 0.5.0 uncommented the edge in the local copy — a change that card wanted.
- **Means** — a row whose Command is a sentence is not a measurement, and a row that compares two
  files byte-for-byte breaks on the one difference the product deliberately introduces. Both keep
  printing a number while measuring nothing.
- **Cost if unknown** — the board reads `7 drifted` on perfectly healthy cards, so the next real drift
  arrives in noise nobody reads.
- **Not in the code because** — the checker executes what the row says; whether that string is a
  command or a description is a writing decision, and nothing in the repository constrains it.
- **Cited by** — `flow-trail/done/walkthrough/README.md` :: `Template and instance agree`, corrected in this session.
- **Dies when** — `verify-outcome.sh --run` reports no `command failures`, and no `Verify` cell
  compares files that the product deliberately keeps different.

## F5 — A row that runs the checker makes the checker re-enter itself

- **Saw** (2026-11-30) — this card's Outcome carried
  `verify-outcome.sh --run | grep -q '0 command failures'` as a measurement. Running the checker
  executed that row, which started the checker again, and the shell died at `SIGTERM` with
  `exit 137` and no output at all.
- **Means** — the checker runs every Command cell, so a Command that invokes the checker is unbounded
  recursion. A silent `137` is worse than a wrong number: nothing is printed, so it reads as a tool
  crash rather than a row that cannot exist.
- **Cost if unknown** — the next author writes the same row, sees the exit code, and spends the time
  on the tool instead of the claim.
- **Not in the code because** — the checker cannot know what a command does before running it; only the
  author knows a row measures the instrument.
- **Cited by** — `README.md` § Lessons, the checker row; `README.md` § Outcome, the paragraph under
  the table.
- **Dies when** — no Command cell in `flow-trail/` invokes `verify-outcome.sh`; a checker result is
  stated in prose or in `findings.md` instead.
