# Card: giving the walkthrough layer a first minute a product manager can get through

Eleven improvements to the walkthrough layer, filed as written rather than summarised: each carries the
pain it removes and the experience it buys, and where sddio's shape disagreed with the review's, the item
was replaced rather than annotated (F6, F7, F8). Evidence: [`findings.md`](./findings.md).

## Outcome

0.8.0. The record opens with four lines a person reads in thirty seconds, every open question says who
it waits on, and `@ship` names a string a later session can check. One rule page became four with a load
table; `decisions/` is one row per refusal; the six documents it held are archived in
[`archive.md`](./archive.md). `rules/reconcile.md` and the `brief` grep are named and not built.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Rules a reader gets through before writing, start-up only | 212 lines, in two files | 44 lines, in one | `wc -l < walkthrough/AGENTS.md` | `test "$(wc -l < walkthrough/AGENTS.md)" -lt 80` |
| Rules loaded only at write time | 0 | 95 lines, one page | `wc -l < walkthrough/rules/writing.md` | `test "$(wc -l < walkthrough/rules/writing.md)" -gt 20` |
| Files restating a rule or a count | 5 | 0 | `grep -lE "Six rules\|seven rules\|Five routes\|seven verbs\|## Timeline" README.md SKILL.md walkthrough/AGENTS.md templates/rules/journey.md walkthrough/rules/journey.md \| wc -l` | `test -z "$(grep -lE "Six rules\|seven rules\|Five routes\|seven verbs\|## Timeline" README.md SKILL.md walkthrough/AGENTS.md templates/rules/journey.md walkthrough/rules/journey.md)"` |
| Open questions, none sorted by who is blocking | 17 untagged | 19, every one tagged | `grep -c '^@open' walkthrough/journey.md && grep -c '^@ask' walkthrough/journey.md` | `test "$(grep -c '^@open' walkthrough/journey.md)" -eq "$(grep -c '^@ask' walkthrough/journey.md)"` |
| Summary lines at the top of `journey.md` | 0 | one block, four lines | `grep -c '^## At a glance' walkthrough/journey.md` | `test "$(grep -c '^## At a glance' walkthrough/journey.md)" -eq 1` |
| Placeholders in the template a person must fill | 8 | 0 | `grep -c 'replace this' templates/journey.md` | `test "$(grep -c 'replace this' templates/journey.md)" -eq 0` |
| Frontmatter keys a person re-answers each session | 2 (`approved`, `person`) | 1 (`person`); `cursor` is computed | `sed -n '2,/^---$/p' templates/journey.md \| grep -cE '^(approved\|person):'` | `test "$(sed -n '2,/^---$/p' templates/journey.md \| grep -cE '^(approved\|person):')" -eq 1` |
| Journal documents outside `decisions/` | 4 of 6 | 0 of 1 | `grep -L refuse walkthrough/decisions/*.md \| wc -l` | `test "$(grep -L refuse walkthrough/decisions/*.md \| wc -l \| tr -d ' ')" -eq 0` |
| P0 and P1 group headings carried by this card | 0 | 2 | `grep -cE "^## P[01] " flow-trail/*/walkthrough-ux/README.md` | `test "$(grep -cE "^## P[01] " flow-trail/*/walkthrough-ux/README.md)" -eq 2` |


## Contract

1. **These eleven items are filed here, and the ticket is where they are answered.** The text below is
   the source, not a summary of it; an item is closed in the files it names, never by editing its text
   here. Where sddio overrode a line, the override is written in the item and F6–F8 say what it
   replaced. *If broken*: a later reader cannot tell a reworded item from a dropped one.
2. **The filing keeps its priority and its numbering.** P0 stays P0, P1 stays P1, and item 7 in `## P1`
   is the item a session would have called P1.7. Borrowed ideas sit inside the item they serve, not in
   a new priority band. *If broken*: two sessions work the same item.
