# Card: make the default record change

Three of seven consumer copies held the ten-line template with zero needs, none of the four that
had needs carried a single `@ship` line, and no consumer project had a release tag. This card adds a
`bootstrap` route and an install that runs it, lets a project with no release tag write
`@ship unreleased`, tells ordinary work to update the record, and makes an install replace an
untouched rule page from an older release.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

Published 2026-12-29 as `v0.13.0` at
https://github.com/benxgao/walk-through/releases/tag/v0.13.0 (commit `ace9b9a`). Measured after P5,
before the card closed.

Card/review: this card changed journey moment 18 — US-48 to US-51, all `@ship 0.13.0`.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| `bootstrap` route in SKILL.md | 0 | 1 | `grep -c '^## bootstrap' SKILL.md` | `grep -q '^## bootstrap' SKILL.md` |
| `@ship unreleased` in the journey rule | 0 | 2 | `grep -c '@ship unreleased' templates/rules/journey.md` | `grep -q '@ship unreleased' templates/rules/journey.md` |
| change-trigger sentence in the pointer | 0 | 1 | `grep -c 'After a change' templates/AGENTS.md` | `grep -q 'After a change' templates/AGENTS.md` |
| untouched old rule page after install | differs | same | `t=$(mktemp -d); mkdir -p $t/walkthrough/rules $t/home; git show v0.8.0:templates/rules/journey.md > $t/walkthrough/rules/journey.md; HOME=$t/home bash scripts/install.sh $t >/dev/null; cmp -s $t/walkthrough/rules/journey.md templates/rules/journey.md && echo same \|\| echo differs` | `t=$(mktemp -d); mkdir -p $t/walkthrough/rules $t/home; git show v0.8.0:templates/rules/journey.md > $t/walkthrough/rules/journey.md; HOME=$t/home bash scripts/install.sh $t >/dev/null; cmp -s $t/walkthrough/rules/journey.md templates/rules/journey.md` |
| lint note on an empty record | 0 | 1 | `t=$(mktemp -d); mkdir -p $t/walkthrough; cp -r templates/. $t/walkthrough/; bash scripts/walkthrough-lint.sh $t/walkthrough \| grep -ci 'no need'` | `t=$(mktemp -d); mkdir -p $t/walkthrough; cp -r templates/. $t/walkthrough/; bash scripts/walkthrough-lint.sh $t/walkthrough \| grep -qi 'no need'` |
| needs in the record | 47 | 51 | `bash scripts/walkthrough-lint.sh walkthrough` | `bash scripts/walkthrough-lint.sh walkthrough \| grep -q 'needs 51 '` |

## Contract

1. **An empty record has a route.** `SKILL.md` carries `## bootstrap`, and `install` runs it when the
   project already has product code — gate: `grep -c '^## bootstrap' SKILL.md` → `1`.
2. **A project with no release tag can say what exists today.** `@ship unreleased :: path :: string`
   is valid, and the release name replaces `unreleased` when one is tagged — gate:
   `grep -q '@ship unreleased' templates/rules/journey.md`.
3. **Ordinary work updates the record.** The pointer says to update the need after a change, and
   `discover` recomputes the summary and sets `cursor:` — gate: `grep -q 'After a change' templates/AGENTS.md`.
4. **An install upgrades an untouched rule page.** Bytes equal to any released template's bytes for
   that path are replaced; anything else is kept — gate: the install command in `## Outcome`.
5. **The check names an empty record.** Zero needs prints one `note` line and still exits 0 — gate:
   the lint command in `## Outcome`.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| `@ship unreleased` rather than a date or commit in the release slot | the slot is a name a reader compares with the changelog; `unreleased` says "in the product, no tag yet" without inventing a version | allow `@ship <date>` or `@ship <commit>` | `templates/rules/journey.md` |
| The installer replaces a page only when its bytes equal a released template | an edited page is the project's; a byte-equal old page is untouched and safe to replace | always overwrite rule pages | `scripts/install.sh` |
| `bootstrap` is a route in SKILL.md, not only a rule page | the empty record was reachable only from one sentence in `discover`, and `install` stopped after copying | leave the template as the only prompt | `SKILL.md` |

## Lessons

None yet.

## Residual

- **Existing consumer copies are not upgraded here** — the new installer does it on the next run;
  the seven copies read on this machine all match `v0.10.0` and five files per copy are replaced.
- **The first need written by `bootstrap` has never been observed in a fresh session** — the route
  is written and the lint note fires; a real install into a project with product code is the check
  that would prove it.

## Where the proof lives

| Question | Where |
| --- | --- |
| Does the behaviour still hold? | the Verify cells in `## Outcome` |
| How was it measured? | the Command cells in `## Outcome` |
| Why was it done this way? | `## Decisions` above |
| What did we actually see? | [`findings.md`](./findings.md) |
