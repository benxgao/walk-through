# Archive: what `walkthrough/decisions/` held until 2026-12-03

Not part of the card's argument. Six documents moved out of the record when `decisions/` became a
one-row-per-refusal index, kept here so the reasoning behind two rules that still bind can be read in
the order it was written.

- Still the reason a rule exists: **the product is discovery**, and **writing is unobserved**. Their
  rules are in `templates/rules/`, and this is where they were argued.
- The two pass journals (2026-12-02) are the dated record of a recording pass; the board keeps those
  because `walkthrough/journey.md` cites the needs they produced and not the sitting.
Six documents, kept verbatim and demoted one level, moved out of `walkthrough/decisions/` by this
card's P0.4: a folder named `decisions` that holds dated passes and arguments is a second log, and the
journey's `@refuse` line plus one row in `decisions/README.md` answers "why is this not being built" in
a sentence. The reasoning is not lost; it stops being a place a reader has to walk through to find the
decision. The card keeps them because they are the only other copy: `git log` has the bytes, not the
reading order.

Two of them are still the reason two rules exist: discovery is the product, and writing is unobserved.
Their rules live in `templates/rules/`; this is where they were argued.

Source: `walkthrough/decisions/2026-11-24-the-home-and-the-first-journey.md` — moved 2026-12-03.

### 2026-11-24 — the home is its own repository, and the first journey is this product

#### The choice

- walk-through is the home of the walkthrough product: the folder, the skill, the rules, and the
  first compiled suite all live here, and a consumer copies the folder rather than linking to it.
- The first journey is **this product**, not the product that will consume it. The six stories a
  hand compile needs are the ones this repository can check today.

#### Why

- A card in another repository is a card about that repository. Every path in `walkthrough/` was
  already escaping into a consumer's tree, and the extraction drill was going to be the first time
  anyone noticed.
- The card's P1 asks for one scenario failing for the right reason. A journey about a chatbot nobody
  has built produces seven failures and teaches nothing; a journey about a folder that exists
  produces five passes and one honest red where the compile verb is missing.
- A consumer repository keeps its own journey. It is written there, during the install test, by the
  person who owns that product — which is the only way the journey is in someone's voice.

#### Rejected

- **Keep the journey about a consumer product in this repository.** It would be a document about a
  product that does not exist yet, checked by a suite with nothing to read. The first journey has to
  be falsifiable in the repository it sits in.
- **A git submodule from each consumer.** Moves the drift instead of removing it, and a submodule
  makes the folder's paths a repository boundary rather than a folder boundary.
- **An npm package with `walkthrough init`.** A build step and a version number for four markdown
  files and one skill; the copy is one `cp -r` and the diff is readable.
- **Leave the card in the consumer repository and plan here.** Two repositories, one card, and the board
  stops being the answer to "where were we".

#### What it costs

- A consumer's copy can drift from this one. The install test names the version it copied, and the
  compile diff is the only guard — cheap while there is one consumer, and a real decision at three.

Source: `walkthrough/decisions/2026-11-24-the-second-compile-is-a-drill.md` — moved 2026-12-03.

### 2026-11-24 — the second compile is a drill, and US-7 is refused

#### The choice

- The compile has no program behind it. It is a skill a person or a model performs, and the suite
  cannot perform it: a step definition has nothing to call, so US-7's `diff = 0` can never be
  asserted by a runner.
- US-7 is `@refuse`, compiled to a `@skip` scenario that carries the reason. The check that replaces
  it is a drill, run by a person on a copy: emit once, emit again with nothing changed, change one
  `@then`, emit a third time.
- Measured in that drill on 2026-11-24: `0` scenario lines moved between the second and third emit,
  `15` header comment lines gone between the hand-written spec and the first. The changed `@then`
  produced `2` lines in one scenario and touched no other story.

#### Why

- Rule 6 of `rules/journey.md` exists for this: `@refuse` compiles to a `@skip` carrying its reason,
  so a later implementer cannot build the refused thing by accident.
- A red scenario is indistinguishable from a broken repository. `npm run spec` exited non-zero on a
  clean clone, and the sentence that explained why lived in prose a stranger reads last.
