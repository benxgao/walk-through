# Findings: walkthrough-trigger

What this card learned so far. Conclusions live in [`README.md`](./README.md). Ordered by what it
costs a reader **not** to know — not by when it was found. Each entry ends with what cites it.

## F1 — sddio already declares the edge and calls it from nowhere

- **Saw** (2026-11-30, `.sddio/context/config.json`) — one hook, `flow-trail`, `kind: external`,
  `events: ["knowledge.reconcile"]`, plus `.sddio/context/instructions.md` saying
  "A hook is a declaration. sddio never calls one."
- **Means** — the pattern to copy is a written edge plus a rule that reads it, not a callback. The
  same shape for `flow-trail@card.close → walkthrough@review` needs no executable.
- **Cost if unknown** — a session builds a `walkthrough` subcommand so flow-trail can call it, and
  the install gains a binary the paste-only promise cannot carry.
- **Not in the code because** — `config.json` is data; nothing enforces that a hook stays uncalled.
  Only the wording holds it.
- **Cited by** — `## Decisions`, the declared-edge row.
- **Dies when** — a real consumer needs the edge to run: it becomes an invocation, and the paste-only
  contract is renegotiated.

## F2 — The installer already detects seven harnesses and only writes three pointers

- **Saw** (2026-11-30, `scripts/install.sh`) — the link loop covers `.claude .codex .copilot
  .gemini .dsh .workbuddy-ai .codebuddy`; the pointer loop covers `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`.
- **Means** — `.copilot` gets a skill link and no pointer, so a Copilot session can invoke the skill
  by name but is never told the record exists at project start.
- **Cost if unknown** — Copilot is the one harness where the record is invisible unless a person
  asks for it, which is the failure the pointer exists to prevent.
- **Not in the code because** — the gap is a missing array element; the script never asserts that
  every linked harness also gets a pointer.
- **Cited by** — P4.1.
- **Check** — `grep -c add_pointer scripts/install.sh` is `3`; the link loop names seven apps.

## F3 — Neither installer has ever looked for the other product

- **Saw** (2026-11-30, both install scripts) — `grep -c flow-trail scripts/install.sh` is `0`, and
  `grep -c walkthrough ~/.workbuddy-ai/skills/flow-trail/scripts/install.sh` is `0` at v0.7.4. Each
  script writes its own pointer and its own folder and never tests whether the other exists.
- **Means** — the edge between the two layers exists only in `sddio_docs/adr/adr_100.md` and in a
  session's memory. Installing the second product leaves the first unaware, so the hook has to be
  added by a person who knows both names.
- **Cost if unknown** — a consumer installs both, gets two unconnected folders, and the card that
  closes never mentions the need it changed. The pair looks integrated and is not.
- **Not in the code because** — each script is written to stand alone, which is correct for the
  product it installs; what neither can say is that a second product may already be there.
- **Cited by** — P2.1, P2.2, `## Contract` items 2 and 3.
- **Dies when** — both scripts report what they found, and one product alone still lints clean.

## F4 — A journey edit is invisible to every existing check

- **Saw** (2026-11-30, `scripts/walkthrough-lint.sh`) — four rules mention `journey.md`, all
  structural (IDs, order, status, drift); `grep -c 'git log'` is `0`.
- **Means** — the linter can say a file is malformed but never that it changed in a commit no card
  mentions. The one trigger a machine could verify is absent.
- **Cost if unknown** — every mechanism in this card is a hope. With the rule, a silent change is a
  warning, and the warning is the evidence that the gate is worth writing.
- **Not in the code because** — "which card owns this diff" is judgement; the rule can only report
  the absence of any card, and must not decide which one should have owned it.
- **Cited by** — P1.1, `## Contract` item 4.
- **Check** — `grep -c 'git log' scripts/walkthrough-lint.sh` is `0` today.

## F5 — An edge written by appending produces a second edge

- **Saw** (2026-11-30, `scripts/install.sh`) — the first seek step appended the `## Edges` section to
  `walkthrough/AGENTS.md`. Run against a file an earlier version had already touched, it added a
  second `## Edges` heading, and the two were no longer comparable.
- **Means** — an install step that edits a section of a file must find that section, not add one. The
  step now uncomments the two lines the template already ships and touches nothing else.
- **Cost if unknown** — a second install silently doubles the declaration. The lint's drift check
  compares whole files, so it sees "many differences" and stops being a signal.
- **Not in the code because** — the template already contains the sentence; the only difference
  between a hooked and an unhooked project is two comment characters.
- **Cited by** — `## Contract` item 2, P2.4.
- **Check** — in a scratch repo, a paired install leaves one `## Edges` heading and a diff of exactly
  two lines; a second run prints `already declared`.

## F6 — The idempotency marker cannot be a string the template contains

- **Saw** (2026-11-30, `templates/AGENTS.md`) — `^## Edges` was the first choice of marker, then
  `card.close`. Both exist in the template, so a first install and a repeat install looked identical
  and the step never reported `already declared`.
- **Means** — the marker has to be a state only a hook produces: the edge line **uncommented**.
  Shipping the template's edge commented out is what makes that state exist.
- **Cost if unknown** — every run of `install.sh` looks like a first run, so the usage log grows one
  row per install and no reader can tell a hook from a repeat.
- **Not in the code because** — the template's job is to describe the edge; leaving it commented
  until a partner is found is a convention, not a schema.
- **Cited by** — P2.4, F5.
- **Check** — `grep -c '^flow-trail@card\.close' templates/AGENTS.md` is `0`;
  `grep -c '^flow-trail@card\.close' walkthrough/AGENTS.md` is `1`.

## F7 — A lint exemption is easy to write too wide

- **Saw** (2026-11-30, `scripts/walkthrough-lint.sh`) — exempting "any `AGENTS.md` that contains the
  edge" from the drift check also exempted a file with the edge plus an unrelated stray line, so real
  drift passed silently.
- **Means** — the exemption has to name the only tolerated difference. The check now normalises the
  template's two comment characters and diffs the result against the project copy; anything else
  still reports.
- **Cost if unknown** — the drift warning — the one thing keeping `walkthrough/` honest against
  `templates/` — stops firing exactly in the file that changes most.
- **Not in the code because** — "the difference is only the edge" is a judgement the diff can make;
  a substring test cannot.
- **Cited by** — `## Contract` item 3, P2.5.
- **Check** — both cases were tested: edge alone passes, edge plus a stray line warns.

## F8 — The silent-change rule never fired until its path was made literal

- **Saw** (2026-11-30, `scripts/walkthrough-lint.sh`) — three causes in a row: `git ls-files
  --full-name` returned empty for an untracked edit; `--show-prefix` yielded `walkthrough/journey.md`
  while `git -C "$ROOT"` already scoped to that folder, doubling the path; and the test edits targeted
  text the template placeholder does not contain.
- **Means** — the lint already runs `git -C "$ROOT"`, so the path it needs is `journey.md` and
  nothing more. Computed prefixes were the bug, not the fix.
- **Cost if unknown** — the rule is present, the tests pass, and the warning never appears. A check
  that cannot fail is worse than no check, because it reads as one.
- **Not in the code because** — there is nothing to generalise: the rule watches one file.
- **Cited by** — P1.3, `## Contract` item 4.
- **Check** — in a scratch repo: edit one `@then` and commit, the rule warns; add a file under
  `decisions/` or a card naming the need, and the warning goes away; remove `.git`, and it prints
  `nogit`.
