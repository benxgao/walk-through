# Findings: walkthrough-ux

What this card learned by reading the product's own record, without changing it. Conclusions live in
[`README.md`](./README.md). Ordered by what it costs a reader **not** to know — not by when it was
found. Each entry ends with what cites it, so a claim that has stopped mattering can be found and
retired instead of outliving its usefulness.

## F1 — The same rule is written five times, and three of those copies disagree on the count

- **Saw** (2026-12-03, this repository) — `grep -n "Six rules\|seven rules\|Five routes\|ten markers"
  README.md walkthrough/AGENTS.md templates/AGENTS.md templates/rules/journey.md
  docs/install.md` prints `templates/rules/journey.md:71:## Six rules` beside
  `README.md:72: rules/journey.md   the format: ten markers, seven rules` and
  `README.md:159: The seven rules are in templates/rules/journey.md`, and
  `walkthrough/AGENTS.md:26:## Five routes` beside a `SKILL.md` that describes seven verbs.
- **Means** — a person who reads the front page is told there are seven rules, opens the file it names
  and counts six; a person comparing the routes table with the verbs table finds two different counts
  of the same thing. Neither copy is wrong on its own; the pair is.
- **Cost if unknown** — the reader stops trusting the counts and starts reading all four files to
  decide which one binds, which is the reading this folder exists to save.
- **Not in the code because** — the count is prose in four files and no script compares them; the
  linter reports `0 error` while they disagree.
- **Cited by** — this card, P0.5; `## Decisions`, the single-rule-file row.
- **Dies when** — one file states the count and the other three point at it:
  `grep -rn "## Six rules\|## Seven rules\|seven rules" README.md walkthrough/AGENTS.md
  templates/AGENTS.md` prints one hit.

## F2 — `@refuse` is counted by marker, so a refusal that explains itself does not read as one

- **Saw** (2026-12-03, `scripts/walkthrough-lint.sh` line 153) — `refused=$(grep -c '^@refuse'
  "$JOURNEY")`. The template tells the writer to put the reason on the same line (`@refuse <reason>`),
  so the count of refusals is `1` in this repository while `grep -c '^@refuse'` is also `1` — the two
  agree only because the one reason happens to sit on the marker line, 266 characters long. Put the
  reason on its own line, which the 100-character entry style would ask for, and the printed count
  becomes `0`.
- **Means** — the number printed under the summary is a count of lines that begin with the marker, not
  a count of needs that were refused. It is right today for a reason nothing enforces.
- **Cost if unknown** — a refused need that is written well reads as a draft in the summary line, and
  the one question a refusal must answer ("what did we decide against") is answered by a 266-character
  paragraph a reader skips.
- **Not in the code because** — the rule lives in `templates/rules/journey.md` § the ten markers, the
  check in a `grep`, and nothing compares what one calls a refusal with what the other counts.
- **Cited by** — this card, P0.4.
- **Dies when** — the template puts each reason on its own line and the checker counts both spellings:
  `grep -c "refused\|@refuse" scripts/walkthrough-lint.sh` names the second form, and this repository
  prints `refused 1` with the reason on the line after the marker.

## F3 — A commit can rewrite what a need promises and the silent-change rule still says nothing

- **Saw** (2026-12-03, `scripts/walkthrough-lint.sh`) — the silent-change rule diffs `HEAD` with
  `--unified=0` and warns on `^### US-` lines only. An edited `@then` or a `@ship` moved from `0.7.0`
  to `0.8.0` under an unchanged heading produces no warning.
- **Means** — the rule catches a need that moved, not a need whose promise changed. The recorder pass
  is precisely the pass that changes promises under stable headings, so the one habit this folder
  depends on is the one the check cannot see.
- **Cost if unknown** — the review that follows a release reads a diff in which "we verified this" and
  "we quietly hoped this" look identical, which is the confusion `@ship` exists to prevent.
- **Not in the code because** — the check is a `grep '^#'` over a diff; widening it to marker lines is
  a design choice, and nothing in the repository records that it was considered.
- **Cited by** — this card, P1.7; need US-25 in `walkthrough/journey.md`.
- **Dies when** — a commit that edits only a `@then` prints one warning:
  stage an edit to any `@then` with no heading change and run `bash scripts/walkthrough-lint.sh
  walkthrough`.