- The want is real and stays in the journey with its ID. What is refused is not the want — it is the
  claim that a runner can prove it.

#### Rejected

- **Keep it red and say so on the front page.** Every clone pays for a distinction the exit code
  cannot carry, and "red on purpose" is what a repository says when nobody has fixed it.
- **Write a program so the step has something to call.** It contradicts the folder's single claim —
  no build step — and puts a second implementation of the compile beside the skill that is the real
  one. A `bin/compile.sh` with its own tests was already refused.
- **Delete US-7.** IDs are assigned once, and a want that disappears is exactly the silent skip the
  format calls unacceptable.
- **Keep the `diff` metric for later.** No scenario may name it, so it is vocabulary nobody uses,
  and on a dirty tree it would pass while asserting nothing. It is gone from `tech.md` and
  `tests/steps/metrics.js`.

#### What it costs

- The second compile is checked by a person following `SKILL.md`, not by the suite. Nothing fails
  when that drill stops being run.
- The refusal is invisible in the run: the suite collects five scenarios out of seven stories, and
  only `grep -c '^@refuse' walkthrough/journey.md` says why the two are missing.

Source: `walkthrough/decisions/2026-11-30-the-product-is-discovery.md` — moved 2026-12-03.

### 2026-11-30 — the product is discovery, not a suite

The choice: `walkthrough/` records what a product needs and why, while it is still being worked out.
Compiling that record into scenarios stays possible and stops being the point.

#### Why

- The failure was never a missing test. It was a session re-deriving what the product is, in a
  different mood, and getting a different answer.
- A format that demands a number before it accepts a sentence pushes the owner to invent one. The
  invented number then outlives the sentence it replaced.
- A repository with no chosen stack cannot be asked to pick a runner before it can describe its product.

#### The alternative that lost

Making the compiled suite the front door: `walkthrough init` writes tests, a manifest and a runner
config, and the journey is only valid once every `@then` is a defined step. It loses because it makes
a testing platform the entry condition for a conversation, and because the first useful sentence is
usually the one nobody can measure yet.

#### Consequences

- `init` writes the record and nothing else; `--with-tests` is the explicit path to the old setup.
- `@then` is words. A count is welcome when the owner actually gave one; inventing it is the defect.
- `@source` and `@open` are recorded and never compiled. They are what a later session reads first.
- `compile` and `spec` remain, marked as optional consumers. No new exporter, adapter or handoff
  command is promised, and nothing here depends on `flow-trail`.

Source: `walkthrough/decisions/2026-11-30-unobserved-by-default.md` — moved 2026-12-03.

### 2026-11-30 — the record is written without watching the person work

The choice: `walkthrough/` is maintained as a side effect of the work already happening. A session
infers a need from the change in front of it and offers the line back as a diff. Nobody is
interviewed, and no question list opens a session.

#### Why

- The person wanted the product described, not to be examined. A tool that asks five questions before
  the first edit is a second GrillMe with better manners.
- A wrong line is cheap: it is one diff, and the next session reads the corrected file. A wrong
  question costs attention that never comes back, and it costs it before any value is visible.
- The inference has evidence the interview does not: the code that changed, the card that closed, the
  transcript that produced both. That is a stronger `@source` than a hurried answer.

#### The alternative that lost

A guided session that opens with "who is this for, and what do they do today" and writes only the
answers. It loses because it makes a conversation the entry condition for a file that could have been
updated while nobody was looking, and because the first useful need usually appears mid-implementation.

#### Consequences

- `rules/journey.md` rule 7 and § Unobserved by default are the binding text; `walkthrough/AGENTS.md`
  repeats one sentence so a session cannot miss it.
- A session may write a need it inferred. `@source` names the observation — the code, the card, the
  transcript — rather than a conversation that never happened.
- Questions survive in one narrow place: an ID about to be reused, a `@refuse` the owner may not have
  wanted, or a `@ship` for something that does not exist. Those are permanent, so they are asked.
- Writing nothing is a valid session. The record's value is the diff it accumulates, not the count.

Source: `walkthrough/decisions/2026-12-02-four-needs-recorded-from-the-0.7.0-release.md` — moved 2026-12-03.

### 2026-12-02 — 0.7.0 recorded as four needs, and the upgrade left as a document

