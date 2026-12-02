# Usage

One row each time a later task actually used a finding from a card. Append-only; the newest row
goes last, so a diff shows only what was added.

Reading a card is not usage, and neither is a row without a ref that resolves. Two kinds:

- `applied` — the finding changed what was done.
- `falsified` — the finding was no longer true when someone relied on it.

`via` records how it was found, which is the part worth debugging: `grep`, `hook`, `readme`,
`memory` (remembered without reading — plausible, and worth a second look).

| Date | Card | Finding | Kind | Via | Ref | What it changed |
| --- | --- | --- | --- | --- | --- | --- |
| 2026-11-24 | walkthrough | F4 | applied | readme | commit:b2f0903 | the install paragraph now says four product files land and the consumer writes two more, instead of "six files land" |
| 2026-11-24 | walkthrough | F2 | applied | grep | commit:b2f0903 | the first real emit deleted the fifteen header lines, so `rules/journey.md` gained a bullet saying the header is regenerated |
| 2026-11-30 | walkthrough-trigger | F3 | applied | hook | test:walkthrough/AGENTS.md | the walkthrough install found flow-trail and wrote the `card.close` edge, so the two layers were joined by a step instead of by hand |
| 2026-11-30 | walkthrough | F9 | applied | readme | test:walkthrough/AGENTS.md | the recorder extended the discovery scope instead of becoming a planning or test workflow |
| 2026-12-02 | story-driven-agents | F1 | falsified | grep | walkthrough/rules/journey.md | `grep '@ship 0.4.0'` no longer describes the record: this repository's copy held the 0.5.0 rules while the release was 0.6.0, and the drift warning stayed silent because `cp` restamps a stale copy. The warning now names the release a copy fell behind |
