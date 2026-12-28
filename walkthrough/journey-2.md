---
person: Product owner
---

# Product owner — the following moments

Who this person is, what they need from the product, and what it deliberately does not cover:
`walkthrough/persona.md`. The first ten moments are in `journey.md`; the pair is one record with
one ID space.

## At a glance

Product owner with an idea, a coding agent, and an unfinished record.
shipped 24 / planned 0 / unverified 2 / open 7
Questions to settle: US-37 (does a rewritten table stay honest), US-39 (how old the record is), US-48 (may an install write the first need)

## 11 · Running a copy that fell behind

Two copies of the same folder now disagree, and nothing said so: the rule a session reads in this
repository is one release behind the rule a new project receives.

@state the record is installed in a project that has not upgraded

### US-26 · Wants a record written under an older copy to be told it is behind

The admission test changed in 0.6.0, and a copy that keeps the old one silently skips the behaviours it
could most easily verify. The check already knows how to report a copy that drifted from `templates/`.
Nobody has run it on a copy that receives updates.

@source 2026-12-02 — `scripts/walkthrough-lint.sh` :: the drift rule, a `cmp` against `templates/`
@source 2026-12-02 — `walkthrough/rules/journey.md` in this repository carried the 0.5.0 text until
this pass copied `templates/` over it; nothing had reported the difference
@source 2026-12-02 — `.claude-plugin/plugin.json` → `0.6.0`; `flow-trail/usage.md` → last row 2026-11-30

@when compares a record installed at an older release with the one that ships now
@then a rule that changed since the copy's install is named, with the release that changed it
@then the needs the person wrote are left alone
@open the check cannot see the difference: it reports a difference in bytes, not a difference in a rule, and here it reports none
@ask verify

A copy a session has reconciled now names its release and commit in `cursor:` — US-39 — so the first of
those two questions is answered by a line in the file rather than by nothing at all.

## 12 · The front page and the first thing a copy is told

0.7.0 shipped with nothing in this file saying so: a rewritten front page, and an upgrade whose one
visible gain is a warning that did not exist before. Both are things a person meets before writing a
need, so they are recorded here first.

What this pass inspected: `README.md`, `docs/install.md` § Upgrade, `CHANGELOG.md` § 0.7.0,
`scripts/bootstrap.sh` and `scripts/walkthrough-lint.sh`, plus a lint run, an install `--dry-run` and a
bootstrap `--dry-run` in this repository. What it did not: the rendering of the README on GitHub, a
consumer copy receiving the upgrade, and the drift warning firing on a real stale copy.

@state the product is at 0.7.0 and the person is reading the front page, or upgrading a copy

### US-27 · Wants the product explained before its file layout

A stranger arriving at the front page met a repository map first and a reason second. The reason is the
part they came for: every session re-derives a product the chat no longer holds.

@source 2026-12-02 — `CHANGELOG.md` :: `## [0.7.0]` → `README.md` rewritten around the two jobs
@source 2026-12-02 — `README.md` :: `## The problem, in one record`, `## Two jobs, one record`, `## Where it fits`

@when opens the front page with no prior knowledge of the product
@then the problem is stated before the folder structure
@then two uses are shown as sessions — one before anything is built, one after the first release
@then where the product sits beside `AGENTS.md`, flow-trail and sddio is named in one place
@ship 0.7.0 :: README.md :: ## The problem, in one record

### US-28 · Wants to be told that a copy of the rule is older than the release

An upgrade moves the skill and never the person's needs, so the rule a session reads in their project can
be the one an older release shipped. Nothing in `walkthrough/` records which release installed it, so the
check compares the file's bytes against each published template instead.

@source 2026-12-02 — `scripts/walkthrough-lint.sh` :: the drift rule, matched by `hash-object`, not `mtime`
@source 2026-12-02 — `CHANGELOG.md` § 0.7.0 names the old copy as the defect it fixes
@source 2026-12-02 — this repository: the 0.5.0 rules warned `it is the v0.5.0 text and
templates/rules/journey.md has changed since`, and restoring them from `templates/` printed nothing

@when a rule file copied from an older release still sits in the project
@then the check prints a warning naming that release and saying the template has changed since
@then the needs in `journey.md` are not reported as part of the drift
@ship 0.7.0 :: scripts/walkthrough-lint.sh :: it is the

