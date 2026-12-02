# 2026-12-02 — 0.7.0 recorded as four needs, and the upgrade left as a document

## The choice

- A `record` pass on 2026-12-02 read `README.md`, `docs/install.md` § Upgrade, `CHANGELOG.md` § 0.7.0,
  `scripts/bootstrap.sh` and `scripts/walkthrough-lint.sh`, and ran the lint plus both `--dry-run` plans.
- It added US-27 (why the front page changed), US-28 (a drift warning that names a release), US-29 (a
  plan that names the release it would install) and US-30 (an upgrade that moves the skill and leaves
  the rule to the person).
- It also removed a `@when`/`@then`/`@open` block US-14 carried twice — same bytes, same place — and
  corrected US-14's prose, which still said this file's passes stopped at § 10.

## Why

- 0.7.0 was tagged with nothing in the record saying it shipped. The previous pass wrote the same thing
  about 0.5.0; a release that lands without a line is the failure the recorder direction exists to stop.
- US-28 is where US-26 stops and this need starts. US-26 asks a copy to be told it fell behind and is
  still planned; what 0.7.0 added is the narrower thing — a warning that names the release whose text
  the copy holds. The two are not merged: US-28's warning has been seen firing, US-26's reader has not.
- US-28 first carried an `@open` saying the warning was never seen firing. It had been: on 2026-12-02 the
  0.5.0 rules in this repository printed `it is the v0.5.0 text …`, and restoring them printed nothing.
  The line stays removed and the need stays `@ship`, because the claim it makes is the one observed. What
  is unobserved is a consumer's copy, and that is US-26's question rather than this need's.
- US-30 is kept apart from US-23. "An upgrade moves to the newest tag" is the installer; "an upgrade
  leaves your old rule in place and you replace it" is what the documents now say. Recording only the
  first would let a reader assume the second does not exist.

## Rejected

- **Fold US-28 into US-26 to save a number.** The two look alike from outside and differ in the only way
  that matters here: one is a warning that fires, the other is a reader who acts on it. Merging them
  would let the observed half carry the unobserved half.
- **Say the upgrade replaces the rule files.** It does not: `install.sh` writes only a missing file. The
  documentation does the replacing, so US-30 says so rather than implying a step.
- **Fold US-27 into US-19.** The roadmap answers "what is built"; the front page answers "what is this
  for". A stranger reads the second before they ever ask the first.
- **Count this pass as covering the docs.** `README.md` and `docs/install.md` were read for what they
  claim, not verified line by line against behaviour; § 12's prose says what it did not inspect.

## What it costs

- The journey is now 30 needs, 16 of them `@ship`. Four of the newest are 0.7.0 documents and one
  warning, which a reader wanting behaviour will find thin.
- The silent-change warning names US-27 to US-30; this file is the receipt it looks for, not a card.
