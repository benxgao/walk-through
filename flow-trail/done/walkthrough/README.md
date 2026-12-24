# Card: walkthrough — product requirements discovery for agents

Every session re-derived what the product was, in a different mood, from a different half of the chat,
and the answer came back different each time. This folder records what the product needs, why it
matters, and what nobody has decided yet — in Markdown one agent writes and the next one reads, with
nothing to install.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

0.4.0 ships a skill, four Markdown templates and three `bash` scripts. Installing is one pasted line
that ends by printing the version it read back from the manifest; the record needs no runtime, and a
need is allowed to be two sentences and an open question.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Runtime files in the repository | 20 under `packages/` and `tests/` | 0 | `git ls-files \| grep -E '\.(js\|mjs\|cjs)$' \| wc -l` | `test "$(git ls-files \| grep -E '\.(js\|mjs\|cjs)$' \| wc -l \| tr -d ' ')" -eq 0` |
| Template files a project receives | 7 in a copied folder | 3 at 0.4.0; 8 today, every one Markdown | `find templates -type f \| wc -l` | `test "$(find templates -type f \| wc -l \| tr -d ' ')" -le 8` |
| Installer language | an npm package | 3 `bash` scripts at 0.4.0; 4 today | `git ls-files scripts \| wc -l` | `test "$(git ls-files scripts \| grep -c '\.sh$')" -ge 3` |
| Recorded needs | 7, every one numeric | 8 at 0.4.0, one a qualitative outcome; 22 today | `grep -c '^### US-' walkthrough/journey.md` | `test "$(grep -c '^### US-' walkthrough/journey.md)" -ge 8` |
| Checks | a Node suite of 6 scenarios | one `bash` script | `bash scripts/walkthrough-lint.sh walkthrough \| tail -1` | `bash scripts/walkthrough-lint.sh walkthrough >/dev/null` |
| Template and instance agree | not checked | a warning when they differ, allowing the one joined edge | `bash scripts/walkthrough-lint.sh walkthrough` | `bash scripts/walkthrough-lint.sh walkthrough \| grep -q '0 error, 0 warning'` |
| Install entry points | `npm install -g` then `init` | one paste, or three lines by hand | `grep -c 'bash -c' README.md` | `grep -q 'bash -c' README.md` |

The 0.1.0 and 0.2.0 numbers — 7 stories, 6 collected scenarios, one red, 88 packages — are receipts
now; `findings.md` § Receipts has them with the commands that produced them.

The three became eight on 2026-12-03 (`done/walkthrough-ux`): one rule page that four files disagreed
about became the format, a write-time page, a read-back page and a first-pass page, plus a generated
`Timeline.md` and a one-row `decisions/README.md`. The budget row is a bound rather than an equality
because a count of pages is not the thing that makes an install expensive — a runtime would be, and
there is still none.

## Contract

What holds now the runtime is gone. A contract nobody can violate is decoration, so five lines only.

1. **The record is Markdown and nothing runs.** The only non-Markdown files are `scripts/*.sh` and
   `.claude-plugin/plugin.json`, a manifest: `git ls-files | grep -vE '\.(md|sh)$|plugin.json|LICENSE'` is empty.
