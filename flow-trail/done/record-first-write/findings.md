# Findings: record-first-write

What this card learned. Conclusions live in [`README.md`](./README.md). Ordered by what it costs a
reader **not** to know — not by when it was found. Each entry ends with what cites it, so a claim
that has stopped mattering can be found and retired instead of outliving its usefulness.

## F1 — Every consumer copy was an untouched v0.10.0 rule page, so an install that replaces released templates upgrades all of them

- **Saw** (2026-12-29, seven sibling repositories) — every `walkthrough/rules/journey.md` hashes
  equal to `v0.10.0:templates/rules/journey.md`; none equals `v0.11.0` or later, while the linked
  skill is 0.12.1. A temp copy of one consumer folder run through the new installer replaced
  `AGENTS.md` and four rule pages, kept `journey.md` and the edited `persona.md`.
- **Means** — the copies did not fall behind because the projects edited them; they fell behind
  because `install.sh` kept every existing file. The byte-equality test reaches them without
  touching anything a project wrote.
- **Cost if unknown** — a reader would assume every old copy is edited and needs hand-merging, and
  keep a manual upgrade step the installer can do.
- **Not in the code because** — the seven copies live outside this repository; no file here names
  their text or their tags.
- **Cited by** — `scripts/install.sh :: untouched_copy`, `templates/AGENTS.md :: After a change`
- **Check** — `grep -q 'untouched_copy' scripts/install.sh`

## F2 — No consumer project has a release tag, so `@ship` had no value a consumer could write

- **Saw** (2026-12-29, seven sibling repositories) — `git tag` is empty in all seven; the four
  populated records hold 0 `@ship` lines across 29 needs, and two cursors say `0.0.0`.
- **Means** — the marker that claims "this exists today" was unreachable outside a tagged
  repository; every consumer need landed as planned, open or unverified.
- **Cost if unknown** — a consumer session invents a version or writes `@open` for behaviour it
  just saw in the code, and the record never answers what the product does today.
- **Not in the code because** — the tags and the records are in other repositories.
- **Cited by** — `templates/rules/journey.md :: @ship unreleased`
- **Dies when** — every consumer project tags a release and writes `@ship` with a version.

## F3 — An empty record passed the lint silently, so nothing said the folder was still the template

- **Saw** (2026-12-29, temp copy of `templates/`) — before this card, `walkthrough-lint.sh` on a
  fresh copy printed `0 error, 0 warning` and no line about the missing need.
- **Means** — the default state looked healthy; the only prompt was a sentence in the template.
- **Cost if unknown** — a session runs the check, sees it clean, and leaves the template in place.
- **Not in the code because** — this was the absence of a check; the current script now has it.
- **Cited by** — `scripts/walkthrough-lint.sh :: holds no need yet`
- **Check** — `t=$(mktemp -d); mkdir -p $t/walkthrough; cp -r templates/. $t/walkthrough/; bash scripts/walkthrough-lint.sh $t/walkthrough | grep -qi 'holds no need yet'`

## F4 — Three rule pages said the template ships with a person and a cursor; it shipped with two empty lines

- **Saw** (2026-12-29, `templates/journey.md` against `templates/rules/bootstrap.md` and
  `templates/rules/writing.md`) — the template holds `person:` and `cursor:` empty and one question;
  both rule pages and US-33 said it "ships with a person, a cursor and one question".
- **Means** — a session checking the file against the rule read a contradiction and could not tell
  whether the template was broken or the rule was.
- **Cost if unknown** — a session edits the rule to match the file, or fills the template with a
  made-up person to make the sentence true.
- **Not in the code because** — the contradiction was prose in two pages; the wording now matches.
- **Cited by** — `templates/rules/bootstrap.md :: ships with an empty`
- **Dies when** — the template gains a filled person or cursor line.

## Receipts

| What | Command | Output | Date |
| --- | --- | --- | --- |
| Consumer copies holding the template | `for d in btob-service-modules certifai-cron playbox; do grep -c '^### US-' ../$d/walkthrough/journey.md; done` | `0` `0` `0` | 2026-12-29 |
| `@ship` lines across the four populated copies | `grep -h '^@ship' ../btob-*/walkthrough/journey.md \| wc -l` | `0` | 2026-12-29 |
| Release tags across the seven copies | `for d in btob-* certifai-cron playbox; do git -C ../$d tag; done` | empty | 2026-12-29 |
| Needs in the record after P1 | `bash scripts/walkthrough-lint.sh walkthrough` | `needs 51 · shipped 34 · planned 6 (next 6, later 0) · unplaced 10 · open 20 (decide 14, verify 6)` | 2026-12-29 |
| Rule pages the new installer replaced on a real consumer copy | `t=$(mktemp -d); cp -r ../btob-service-modules/walkthrough $t/walkthrough; HOME=$t/home bash scripts/install.sh $t \| grep -c 'updated'` | `5` | 2026-12-29 |