### US-29 · Wants to know which release an upgrade would install before it runs

The upgrade asks the remote for its newest tag, and the plan prints that tag first, so a person who asked
to see the plan has a version to check. A dry run reports what is installed now without moving anything.

@source 2026-12-02 — `scripts/bootstrap.sh` :: `newest_ref()`, the `release` line under `--dry-run`
@source 2026-12-02 — `bash scripts/bootstrap.sh --dry-run .` here: `release  v0.7.0`, `remote   0.6.0`

@when runs the bootstrap with `--dry-run`
@then the first line names the release that would be installed
@then a second line names the release currently in `~/.walkthrough`, or `not installed`
@then nothing is written and no clone is fetched
@ship 0.7.0 :: scripts/bootstrap.sh :: release  %s

### US-30 · Wants an upgrade to stop at the rule an older copy keeps, not at the needs

Both written documents say the same thing to the person: replace two rule files from the newest
`templates/` and leave the journey alone. The product does not perform that replacement.

@source 2026-12-02 — `docs/install.md` :: `## Upgrade`
@source 2026-12-02 — `CHANGELOG.md` § 0.7.0 :: "upgrade only if you want the drift warning and the new README"

@when reads what an upgrade does and does not move
@then the two rule files are named as the ones a person replaces by hand
@then `journey.md` is stated as never touched
@open replacement is documentation, not a step: `install.sh` still writes only a missing file, so an upgrade alone leaves the old rule in place
@ask verify

## 13 · One page, one shape, one check

0.8.0 changed how the record is read before it changed what the record says: four rule pages instead of
one, a summary at the top, a tag on every open question, a string an `@ship` can be checked against, and
a generated table where a hand-kept roadmap used to be.

What this pass inspected: every page under `templates/`, both rule copies, `scripts/walkthrough-lint.sh`,
`scripts/install.sh`, `README.md` and `docs/install.md`, plus a lint run and an install `--dry-run`. What
it did not: a consumer copy taking the 0.8.0 upgrade, and a second volume in real use.

@state the record is at 41 needs in one file, and the person reading it needs the first answer first

### US-31 · Wants the first screen to say where the product stands

A person opening a 700-line journey learns the product's shape by reading 700 lines. The summary costs
ten lines and answers the three questions they arrived with: whose product this is, how much of it
exists, and what to settle next.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P0.1
@when opens walkthrough/journey.md
@then the person, four counts and the three next questions are on the first screen
@then every ID the block names is a need, and the counts are recomputed at the end of a pass
@open whether four counts are the right four
@ask decide
@ship 0.8.0 :: walkthrough/rules/journey.md :: ## The summary at the top

### US-32 · Wants to know which open questions are waiting on them

An open question carries no owner, so a review asks the owner to triage nineteen questions that six of
them are about. `@ask` names what would settle each one, and the count waiting on a person is the list to
put in front of them.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P0.2
@when asks what is still unclear
@then each open question says whether a person decides it or a command verifies it
@then the lint counts both, and the review reads out only the first
@ship 0.8.0 :: walkthrough/rules/journey.md :: `@ask` per `@open`

### US-33 · Wants the first need to take three answers, not eight blanks

A template with eight `replace this` lines is a form, and a filled-in form is what this folder exists to
avoid. An empty record asks one question, and `rules/bootstrap.md` carries the three that follow, each
with an example rather than a field name.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P0.3, P1.9
@when installs walkthrough and opens walkthrough/journey.md
@then the file holds a person, a cursor and one question, and no placeholder to delete
@then the first need can be written from three answered questions
@then a need with no `@when` is shown as legal beside one that has it
@ship 0.8.0 :: walkthrough/rules/bootstrap.md :: ## Three questions

### US-34 · Wants to read one page at start-up and the rest only when writing

Four pages explain the same rule in different words, so a session reads all four to decide which binds.
One start-up page, a table saying when each other page is read, and a cost line at the top of each: a
session reads one page, and the other three say so when the moment comes.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P0.5, P1.10
@when starts a session in a project that keeps a record
@then one page says what to read, what this folder never does, and which page holds what
@then each rule page is read only at the moment it is needed
@then a deleted need leaves a gap, and the check calls that information rather than an error
@ship 0.8.0 :: walkthrough/AGENTS.md :: ## Read this, when

