# Discussions

<!-- entry -->
---
id: DISC-001
type: question
status: open
refs: [ADR-001, ADR-002]
---

## Which comes first: the journey, or the rules it is written in

- Recommended in the card: direction first — a rule set designed before use is a guess about how
  thinking happens.
- What happened: `rules/journey.md` landed one session before `journey.md`, because the format was
  the thing being argued about. The journey was then written against a rule file that already existed,
  which is the opposite order and cost nothing.
- 0.4.0 removes most of the question: `scripts/install.sh` copies `templates/` into a project, so the
  rule file is always there before the first need is written. What remains open is narrower — whether
  someone writes needs without reading it.
- The version still open: a **consumer's** first journey. Its rules arrive with the folder, so the
  question becomes whether a person can write a journey without reading them.
- What would settle it: one journey written by an owner who has not read `templates/rules/journey.md`,
  then a fresh session reading only the folder.
- The install test ran 2026-11-24 and did **not** settle it: the journey installed in a consumer
  repository was written by the agent, which had read the rules twice that morning.
- R2/R3 are being run in another project from 2026-11-30, on the owner's call; the card closed without
  a measurement here, so this stays open until that feedback arrives.
- Not in the code: nothing records what a person read before they wrote their first need.