3. **The seven borrowed shapes live in one of two places, and nowhere else.** Shapes an agent follows
   go in a rules file; shapes a person reads go in this repository, not in `templates/`. The two shapes
   that save a command cost a script, so they are named and unbuilt (P1.11). *If broken*: a borrowed
   idea quietly adds a runtime, which is the one thing this product refuses.
4. **No npm, no runner, no valid tool from sddio goes in unmodified.** sddio's admission test says a
   rule a command can check names the command, and one it cannot says it is judgement. A rule here that
   cannot say which is dropped, not softened.
5. **The board's own check runs.** The board's one error predates this card: the `usage.md` row
   `test:walkthrough/rules/journey.md` is a path, not a token (E12). It stays, and nothing here turns
   it into a second one. *If broken*: the card is unreadable to the linter and to whoever follows.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| The five P0 and five P1 items are kept, and a borrowed idea is folded into the item it serves | The ticket is what a later session reads; a paraphrase loses the two lines that say why anyone wanted it, and a second plan beside it is the second copy this repository keeps deleting | File one card per item, ten folders, and a third "sddio" card | `## Contract` item 1 |
| When the review's plan and sddio's shape disagree, sddio wins | sddio is the mature instance of the same idea, and its admission test, its two-part start and its timeline have each survived a release; the review's version existed for an hour | Keep the review's text and note sddio as a footnote | F6, F7, F8; `## Borrowed from sddio` |
| A borrowed shape that costs a command is named and not built | sddio ships `reconcile`. Copying it means a third script that parses Markdown, and the install promise is four files and a paste | Write the parser now, call it optional | P1.11; `## Residual` |
| `decisions/` holds only refusals; the pass journal is already the board | A folder named decisions that holds diaries is how "why did we turn this down" became 219 lines, and flow-trail already keeps a dated log per card | Keep the journals and add a `kind:` field to tell them apart | P0.4; F4 |
| The board's E12 stays | The row is another card's evidence, and a lint that is green because its evidence was rewritten is the failure `done/walkthrough-trigger` F8 records | Repair the row so both lints pass | `## Residual` item 3 |
| `verify-outcome.sh` stayed green in `doing/` | The After cells said `planned` until the work landed, and the checker skips that in `doing/`: a number never measured must not read as measured | Fill the After cells with target numbers at filing time | this card, `## Outcome` |
| `## Roadmap` is retired; `Timeline.md` is the only status table | Two statuses kept by hand disagree by the second release, and F8's own rule says a fact that can be regenerated is a second copy — a *generated* table is the exception it allows | Keep `## Roadmap` and add `Timeline.md` beside it | P3.3; `walkthrough/rules/journey.md` § Roadmap |
| A brand-new need is not a "silent change" | Adding a need is the normal result of a pass; the rule exists to catch a promise that moved without a word, and a check that fired on every addition is one people learn to skip | Warn on every added heading, as 0.5.0 did | `scripts/walkthrough-lint.sh` :: `moved` versus `is gone` |
| `decisions/` holds one index file, not one file per refusal | The folder must exist — install creates it and the lint checks it — and a table answers "what was turned down" in one screen; per-file documents are the shape that grew to 219 lines | One `decisions/<need>.md` per refusal | P2.2; `walkthrough/decisions/README.md` |
| The six displaced documents live beside this card | They hold the two arguments two rules still rest on, and a `git log` keeps the bytes but not the reading order; `findings.md` cannot hold them — the board's own lint rejects a heading that is not a finding | Delete them and rely on git | P2.2; [`archive.md`](./archive.md); F12 |
| The two stale history rows are repaired, not left to rot | A `-eq 3` and a `-eq 22` were true on the day they closed and false by 0.8.0; a checker that reads drift on healthy cards is the noise F4 of `story-driven-agents` describes | Leave them and explain the drift in this card | `## Lessons`; `verify-outcome.sh --run` |

## P0 · Deliverable within one week, using only Markdown or bash