#### The choice

- A `record` pass on 2026-12-02 read `README.md`, `docs/install.md` § Upgrade, `CHANGELOG.md` § 0.7.0,
  `scripts/bootstrap.sh` and `scripts/walkthrough-lint.sh`, and ran the lint plus both `--dry-run` plans.
- It added US-27 (why the front page changed), US-28 (a drift warning that names a release), US-29 (a
  plan that names the release it would install) and US-30 (an upgrade that moves the skill and leaves
  the rule to the person).
- It also removed a `@when`/`@then`/`@open` block US-14 carried twice — same bytes, same place — and
  corrected US-14's prose, which still said this file's passes stopped at § 10.

#### Why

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

#### Rejected

- **Fold US-28 into US-26 to save a number.** The two look alike from outside and differ in the only way
  that matters here: one is a warning that fires, the other is a reader who acts on it. Merging them
  would let the observed half carry the unobserved half.
- **Say the upgrade replaces the rule files.** It does not: `install.sh` writes only a missing file. The
  documentation does the replacing, so US-30 says so rather than implying a step.
- **Fold US-27 into US-19.** The roadmap answers "what is built"; the front page answers "what is this
  for". A stranger reads the second before they ever ask the first.
- **Count this pass as covering the docs.** `README.md` and `docs/install.md` were read for what they
  claim, not verified line by line against behaviour; § 12's prose says what it did not inspect.

#### What it costs

- The journey is now 30 needs, 16 of them `@ship`. Four of the newest are 0.7.0 documents and one
  warning, which a reader wanting behaviour will find thin.
- The silent-change warning names US-27 to US-30; this file is the receipt it looks for, not a card.

Source: `walkthrough/decisions/2026-12-02-three-needs-recorded-and-none-invented-away.md` — moved 2026-12-03.

### 2026-12-02 — three needs recorded from the install, and none moved to make a list shorter

#### The choice

- A `record` pass on 2026-12-02 read `scripts/bootstrap.sh`, `scripts/install.sh`,
  `scripts/walkthrough-lint.sh`, `CHANGELOG.md` and a dry run of the install in this repository.
- It added US-23 (upgrade without deleting anything), US-24 (the pointer a new session finds) and
  US-25 (a need that moved is named), and it moved US-14 and US-17 to `@ship 0.6.0`.
- It added US-26 for the one thing the pass found broken: this copy's rules are pre-0.6.0 while the
  release is 0.6.0, and no check reports a rule that changed.
- The ten `@open` lines that remain are the pass's own edge, not leftovers: each names a thing the pass
  could not see. Two are new — who reads a warning, and how a copy learns which release it installed.

#### Why

- 0.5.0 shipped four functions and the record said nothing; the previous pass found them only because a
  card happened to be open. The bare minimum this pass can do is not repeat that: 0.6.0 shipped the
  `record` route, and the route had never been run over this repository by anything but its author.
- US-25 was recorded with `@todo`, because the silent-change rule was never seen firing — the tree was
  clean when the check ran. Writing "then the check prints the needs that moved" without that line
  would be the single claim the admission test forbids: a behaviour nobody has run.
- US-26 was not folded into US-17. "A need changed" and "the rule that governs the need changed" are
  found by different things, and a check that compares bytes cannot see the second.

#### Rejected

- **Move US-15 and US-16 to `@ship` because the markers landed in 0.5.0.** The markers exist; the moment
  that would write a future function under them has never been written. They stay planned, and the
  roadmap says so in words instead of borrowing a release number.
- **Rewrite `journey.md` § 9 so the number stops growing.** § 9 says what 0.5.0 did; rewriting it to hold
  what § 10 found would lose the date each need came from, which is the only thing `@source` is for.
- **Count the pass as a complete inventory.** Three routes read, one repository, no consumer. § 10 says
  in its prose what it did not inspect.

#### What it costs

- The journey is now 26 needs and the roadmap lists two of them as shipped-on-paper. A reader who only
  reads the roadmap gets a shorter story than the file tells.
- The silent-change warning is the only thing a later reader has to explain this commit. A row in
  `decisions/` naming the same needs was rejected as the second copy that drifts; this file is the row.