### US-35 · Wants "shipped" to be re-checkable instead of remembered

`@ship 0.7.0` said a release and nothing a later session could check. An anchor names a path and a string
still in that file, so the claim has somewhere to point that survives the next commit above it — and goes
quiet no more than one edit after it stops being true.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P1.6
@when reads an @ship line
@then it names a release, a path and a string still in that file, never a line number
@then an anchor whose string is gone is reported, and `(anchor pending)` is allowed and counted
@ship 0.8.0 :: scripts/walkthrough-lint.sh :: is no longer in

### US-36 · Wants a changed promise to be named by the check

The silent-change rule watched headings, so a `@then` rewritten under an unchanged heading was invisible.
That is the edit a recording pass makes most often: the need stays, the promise moves.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P1.7
@when a `@then` or a `@ship` changes and its heading does not
@then the check names the need, unless a card, a decision or `[need:US-<n>]` explains it
@then `[need:none]` is accepted for a commit that deliberately touched no need
@ship 0.8.0 :: scripts/walkthrough-lint.sh :: changed a @then or a @ship

### US-37 · Wants to hand the record over as one table

A person asked "what is built" and got three lists read out by an agent. The same answer is a table they
can send on: one row per need, the status, the release, the anchor and the date it last moved.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P1.8
@when asks what is built, what is next, or what was dropped
@then `walkthrough/Timeline.md` is rewritten whole, and says on its first line that it is generated
@then a row carries the ID, the status, the release, the anchor and the date, and no outcome in prose
@open whether a file rewritten at every roadmap stays honest between releases
@ask verify
@ship 0.8.0 :: walkthrough/Timeline.md :: Generated by the `roadmap` route

### US-38 · Wants a refusal to be one line with a way back

A refusal used to be a 266-character line in the journey and a diary in `decisions/`. It is now one
clause, a condition that would bring the need back, and a row in an index a person can read in a screen.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P0.4
@when says a need is out
@then the need carries `@refuse <reason>` and, when one exists, `@reopen <condition>`
@then `decisions/README.md` gains one row and no narrative, and the two copies say the same clause
@then a refusal is counted on the need, so a well-written one is not counted as a draft
@ship 0.8.0 :: walkthrough/rules/writing.md :: ## A refusal is two lines

### US-39 · Wants the check to say how old the record is

"Behind" was a feeling. A cursor names the date, the release and the commit the record was last
reconciled against, so a session can say how far behind it is instead of guessing — and a copy can name
the release it holds without a file that tracks it.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P1.11
@when opens a record whose frontmatter carries a cursor
@then the date, the release and the commit of the last reconciliation are on the page
@then a session that finds it older than the code says so, and reconciliation is named as its own step
@open `rules/reconcile.md` is named in the load table and not written; the step is still judgement
@ask decide
@ship 0.8.0 :: walkthrough/rules/checking.md :: ## When the record is behind the code

### US-40 · Wants to answer a question about the record without asking an agent

Three questions come up constantly and each was a session: which needs name this path, which need
carries which release, how many questions wait on a person. Each is one `grep`, and a `grep` shipped as a
command is the runtime this product refuses.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P1.12
@when wants to know which needs name a path, or how many wait on a person
@then the command is written in `rules/checking.md` and described as one a person runs
@then the product ships no reader of its own
@ship 0.8.0 :: walkthrough/rules/checking.md :: Three commands a person runs

### US-41 · Wants a record past thirty needs to stay readable

Forty-one needs in one file is a wall of lookalike headings. A second volume is allowed once a file
carries about twenty, and the check reads the pair as one ID space so a number can never mean two things.
Answered 2026-12-29: this record split — `journey.md` keeps US-1–US-25 and `journey-2.md` holds
US-26–US-47.

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P2 helper for P0.1
@when a journey file holds about twenty needs, or the next one would push it past a screenful
@then `journey-2.md` may hold the following moments, and both files open with their own summary
@then the check reads every volume for duplicate and out-of-order IDs
@ship 0.8.0 :: scripts/walkthrough-lint.sh :: journey-2.md

### US-42 · Wants the keywords a machine reads to be English too

Everything a person reads in the product is English, but the two keywords that carry the most weight
were Chinese: `@ask 决定` / `@ask 验证`, and the summary heading with its four count words. A consumer
copy that reads only English still has to type Chinese to satisfy the check.