2. **One copy of every template.** `scripts/walkthrough-lint.sh walkthrough` reports `0 warning`; a warning names the file that drifted.
3. **An install writes only the record.** `scripts/install.sh --dry-run .` lists links, one pointer and the pages under `templates/`, and no manifest; a second real run reports `(already there)` for every one.
4. **A need may be incomplete.** `templates/rules/journey.md` rules 2 and 3; `grep -c '^@open' walkthrough/journey.md` is 1 and nothing rejects it.
5. **IDs are assigned once.** `scripts/walkthrough-lint.sh` fails on a duplicate or out-of-order ID; deleting a need leaves a gap.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| Its own folder and vocabulary, no sddio imports | Neither layer reads the other's files, IDs or words; two `SPEC`-shaped things in one repository make a reader guess which binds | Product types added to `sddio_docs/` | `sddio_docs/adr/adr_100.md` |
| `journey.md` is the source; prose is never parsed | A generated file a human reads rots silently, and scenarios forced out of an unconverged discussion are fiction | Let the compiler interpret the prose | `templates/rules/journey.md` |
| Discovery is the product; tests are a future consumer | Runnable cases are desirable, not an entry condition: the first useful sentence is usually the one nobody can measure yet | Make the compiled suite the front door | `walkthrough/decisions/2026-11-30-the-product-is-discovery.md` |
| A need may be incomplete; `@then` is words | A format that demands a number before it accepts a sentence gets an invented number, which then outlives the sentence | Require a count or comparison per need | `templates/rules/journey.md` § Six rules |
| No runtime at all: the install copies flow-trail | The record is files, so the installer is `bash`; a Node package made a package manager the entry condition for a conversation | Keep the npm package with `compile`/`spec` as optional verbs | `scripts/install.sh`, `scripts/bootstrap.sh` |
| The repository root is the skill | A skill inside `walkthrough/skill/` died the moment that folder was deleted, taking two harness links with it | Keep the skill inside the product folder | `SKILL.md`, `.claude-plugin/plugin.json` |
| `templates/` is the only copy; `walkthrough/` is this repository's instance | The install used to copy the product *and* this repository's own journey, and nothing noticed the difference | Treat this repository's folder as the template | the drift check in `scripts/walkthrough-lint.sh` |
| The lint is `bash` and only reports | Every rule it holds is a `grep` or a `test -f`; a rule that needs a parser belongs to `review`, where a person reads the record | A Node suite with metrics, or a bespoke runner | `scripts/walkthrough-lint.sh` |
| flow-trail and BDD stay possible consumers, not phases | Naming them as roadmap phases re-creates the combined workflow the product had just left | Add a handoff command and a Gherkin exporter now | `SKILL.md` § install, step 4 |

## Lessons

- **A catch-all `Given` made every step ambiguous** — one generic step beside the real ones reported
  `6 scenarios (6 ambiguous)`, because cucumber matches definitions regardless of keyword. Next time:
  a state nobody claims compiles to a comment, not to a step.
- **"No dependencies" was true of the repository and false of the install** — the README said it while
  `init` wrote a `package.json` and a runner config. Next time: measure what the installer writes, not
  what the sentence promises.
- **Deleting the folder that held the skill broke two harness links silently** — they pointed into
  `walkthrough/skill`, and nothing noticed until a session could not load the skill. Next time: the
  installer repairs a link into a missing checkout instead of reporting it as existing.
- **A metric name outlives the runner that read it** — `@then duplicated_ids = 0` looked checkable and
  stopped being read the day the suite went. Next time: an outcome in words, and a linter that prints
  the number for a person to compare.

## Residual

- **R2 and R3 are being run outside this repository** — the owner takes the discovery pilot and the
  simplification pass to a real project and reports back. The card closes on that plan rather than on a
  measurement here: no first journey in a foreign repository has been read by a fresh session yet.
- **Whether the skill fires on its own description is unproven** — `SKILL.md` is linked into four harness
  folders; what has not been observed is a session starting without `/walkthrough`.
- **A consumer's copy can drift** — the linter warns, nothing enforces, and a consumer who never runs it
  sees nothing.
- **`bootstrap.sh` follows `main` when no tag exists** — deliberate and printed as
  `note no release tag found`; that path is what a fork or an untagged clone gets, and it has been run
  against neither.
- **A consumer repository keeps a compiled suite it can no longer run** — dropped: the suite was optional,
  its steps were never the record, and the folder still reads.

## Where the proof lives

| Question | Where |
| --- | --- |
| Does the record still hold together? | `scripts/walkthrough-lint.sh walkthrough` |
| What does a consumer receive? | `templates/`, and `scripts/install.sh --dry-run .` |
| How is a need written? | `templates/rules/journey.md` |
| Why was it done this way? | `## Decisions` above |
| What did we actually see? | [`findings.md`](./findings.md) |