## F4 — `decisions/` holds pass journals, because no shape for a decision row was ever written

- **Saw** (2026-12-03, `walkthrough/decisions/`) — six files, 219 lines. Four of the six are dated
  narratives of a pass (`2026-12-02-four-needs-recorded-from-the-0.7.0-release.md`: "four needs
  recorded from the 0.7.0 release"), and two of the six contain the word `refuse` at all.
  `grep -lc refuse walkthrough/decisions/*.md` names two files.
- **Means** — `SKILL.md` § decide says "add one row to" that folder and turn the need into `@refuse`
  with its reason, but nothing says what a row is. A person following the verb writes a paragraph; a
  person reading the folder gets a diary.
- **Cost if unknown** — "why is this not being built" is answered by 219 lines, so it is answered by
  asking whoever wrote them, which is the state `@refuse` was introduced to end.
- **Not in the code because** — the folder holds prose by design and the linter counts files, not rows;
  need US-17 in `walkthrough/journey.md` already carries the matching open question, "Nothing dates a
  decision here".
- **Cited by** — this card, P0.4.
- **Dies when** — every refusal has one row whose fields can be read off by eye:
  `ls walkthrough/decisions/ | wc -l` equals the count of `@refuse` needs.

## F5 — Seventeen open questions and seven todos arrive unsorted, and only one need has no `@when`

- **Saw** (2026-12-03, `bash scripts/walkthrough-lint.sh walkthrough`) —
  `needs 30 · shipped 17 · planned 2 · open 17 · sources 34 · todo 7 · refused 1 · decisions 6`,
  and every `@open` line is a single bare marker with no word saying whether it waits on a person or
  on a command. One need of the thirty (US-7) carries no `@when`, and it is a `@refuse`, so "no
  `@when`" is not currently a signal of an unfinished need.
- **Means** — `review`'s instruction is "name what is still `@open` or `@todo` in one paragraph"; with
  24 such lines the paragraph is a list, and the owner is asked to triage 24 items at once.
- **Cost if unknown** — the 6 questions only the owner can settle are buried in the 18 that only a
  command can settle, so review stops happening and the open count only grows.
- **Not in the code because** — the markers carry no owner and no status; the file records that a
  question exists, never who is blocking it.
- **Cited by** — this card, P0.2 and P1.9.
- **Dies when** — a review can name the open questions that are waiting on a person:
  `grep -c '^@open' walkthrough/journey.md` and the subset tagged for a decision are both printed by
  the checker.

## F6 — A rule stated as six, seven and "a count" at once cannot be made to agree, only to stop counting

- **Saw** (2026-12-03) — the count lives in `templates/rules/journey.md:71` as `## Six rules`, in
  `README.md:72` and `docs/install.md:76` as `ten markers, seven rules`, and in `README.md:207` as
  `the seven verbs`; `walkthrough/AGENTS.md:26` says `Five routes`. The file the other three name
  declares six, so "make the counts agree" has no single number to agree on.
- **Means** — the review's P0.5 could only be done by picking one number and editing four files to
  repeat it, which is a fifth copy waiting to drift. sddio's answer to the same problem is structural:
  `instructions.md` is a router, `writing.md` says "reading it twice a session buys nothing", and the
  count appears nowhere.
- **Cost if unknown** — a session reads all four files to decide which binds, and the four-layer split
  is rejected as "more files", which is the opposite of what it buys: each layer costs a line in a
  table, not a rule a reader has to reconcile.
- **Not in the code because** — the linter checks structure, not prose, and `0 error` is printed
  while the four copies disagree.
- **Cited by** — this card, P0.5; `## Decisions`, the sddio-wins row.
- **Dies when** — no file restates a count:
  `grep -rn "six rules\|seven rules\|ten markers\|five routes\|seven verbs" README.md SKILL.md
  docs/install.md walkthrough/AGENTS.md` prints nothing but a path.

## F7 — Twenty-four open lines in one list is why review stopped, and `@open` here has no way out

- **Saw** (2026-12-03) — 17 `@open` and 7 `@todo` in one file, each a bare marker; `review`'s
  instruction is to name them in one paragraph. sddio splits the same distinction at write time —
  `Requirement → SPEC` (a command could falsify it), `Decision → ADR` (only a person can be told why),
  `Uncertainty → DISCUSSION` — and gives each a way out: promote into the stronger entry, then delete.
- **Means** — two changes, not one. The review's `@open decide` / `@open verify` puts the distinction in a
  space-separated word; sddio's puts it on a line that names who is being asked (`@ask decide | verify`),
  which reads as a question to a person rather than a category on a marker. The deletion half is the
  part this card must refuse: here an ID is never reused.
- **Cost if unknown** — an open question keeps its tag forever and the count only grows, or the deletion
  is copied in and a need disappears — both worse than 24 lines in one list.
- **Not in the code because** — the marker grammar records that a question exists; it records no
  owner and no exit, and no lint can tell "waiting on a person" from "waiting on a command".
- **Cited by** — this card, P0.2 and P1.9.
- **Dies when** — `grep -c '^@ask' walkthrough/journey.md` equals the number of open questions, and
  `review` can name the ones waiting on the owner without reading the other eighteen.

## F8 — `decisions/` and `STATUS.md` both re-create a document the repository already keeps

- **Saw** (2026-12-03) — `walkthrough/decisions/` holds six files and 219 lines, four of them dated
  pass journals; the review's P1.8 would add a `STATUS.md` that repeats each need's behaviour and
  anchor. sddio's rule is the opposite: "a fact that can be regenerated by reading one file is not
  knowledge; it is a second copy that drifts", and its own decisions are one ADR per entry, no dates in
  the body, `status/` split when it grows.
- **Means** — both proposed documents were second copies of something already written: the journals of
  the board's own `progress.md`, the status table of the needs' own `@ship` lines. The sddio shape that
  survives is a *generated* table — sddio's `sddio_docs/README.md` is a hand-kept index with columns,
  and a generated one is the honest version of it — so `STATUS.md` becomes `Timeline.md`, rewritten
  whole by `roadmap`, and `decisions/` keeps refusals only.
- **Cost if unknown** — two copies of the same status disagree by the second release, and the folder
  named `decisions` keeps answering "why" with a diary.
- **Not in the code because** — a folder is a convention, not a check; nothing compares `decisions/`
  with the refusals in the journey, and nothing notices a hand-written `STATUS.md` going stale.
- **Cited by** — this card, P0.4 and P1.8.
- **Dies when** — `grep -L refuse walkthrough/decisions/*.md` names nothing, and `Timeline.md` carries
  a "generated" line in row one.

## F9 — The new rule read nothing, because a path in git is not a path in the shell

- **Saw** (2026-12-03, `scripts/walkthrough-lint.sh`) — the promise rule compared `git show
  HEAD:journey.md` with the working file and reported nothing on an edit that changed a `@then`. The
  path a `git show` revision resolves is relative to the repository root, not to `-C "$ROOT"`, so the
  command exited `fatal: path 'journey.md' does not exist` into a `2>/dev/null`.
- **Means** — a rule that swallows its own failure is indistinguishable from a rule that found nothing.
  `walkthrough-trigger` F8 records the same shape of bug for the heading rule, a prefix that was
  computed twice.
- **Cost if unknown** — the card would have closed claiming a check it never ran, which is the exact
  failure the item exists to fix for everyone else.
- **Not in the code because** — a shell cannot tell "no changes" from "the tool refused to look"; only
  a run against an edit that must be reported can.
- **Cited by** — this card, P1.7; `## Lessons`, the F8 bullet; `flow-trail/usage.md` row for
  `walkthrough-trigger` F8.
- **Dies when** — a scratch copy edits one `@then` and the run prints
  `journey.md — US-4 changed a @then or a @ship`; adding a card naming `US-4` silences it.

## F10 — A fresh install is a legal state, and the checker called it an error

- **Saw** (2026-12-03, a scratch `install.sh` into an empty project) — `walkthrough-lint.sh walkthrough`
  printed `error walkthrough/journey.md has no '## At a glance' block`, on a record with zero needs, which
  is exactly the state `rules/bootstrap.md` exists for.
- **Means** — the summary is required once there is something to summarise, and requiring it earlier
  makes the product's own first minute a failing check.
- **Cost if unknown** — the first thing a new consumer runs reports an error about a file it just
  installed correctly, and the whole check reads as unreliable from minute one.
- **Not in the code because** — the rule was written against this repository, which has 41 needs, and
  a scratch install is the only way to meet the zero case.
- **Cited by** — this card, P0.1; `## Lessons`, the empty-install bullet.
- **Dies when** — `bash scripts/install.sh` into an empty directory and then the lint prints
  `0 error, 0 warning` with `needs 0`.

## F11 — Two closed rows asserted a number that only grows

- **Saw** (2026-12-03, `verify-outcome.sh --run`) — `done/walkthrough` asserted
  `find templates -type f | wc -l` **equals** 3 and `done/story-driven-agents` asserted 22 needs. Both
  were true on the day they closed; both read as `DRIFT` on a board where nothing was wrong.
- **Means** — a metric that only grows wants a bound, and a metric that changed shape wants its new
  number written beside the old one. `-eq` is right for a thing that must not move again, and a count
  of needs or pages is not that thing.
- **Cost if unknown** — three real drifts arrive inside a list where two are noise, and the checker
  teaches its reader to skim.
- **Not in the code because** — the checker compares a number to a number; whether that number is
  allowed to move is a judgement the row's author makes, and nothing records it.
- **Cited by** — `## Lessons`; `flow-trail/usage.md` row for `story-driven-agents` F4.
- **Dies when** — `verify-outcome.sh --run flow-trail` reports `0 command failures` and Drift only for
  the board's one older error.

## F12 — The card cannot hold the archive it displaces, and findings.md cannot either

- **Saw** (2026-12-03, `flow-trail-lint.sh`) — appending the six moved documents to
  `done/walkthrough/findings.md` produced `error E8 findings heading is not '## F<n> — ' / Reference /
  Receipts` and `warning W2 findings.md is 370 lines (cap 200)`.
- **Means** — a findings file is a numbered list of claims with a cost, not a place for verbatim
  history; and moving a document out of the record needs a destination the board's own rules allow.
  `archive.md` beside the card is one: the card's folder has no heading rule, and a closed card only
  forbids `progress.md`, `plan.md` and `*-rollout.md`.
- **Cost if unknown** — the obvious destination (the closed card that founded the product) is the one
  the linter rejects, so the next session either breaks the board or deletes the documents.
- **Not in the code because** — "where does displaced history go" is a board convention, and the board
  publishes its allowed shapes rather than checking intent.
- **Cited by** — this card, P0.4; `## Decisions`, the archive row.
- **Dies when** — the board lints clean with `archive.md` in the card and no archive section in any
  `findings.md`.

## Reference — what the record said before this card, verified 2026-12-03

| Question | Value | Where |
| --- | --- | --- |
| Rules a reader must get through before writing | 65 + 147 lines | `walkthrough/AGENTS.md`, `walkthrough/rules/journey.md` |
| Files that restate a rule or a count | 5 | `README.md`, `SKILL.md`, `walkthrough/AGENTS.md`, `templates/rules/journey.md`, `walkthrough/rules/journey.md` |
| Needs / shipped / planned / open / todo / refused | 30 / 17 / 2 / 17 / 7 / 1 | `bash scripts/walkthrough-lint.sh walkthrough` |
| Files in `walkthrough/decisions/` | 6, of which 4 are pass journals | `grep -L refuse walkthrough/decisions/*.md \| wc -l` |
| Frontmatter keys in the template | 2 (`approved`, `person`), no cursor | `sed -n '2,/^---$/p' templates/journey.md \| grep -c '^[a-z]*:'` |
| Length of the journey | 476 lines | `wc -l walkthrough/journey.md` |
| Refusal files that mention refusing | 2 of 6 | `grep -lc refuse walkthrough/decisions/*.md` |
| Longest refusal reason | 266 characters, one line | `awk '/^@refuse/{print length($0)}' walkthrough/journey.md` |

## Receipts

| What | Command | Output | Date |
| --- | --- | --- | --- |
| The record's own summary line | `bash scripts/walkthrough-lint.sh walkthrough` | `needs 30 · shipped 17 · planned 2 · open 17 …` | 2026-12-03 |
| Disagreeing counts | `grep -n "Six rules\|seven rules\|Five routes" README.md walkthrough/AGENTS.md templates/rules/journey.md` | four hits, two counts | 2026-12-03 |
| The board before this card | `bash ~/.workbuddy-ai/skills/flow-trail/scripts/flow-trail-lint.sh flow-trail` | `1 error, 0 warning` (E12 on a `usage.md` ref) | 2026-12-03 |