@source 2026-12-03 — the original discussion requested an English-only keyword vocabulary
@when reads the rule page for `@ask` or the summary block
@then the keywords are `decide` / `verify` and `## At a glance`, with `shipped / planned / unverified / open`
@then the check matches the same strings the rule page writes
@open whether an upgrading copy is told the two strings to replace, in the install handshake or only in the changelog
@ask decide
@ship 0.9.0 :: scripts/walkthrough-lint.sh :: At a glance

## 14 · Giving the product a persona

The journey records what one person meets. A separate one-page persona keeps the product context
that explains who the product serves and how those people use it, without turning the journey into a
second product document.

What this pass inspected: an existing consumer persona page and the walkthrough templates,
startup page, skill route, installer, install docs and lint. What it did not: an existing consumer
project upgrading to 0.9.0.

@state the project has walkthrough installed and the owner asks who the product serves

### US-43 · Wants the persona to live with the walkthrough record

A person asking for a persona should get the compact format already used by another product: one
model, one primary persona, secondary personas, product usage in clear bullets, and explicit exclusions.
The page should sit beside the journey so the next session finds both records in one folder.

@source 2026-12-24 — the original request to extract a compact persona format into walkthrough
@when asks the agent to create or update a product persona
@then the agent reads `walkthrough/rules/persona.md` and writes `walkthrough/persona.md`
@then the page keeps `Model in one line`, `Primary persona`, `Secondary persona`, `Not our persona`, and `Out of scope for this persona`
@then product usage is described in the existing role prose and bullets, not a new event schema
@ship 0.9.0 :: SKILL.md :: ## persona

## 15 · Giving future plans a clear horizon

The record needs to say which future needs belong to the next planning pass and which should remain visible
without being treated as the next commitment. That choice is different from an unanswered question or an
incomplete record.

@state the journey contains one or more future needs

### US-44 · Wants future plans to say what comes next without hiding what is still unclear

@source 2026-12-24 — request to distinguish the next and later plan horizons
@when writes a future need into the journey
@then `@plan_next` means the need is accepted for the next planning pass
@then `@plan_later` means the need remains a valid future direction but is not the next commitment
@then `@open` still names an unanswered decision or verification, and `@todo` still names an incomplete record
@then a bare `@plan` is not used after the upgrade; the writer chooses the horizon or leaves the need unplaced
@ship 0.10.0 :: templates/rules/journey.md :: `@plan_next`

## 16 · Planning the delivery beside the journey

The journey records what one person needs. A separate one-page delivery plan says which repository
delivers which feature, with which technology, and in which stage, without turning the journey into a
project schedule.

@state the project has walkthrough installed and the owner asks what is planned, by stage and repository

### US-45 · Wants the delivery roadmap to live with the walkthrough record

A person planning delivery should get a compact roadmap beside the persona: stages `MVP`, `Next` and
`Later`, then `Deferred`; under each stage one heading per repository; under each repository one
checkbox per feature with the technology it uses. The page should be a peer of the persona, not a copy
of the generated `Timeline.md`.

@source 2026-12-25 — request to extract a compact roadmap format into walkthrough
@when asks the agent to create or update a delivery roadmap
@then the agent reads `walkthrough/rules/roadmap.md` and writes `walkthrough/roadmap.md`
@then the page keeps `## Stage` for `MVP`, `Next` and `Later`, then `## Repo — <repository name>`, and a checkbox list `- [ ] **Feature or item** — the technology it uses`
@then every `Next` line carries a `trigger:`, every `Later` line an `evidence:`, and every `Deferred` line its reason
@then one feature sits in one stage, and the page adds no IDs, dates, estimates or owners
@ship 0.11.0 :: SKILL.md :: ## delivery roadmap

## 17 · Three pages that point at each other

The journey records what one person needs. The persona says who that person is, and the roadmap says
which repository delivers what, in which stage. Each page should say its own thing and cite the
others instead of restating them.

@state the record has a journey, a persona and a delivery roadmap in one folder

### US-46 · Wants the three pages to cite each other instead of restating each other

A reader asking who the product serves should find one page that answers it, and a journey header
that names the same person. A roadmap line that came from a need should name the need, and a ticked
box should mean the repository delivers it today.