| # | Improvement | Pain point it solves | Expected experience improvement |
| --- | --- | --- | --- |
| 1 | **Add a 10-line `## At a glance` (`## 一眼看全`) block at the top of `journey.md`**: one person line, `shipped N / planned N / unverified N / open N`, and the 3 `@open` items most worth answering first (ID + half a sentence). The agent recalculates coverage at the end of each session; the lint only verifies that it exists and that the IDs match. **(sddio revision: these three "most worth answering" entries are what its `start` prints, so this block is derived together with the `cursor:` in frontmatter rather than filled in by hand; see P1.11. The body of the block is still English; only the heading keeps Chinese.)** | Reading 476 lines gives no starting point | Understand "what this product is and where it is stuck" in 30 seconds without scanning the whole file |
| 2 | **Split `@open` into two kinds**: `@open decision` (the product manager decides; it goes into decisions) and `@open verify` (engineering runs it). With the same syntax plus one word, the lint reports a count for each. **(sddio revision: drop the extra punctuation; write both kinds as `@open <question>` plus an `@ask decide|verify` line. `@ask` is sddio's landing point for "only a person can be told why" and "a command can prove it wrong"; each `@open` in a need carries its own `@ask`, and they can be mixed.)** | 17 open questions with no way to tell whose work they are | `review` can say only "these 6 are waiting for you, those 11 for code", asking the right person once |
| 3 | **Reduce the template placeholders to 3 lines**: `@source` (required), `@then` (required), and `@open` (optional); put the rest in "when do I need this" comments. Change `@ship`, `@plan`, and `@todo` so the agent decides them at entry rather than leaving them to be written by hand. **(sddio revision: remove every `replace this` placeholder. An empty `journey.md` keeps only the question, person, and entry lines; when `start` sees no real needs, it loads `rules/bootstrap.md`, where every field has one template example; the automatic-decision half stays the same.)** | Start by choosing one of eight options | Produce one requirement in 3 minutes the first time |
| 4 | **Fix the `@refuse` count bug**: make the lint count only markers at the start of a line, or change the rule to "put the reason on the next line". Also specify the fields for one `decisions/` row: `date · need ID · who rejected it · reason in one sentence · what would make us reconsider`. **(sddio revision / this item's conflict is settled in sddio's favour: 1. write `@refuse` and its reason together as `@refuse <reason>`, without the four-field row; give "what would make us reconsider" its own `@reopen <condition>` line and count it only when written clearly, or omit it. 2. count needs, not markers: the lint counts needs with `### US-` headings under which `@refuse` appears, so the same need explaining itself twice is not counted twice. 3. `decisions/` holds only rejected decisions, one sentence of reason, zero history; sddio's own `dead-branches/` has reasons but no record. The rejected need already states its reason, so copying it into the folder is the second copy this card deletes; move recordings and pass journals into flow-trail cards. 4. sddio's original wording, "after promotion into SPEC/ADR, delete it and keep no history", conflicts with US-22 and rule 5, "IDs are never reused", so this card does not adopt it: sddio deletes the entry itself; this card deletes the copy of the reason while the ID still leaves a gap. That is how the two responsibilities are divided.)** | The checker and the rules contradict each other; decisions becomes a diary | Answer "why is this not being built" in one sentence instead of reading 219 lines |
| 5 | **Consolidate into one source**: make `rules/journey.md` the only rule file; `AGENTS.md` keeps only the entry point and three prohibitions; `SKILL.md` keeps only routes; unify the numbers (five/seven, six/seven). **(sddio revision / this item's conflict is settled in sddio's favour: split into four layers, and whoever drafts reads only one layer. 1. `AGENTS.md` = start-up layer: one entry line, three prohibitions, one on-demand loading table; no rule prose. 2. `rules/journey.md` = format layer: markers, rules, Roadmap, and examples for newcomers; no counts like "ten markers" or "six rules" in the prose, only links by heading. 3. `rules/writing.md` = writing layer, loaded only when creating or modifying a need; its first two sentences say "reading it when you do not need it is wasted time"; leave `@when` blank, delete a need, and the `@ship` anchor are each written only here. 4. `rules/checking.md` = checking layer, loaded only when running `record`, `review`, or explaining a lint result. `README.md` and `docs/install.md` no longer list the format; they only say "the format is in `walkthrough/rules/journey.md`; start loads it on demand".)** | Four places explain the same thing with different wording | Newcomers and new sessions read one source and do not get two versions |

## P1 · One to two weeks

6. **Change `@ship 0.7.0` into a verifiable anchor**: `@ship 0.7.0 :: scripts/install.sh`, a "version + file or command" that lets `record` check it again automatically instead of relying on someone remembering. US-17 already says "nobody has read the warning"; this step turns "claimed" into "checkable". **(sddio revision: anchors use its `refs` form, `path :: string still in that file`, never a line number — a line number goes stale on the next commit above it, and no check can tell "moved" from "gone"; keep the escape hatch `@ship 0.7.0 (anchor pending)`, and while the anchor is missing the gate still needs to see `::`, otherwise the line is an unfulfilled promise.)**
7. **Add a body-change rule to the lint**: when the same commit keeps a `### US-n` heading unchanged but changes `@then` or `@ship`, print a warning. This is the most obvious gap in the existing silent-change rule. **(sddio revision: warn only on lines preceded by `### US-` whose body changed since the last check; if the commit message says `[need:US-7]` or `[need:none]`, stay quiet — do not make writers run a command; let them type a few characters they already know.)**
8. **Add a `walkthrough/STATUS.md` file**: put the output of the `roadmap` route into a file, with three tables (shipped / planned / refused), each row = ID + one sentence of behaviour + anchor. It can be sent directly to a manager without pulling an agent to read it live. This is also the only "external artifact for people"; the other files can remain for agents. **(sddio revision: change the file, the table, and the generation moment. The file is `walkthrough/Timeline.md`, rewritten whole by `roadmap` at the end of a pass, not a new Markdown file that is permanently out of sync; the header follows `sddio_docs/README.md`: `Need | Status | Release | Anchor | Since`, where `Since` is the date of the last change; a row gives only the conclusion and the anchor, never copies the `@then` prose, because that would be the second copy the lint catches; the file carries a "generated, do not edit by hand" line; change nodes in `journey.md`.)**
9. **Give an explicit prompt for a blank `@when`**: leaving `@when` unwritten is currently legal, but `review` lists it as "prose with no action". Mark it explicitly in the file with `@todo user trigger not yet worked out`, which is harder to miss than being silently legal. **(sddio revision: `@when` stays optional; write one sentence in `writing.md` that "a blank `@when` is a clue for the next question, not a failure", and leave a blank `@when` in the `bootstrap.md` example so readers see it is legal — one rule is cheaper than another status line; if you genuinely need to record "why is it still blank", use `@todo reason`.)**
10. **Document the rule for "deleting a need"**: currently it says only "do not renumber", not whether a deleted ID is left blank or gets an `@refuse no longer needed` note. The latter fits more with "needs never disappear". **(sddio revision: deletion is deletion; the extra `@refuse no longer needed` sentence is the regenerable/repeated knowledge sddio explicitly forbids. One sentence in `writing.md` is "a deleted number stays deleted, never renumbered or reused; the gap is the evidence that you deleted it", and `checking.md` adds "non-consecutive IDs are information, not an error" — the lint already works that way.)**
11. **(introduced by sddio, new) Give `journey.md` frontmatter a timestamp point**: `cursor: <date> · <current version> · <commit>`, recalculated at the end of each pass; with `rules/bootstrap.md` (how to start when the file is first empty) and `rules/reconcile.md` (how to reconcile a record behind the code — **named, not implemented**). This is the foundation of P0.1, P0.3, and P1.6: whether a `@ship` anchor can be checked again and whether the `shipped / planned / unverified` numbers in `## At a glance` are correct both depend on having a "where did we last check" value. Install nothing — the value is one field, reconciliation is done by people, and `record` only reads its starting point from it.

## Lessons

- **A count in prose is a copy, and five copies disagreed** — the review said seven rules, the file said
  six, `AGENTS.md` said five routes and `SKILL.md` wrote seven verbs. No number was wrong on its own.
  Next time: when two files state the same count, delete every count and point at one file.
- **The anchor broke on its own author inside the hour** — renaming one lint message invalidated US-17's
  anchor, and the next run said so. That is the feature working on the person who wrote it.
- **F8 of `walkthrough-trigger` was already in the repository, and the same bug was written again** —
  `git show HEAD:journey.md` resolves from the repository root, not from `-C "$ROOT"`, so the promise
  rule read nothing and stayed silent. Every new rule was then proved by breaking the record in a
  scratch copy; a rule nobody has seen fire is a rule nobody knows is there.
- **An empty install is a legitimate state, and the checker called it an error** — a fresh record holds
  no needs, so a missing summary cannot be a defect. The rule waits for one real need now.


## Borrowed from sddio

Seven shapes, none of them requiring an install: a file an agent reads at four depths, a one-line
admission test, a dated cursor, an anchor that names a string instead of a line, a status that is
recomputed rather than written twice, one decision shape, and a prompt for whichever field is empty.
sddio's rule for which of them is enforceable came with them: a rule a command can check names the
command, and one it cannot says it is judgement.

Each landed inside the item it serves, not in a band of its own — the router and the load table in P0.5,
the empty file in P0.3, the summary in P0.1, the cursor in P1.11, anchors in P1.6 and P1.8, the
admission line in P2.4, `@ask` in P0.2, the second volume in P4.1, and the unbuilt `grep` in P1.12. The
longer table that mapped sddio's file names to these items was cut at close: four of its rows restated
the item beside them, and the rest are readable from the items.


## Residual

- **The two commands are named, not built** — `rules/reconcile.md` is in the load table and does not
  exist, and the `brief` grep is a command a person runs. Either one means a third script that parses
  Markdown, which is the decision this card rejects.
- **No consumer copy has taken 0.8.0.** The install writes the pages a copy lacks; nobody has watched a
  0.7.0 copy become 0.8.0. A copy that never adds a `## At a glance` block sees one intended error.
- **The second volume is allowed, checked, and unused here.** 41 needs still fit one file; splitting is a
  decision nobody has taken, and `journey-2.md` has only been exercised in a scratch repository.
- **`Timeline.md` takes `Since` from the dates a need's own lines name**, falling back to the generation
  date. It is not git-accurate.
- **The summary's counts are checked by string equality**, so a reworded count line reads as stale even
  when the numbers are right; the message prints the line to paste.
- **The board keeps one error older than this card** — E12 on a `usage.md` ref. It stays as filed, and
  `verify-outcome.sh --run` reports it as the only drift, which is also the evidence that the other rows
  were repaired rather than deleted.
- **The journey grew from 30 needs to 41.** US-31 to US-41 are this card's; the Outcome table measures
  the pages, because size is not what the card set out to change.
- **This card closes over two board warnings, and both are the shape it chose.** The README is 144
  lines against a 120 cap because Contract item 1 files eleven items verbatim and forbids trimming
  them; `findings.md` is 244 against a 200 cap because twelve findings at six fields each do not fit.
  Paying either cap means deleting the filing this card exists to preserve.


## Where the proof lives

| Question | Where |
| --- | --- |
| Do the ten items, plus one, still exist as filed? | `## P0`, `## P1`, and item 11's note in `## Borrowed from sddio` |
| Which line did sddio replace? | the bolded **(sddio revision ...)** inside each item; F6, F7, F8 |
| What was measured before? | [`findings.md`](./findings.md) § Reference, and the Before cells above |
| Which page did each item land in? | the After cells above; `walkthrough/journey.md` US-31 to US-41 |
| Where did the six `decisions/` documents go? | [`archive.md`](./archive.md) |
| What did the work learn that the card did not expect? | [`findings.md`](./findings.md) § F9 to F12 |
| Why is item 4 about a count that looks right? | [`findings.md`](./findings.md) § F2 |
| Why does item 7 matter more than item 1? | [`findings.md`](./findings.md) § F3 |
| What does the record say today? | `bash scripts/walkthrough-lint.sh walkthrough` |
