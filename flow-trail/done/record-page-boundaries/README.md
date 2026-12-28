# Card: keep the journey, persona and roadmap pages citing each other

`journey.md` described the person in its header while this repository's `walkthrough/persona.md` was
still the unfilled template, `roadmap.md` lines cited no journey need and no box was ticked, and
`journey.md` held 45 needs in one 720-line file. This card fills the persona page, makes the three
pages cite each other instead of restating each other, gives the roadmap checkbox a meaning, and
splits the record into `journey.md` and `journey-2.md` with a check that reads both.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

Measured 2026-12-29 after P5, before the card closed. The rule changes are prepared uncommitted for
Ben to commit, tag and release as `0.12.0`.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Placeholder tokens in `walkthrough/persona.md` | 35 | 0 | `grep -cE '<[^>]+>' walkthrough/persona.md \|\| true` | `test "$(grep -cE '<[^>]+>' walkthrough/persona.md)" -eq 0` |
| Roadmap lines citing a need | 0 | 9 | `grep -cE '\(US-[0-9]+' walkthrough/roadmap.md` | `test "$(grep -cE '\(US-[0-9]+' walkthrough/roadmap.md)" -eq 9` |
| Ticked roadmap boxes | 0 | 9 | `grep -cE '^- \[x\]' walkthrough/roadmap.md` | `test "$(grep -cE '^- \[x\]' walkthrough/roadmap.md)" -eq 9` |
| Journey volumes | 1 | 2 | `ls walkthrough/journey*.md \| wc -l` | `test "$(ls walkthrough/journey*.md \| wc -l \| tr -d ' ')" -eq 2` |
| Needs the lint reads | 45 | 47 | `bash scripts/walkthrough-lint.sh walkthrough` | `bash scripts/walkthrough-lint.sh walkthrough \| grep -q 'needs 47 ' && bash scripts/walkthrough-lint.sh walkthrough \| grep -q '0 error, 0 warning'` |

## Contract

1. **One page each, cited not copied.** `persona.md` says who the product serves; `roadmap.md` says
   what each repository delivers and in which stage; `journey.md` holds the numbered needs — gate:
   `grep -c 'persona.md' walkthrough/journey.md`.
2. **The journey names the same person as the persona.** `person:` is the primary persona's role
   name in `walkthrough/persona.md`, and the summary's first line starts with it.
3. **Roadmap lines cite needs and boxes mean delivered.** Every line that comes from a need carries
   `(US-<n>)`; `- [x]` means the repository delivers it today — gate:
   `grep -cE '^- \[x\]' walkthrough/roadmap.md`.
4. **Two volumes, one record.** `journey.md` holds US-1–US-25 and `journey-2.md` holds US-26–US-47
   in one ID space; each opens with its own `## At a glance`; the lint reads markers, anchors and
   counts from both — gate: `bash scripts/walkthrough-lint.sh walkthrough`.
5. **Rule pages match their templates.** `walkthrough/rules/*.md` copies equal `templates/rules/*.md`
   byte-for-byte — gate: `cmp templates/rules/journey.md walkthrough/rules/journey.md`.

## Decisions

| Decision | Why | Rejected alternative |
| --- | --- | --- |
| Keep three pages and slim the journey header | journey is the only page with IDs, status and `@ship` anchors; persona and roadmap carry none | delete `journey.md` or merge the three pages |
| Journey cites `persona.md` instead of describing the person twice | `walkthrough/rules/persona.md` already says not to copy the persona into `journey.md` | keep a second person description in the journey header |
| `- [x]` means the repository delivers the item today | the checkbox is already on every roadmap line; a second status word would be a second field | add a status column or word beside the box |
| Split at moment 11: `journey.md` keeps US-1–US-25, `journey-2.md` holds US-26–US-47 | both volumes land near twenty needs and the earlier moments stay where a reader starts | leave one 720-line file, or split by line count mid-moment |
| Record US-46 and US-47 as two needs | page boundaries and the second volume are two rules with different proofs | one combined need with two anchors |
| Ship the rule changes as `0.12.0` | rule pages changed for every installed copy, which is a MAJOR by `CHANGELOG.md` | a patch release with no changelog entry |

## Lessons

- **A template added a page but not its cross-reference.** When persona and roadmap arrived as
  templates, neither rule page told the journey or the roadmap to cite the other; the journey header
  and the roadmap lines were only checked by reading them. Next time: when a new page lands beside
  the journey, add its citation rule in the same change.
- **A summary count was read from `journey.md` only, though `VOLUMES` already read `journey-2.md`.**
  Splitting would have made the summary count wrong without a warning until the lint counted per
  volume. Next time: check every count and anchor loop uses `VOLUMES`, not `$JOURNEY`.

## Residual

- **The commit, tag and GitHub release for `0.12.0`** — Ben owns them; the working tree holds the
  prepared changes and `@ship 0.12.0` anchors.
- **The lint does not check that `person:` equals the first summary line** — it is a rule in
  `walkthrough/rules/journey.md`; a reader or a later check has to notice drift.
- **`cursor:` still names 2026-12-03 · 0.8.0 · b12b7c1** — updating it is the separate reconciliation
  pass named in `walkthrough/rules/checking.md`.

## Where the proof lives

| Question | Where |
| --- | --- |
| What does the persona page say? | `walkthrough/persona.md` |
| What do the journey and roadmap rules say? | `walkthrough/rules/journey.md`, `walkthrough/rules/roadmap.md` |
| Do the two volumes lint clean? | `bash scripts/walkthrough-lint.sh walkthrough` |
| How was it measured? | the Command column of `## Outcome` above |
| What did we actually see? | [`findings.md`](./findings.md) |
