# 2026-12-02 — three needs recorded from the install, and none moved to make a list shorter

## The choice

- A `record` pass on 2026-12-02 read `scripts/bootstrap.sh`, `scripts/install.sh`,
  `scripts/walkthrough-lint.sh`, `CHANGELOG.md` and a dry run of the install in this repository.
- It added US-23 (upgrade without deleting anything), US-24 (the pointer a new session finds) and
  US-25 (a need that moved is named), and it moved US-14 and US-17 to `@ship 0.6.0`.
- It added US-26 for the one thing the pass found broken: this copy's rules are pre-0.6.0 while the
  release is 0.6.0, and no check reports a rule that changed.
- The ten `@open` lines that remain are the pass's own edge, not leftovers: each names a thing the pass
  could not see. Two are new — who reads a warning, and how a copy learns which release it installed.

## Why

- 0.5.0 shipped four functions and the record said nothing; the previous pass found them only because a
  card happened to be open. The bare minimum this pass can do is not repeat that: 0.6.0 shipped the
  `record` route, and the route had never been run over this repository by anything but its author.
- US-25 was recorded with `@todo`, because the silent-change rule was never seen firing — the tree was
  clean when the check ran. Writing "then the check prints the needs that moved" without that line
  would be the single claim the admission test forbids: a behaviour nobody has run.
- US-26 was not folded into US-17. "A need changed" and "the rule that governs the need changed" are
  found by different things, and a check that compares bytes cannot see the second.

## Rejected

- **Move US-15 and US-16 to `@ship` because the markers landed in 0.5.0.** The markers exist; the moment
  that would write a future function under them has never been written. They stay planned, and the
  roadmap says so in words instead of borrowing a release number.
- **Rewrite `journey.md` § 9 so the number stops growing.** § 9 says what 0.5.0 did; rewriting it to hold
  what § 10 found would lose the date each need came from, which is the only thing `@source` is for.
- **Count the pass as a complete inventory.** Three routes read, one repository, no consumer. § 10 says
  in its prose what it did not inspect.

## What it costs

- The journey is now 26 needs and the roadmap lists two of them as shipped-on-paper. A reader who only
  reads the roadmap gets a shorter story than the file tells.
- The silent-change warning is the only thing a later reader has to explain this commit. A row in
  `decisions/` naming the same needs was rejected as the second copy that drifts; this file is the row.