@source 2026-12-29 — the owner asked whether journey.md still has a place beside persona.md and roadmap.md
@when reads the journey header, the persona page or the delivery roadmap
@then `person:` is the primary persona's role name in `walkthrough/persona.md`, and the summary's first line starts with it
@then the journey header cites `walkthrough/persona.md` for who the person is
@then a roadmap line that comes from a need cites it as `(US-<n>)`, and `- [x]` means the repository delivers the item today
@then the rule pages and the templates state the same three rules
@ship 0.12.0 :: walkthrough/rules/journey.md :: The persona is cited, not restated

### US-47 · Wants a journey past twenty needs to be read as two volumes

This record reached forty-six needs in one 720-line file. A second volume holds the later moments,
both files open with their own summary, and the check reads counts, markers and anchors across the
pair as one record.

@source 2026-12-29 — the owner asked to split the long journey or settle US-41's open question
@when `journey.md` carries about twenty needs and the next ones would push it past a screenful
@then `journey.md` holds the first moments and `journey-2.md` holds the following ones in the same ID space
@then each volume opens with its own `## At a glance` whose counts describe that volume
@then the check reads markers, `@open`, `@ask`, `@ship` anchors and summaries from both volumes
@then `Timeline.md` carries every need from both volumes
@ship 0.12.0 :: scripts/walkthrough-lint.sh :: Every volume is read as one record

## 18 · Making the default record change

Seven consumer copies were read on 2026-12-29: three held the template with no need, four held
needs written once, and none held a single `@ship` line or a release tag. The default record does
not change because nothing in the install, the routes or the check asks it to.

@state the record is installed and its journey is still the template, or its needs were written once and never again

### US-48 · Wants the first need to land as part of installing

The install copies twelve files and reports the paths. The template's only prompt is a question
addressed to a reader, and `bootstrap.md` is named once inside `discover`; no route starts from an
empty record, so a session that installed the folder stops with the template still in place.

@source 2026-12-29 — review of 7 consumer copies: 3 held the template with 0 needs
@when installs walkthrough in a repository that already has product code
@then the install runs the bootstrap route in the same session and journey.md holds a first need and a summary
@then an empty repository is told one line that the first need comes from the first conversation
@open Whether an install may write the first need from code alone, or asks the one question the repository cannot answer
@ask decide
@ship 0.13.0 :: SKILL.md :: ## bootstrap

### US-49 · Wants a project with no release tag to say what exists today

`@ship` names a release, a path and a string. None of the seven consumer projects has a tag, so the
one marker that claims a behaviour exists today has no value a consumer can write; every need lands
as planned or open and the record cannot answer what the product does now.

@source 2026-12-29 — 0 `@ship` lines and 0 release tags across the 7 consumer copies
@when a project has no release tag
@then `@ship unreleased :: <path> :: <string>` records a behaviour that is in the product today
@then the release name replaces `unreleased` when the project tags a release
@ship 0.13.0 :: templates/rules/journey.md :: @ship unreleased

### US-50 · Wants an ordinary change to keep the record current without being asked

The pointer says to read the folder before adding a need, which only fires if a session already
decided to add one. Nothing tells a session that a change it just made has a need to update, and
`discover` does not recompute the summary or set the cursor.

@source 2026-12-29 — the pointer, the `discover` route and the 4 single-burst consumer records
@when a change touches a behaviour the record names
@then the pointer in AGENTS.md says to update that need after the change, not only before adding one
@then `discover` recomputes the summary block and sets `cursor:` in the same pass
@ship 0.13.0 :: templates/AGENTS.md :: After a change

### US-51 · Wants an installed copy to receive a changed rule page

`install.sh` keeps every file that exists, so a rule page copied from an older release stays at
that release forever. All seven consumer copies still carry the 0.8.0 rule pages while the linked
skill is 0.12.1, and the routes added since point at pages those copies do not have.

@source 2026-12-29 — all 7 consumer copies carry 0.8.0-era rule pages; none has rules/roadmap.md
@when an install finds a rule page whose bytes equal a released template's bytes for that path
@then it replaces that page with the current template and reports `updated`
@then a page the project edited is kept and reported as kept
@ship 0.13.0 :: scripts/install.sh :: untouched_copy
