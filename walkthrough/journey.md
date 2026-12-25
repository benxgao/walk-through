---
person: someone with a product idea, a coding agent, and no requirement anyone can read
cursor: 2026-12-03 · 0.8.0 · b12b7c1
---

# Someone with a product idea, a coding agent, and no requirement anyone can read

## At a glance

A product owner with an idea, a coding agent, and an unfinished record.
shipped 32 / planned 2 / unverified 10 / open 20
Questions to settle: US-11 (what an agent may do alone), US-36 (does anyone read a warning), US-39 (how old the record is)

They can talk about the product for ten minutes and still fail the next question. The idea lives in a
conversation that ended, so every session starts by re-deriving it — in a different mood, from a
different half of the chat — and the answer comes back different each time. This is the pass they make
as an idea becomes a product, and it is allowed to remain unfinished.

The current priority, 2026-11-30: first make walkthrough a recorder of product functions. It should capture
as much as can be established about what a product actually does today and what its owner hopes it
will do later, without presenting an uncertain or desired function as already available.

The earlier direction remains a future possibility: simple user stories can grow from an agent's
prompt and later information, and a future sub-agent might write needs and begin implementation.
Those optimizations are set aside for now, not refused or claimed as shipped. How much an agent may
decide or do alone remains open.

## 1 · Starting from a feeling

The first minute decides the rest. A folder that opens with a form produces a filled-in form.

@state an idea exists in a conversation that has ended
@person someone with an idea and an agent, with nothing installed in this repository

### US-1 · Wants to start from what they can already say

They do not have a specification. They have two sentences about a first page and a feeling that the
tool people use today makes them give up. A record that demands a number before it accepts the feeling
loses the only thing they actually know.

@source 2026-11-30 — direction for what this tool is for

@when reads walkthrough/journey.md
@then the need is on the page before it is complete
@then an outcome is allowed to stay in words
@ship 0.4.0 :: walkthrough/rules/journey.md :: A need may be incomplete.

### US-2 · Wants to know what a machine reads before writing a word

A person or an agent can read the prose; markers give the record a small, recognizable structure
without requiring a parser. The line between the two should be visible before the first need is written.

@when reads walkthrough/rules/journey.md
@then every marker they may write is named
@then the line between prose and markers is visible
@ship 0.4.0 :: walkthrough/rules/journey.md :: Prose is never parsed.

## 2 · Being asked the question they had not answered

The useful question is the one they had not asked themselves, and it arrives one at a time.

@state the first pass through the idea is written down
@person the same person, one day later, with the same idea

### US-3 · Wants a vague worry to stay a worry, not become a fake number

"The first page should not feel overwhelming" is the requirement. A count of buttons is not a better
version of it; it is a smaller, different claim that happens to be checkable.

@when looks again at what was recorded after that answer
@then the first page does not feel overwhelming to someone opening it for the first time
@todo judged by reading the record and the page with the owner; no step implements a feeling
@ship 0.4.0 :: walkthrough/rules/journey.md :: An outcome is words, not necessarily a number.

### US-4 · Wants to see what is still undecided without hunting for it

An open question that lives only in the transcript is lost by the next session.

@when reads walkthrough/journey.md
@then every open question is visible without the chat
@open whether a count of topics is the right first move, or just the easiest one to measure
@ask decide
@ship 0.4.0 :: walkthrough/rules/journey.md :: what is still undecided, in the words it was asked in

## 3 · Coming back with a different agent

A week later the conversation is gone. What remains is the folder.

@state the record was written in an earlier session

### US-5 · Wants the next session to know why a need exists

A need with no reason is re-litigated every time someone reads it.

@source 2026-11-30 — the same conversation, second pass

@when reads walkthrough/journey.md
@then the need's source is on the page beside it
@then a refusal keeps the reason it was refused
@ship 0.4.0 :: walkthrough/rules/writing.md :: An observation is a source.

### US-6 · Wants an unfinished need to be usable, not blocked

Three sessions writing the same idea must land on the same numbers, or every re-read is a rewrite.

@when reads walkthrough/journey.md
@then no two needs share a number
@then the numbers rise in the order the needs appear
@ship 0.4.0 :: scripts/walkthrough-lint.sh :: two needs share an id

## 4 · Deciding what this is not

### US-7 · Wants the folder to plan, test and track the work as well

@refuse a record that also plans and tests becomes a second workflow, and the first thing that rots is the sentence nobody was allowed to leave vague. Planning, tasks and execution stay where the person already does them; this folder answers what the product is for.
@reopen an owner who wants the plan and the record in one file, and can say what stops rotting first

This refusal does not decide whether an agent may start implementing from the record. That future
boundary is open in US-12; the record and the work done from it are not necessarily the same thing.

## 5 · Keeping the door open without promising anything

One stable number and one plain sentence per need is enough for a later tool to read.

@state the record has been read by a tool other than the one that wrote it

### US-8 · Wants the record to work on a machine with nothing installed

A teammate clones the repository with an agent on their machine and no package manager.

@when reads walkthrough/AGENTS.md
@then nothing in the folder needs installing
@then a copy of the folder is a working install
@ship 0.4.0 :: walkthrough/AGENTS.md :: It does not build the product

## 6 · Starting with the clues already at hand

The owner has a short idea or an agent prompt, not a complete requirements document. The prompt may
already say who the product is for, what happens, what should happen next, or what is unknown. These
are hints, not a form that must be filled before a useful story can be recorded.

@state a person or agent has an idea, a prompt, or an existing product record

### US-9 · Wants a simple story to start from what is already known

@source 2026-11-30 — product direction in the original discussion
@when an agent encounters an idea or prompt with a few useful clues
@then it records the need in a short story, using the relevant existing fields when known
@then it preserves where the idea came from and leaves missing details open rather than inventing them
@open How should an agent distinguish a prompt's stated requirement from its own inference?
@ask decide
@todo prompt-to-story behavior has not been demonstrated in a real project

For example, a chatbot idea can begin with a few lines, without filling every field:

> Need: Ask a website chatbot a question using a product knowledge base as a source.
> `@when` Someone asks a question on the product website.
> `@then` The chatbot draws on information from the corpus.
> `@source` A chatbot example in the original discussion.
> `@open` Who is the chatbot for, and what should happen when the corpus has no answer?

A specific implementation preference from the same prompt is not evidence that a particular answer
behavior has been agreed. These lines are an interpretation to correct, not an approved chatbot spec.

### US-10 · Wants to add to the product record without starting over

@source 2026-11-30 — product direction in the original discussion
@when the owner provides more information about an existing need
@then the relevant story is updated while its ID, context and source remain understandable
@then an answered question becomes part of the need instead of remaining falsely open
@open How should an agent enrich a pre-existing product document that is not a walkthrough journey?
@ask decide
@todo updating an existing external product document has not been demonstrated

## 7 · Letting agents continue the work

The owner's longer-term goal is that a future sub-agent can make progress from a small amount of
direction, while a person can also review or enrich the same record and ask for implementation.
This is set aside while recording current and desired functions takes priority. Neither path requires
pretending that a draft is complete.

@state at least one story or relevant product note is available

### US-11 · Wants an agent to develop needs as it learns

@source 2026-11-30 — product direction in the original discussion
@when an agent or future sub-agent learns something relevant while working
@then it can add or refine a simple story and keep what is still uncertain visible
@then a later person or agent can see the source and continue from the updated record
@open Which changes may an agent accept on its own, and which need the owner's confirmation?
@ask decide
@todo autonomous sub-agent discovery is a future goal, not a shipped capability

### US-12 · Wants implementation to begin from the stories

@source 2026-11-30 — product direction in the original discussion
@when a person asks an agent to implement an enriched need, or a future sub-agent proceeds on its own
@then the agent can use the relevant stories and their context to begin the work
@then uncertainty that affects the work remains visible instead of silently becoming a requirement
@open When is a story sufficiently understood for an agent to start, and when should it stop and ask?
@ask decide
@open What actions may a sub-agent take without explicit approval, and what must always be confirmed?
@ask decide
@todo direct implementation by sub-agents has not been designed or demonstrated

### US-13 · Wants the record to reflect what was actually built

@source 2026-11-30 — product direction in the original discussion
@when work reveals that a story was met, changed, or remains incomplete
@then the person or agent can update the same story without presenting an unverified result as shipped
@then a later session can distinguish what was built from what is still a goal
@open What evidence is enough to mark a story shipped, especially for a qualitative outcome?
@ask decide
@todo the relationship between implementation evidence and story updates remains to be worked out

## 8 · Seeing what the product actually does and hopes to do

The owner has a product already in use, or a product taking shape. Its current behavior may be
spread across code, tests, documents and conversations; its future functions may be incomplete ideas.
They want one useful record, not a claim that every possible feature has been found.

@state the owner wants to understand or record a product's current and desired functions

### US-14 · Wants the product's actual current functions recorded

@source 2026-11-30 — recorder-first product direction
@source 2026-12-03 — this repository's own passes: § 6, § 9, § 10, § 11 and § 12
@when a person or agent examines a product and its available evidence
@then the record describes as much of its current user-facing behavior as can be established
@then each current function can be traced to a source or observation
@open How should the record show a function whose code exists but whose availability or behavior cannot yet be confirmed?
@ask decide
@open whether one pass over one repository is enough, and whether a consumer's product has been recorded at all
@ask verify
@ship 0.6.0 :: SKILL.md :: ## record

### US-15 · Wants future functions recorded alongside current ones

@source 2026-11-30 — recorder-first product direction
@when the owner describes a function they hope the product will have
@then the record keeps the desired behavior even if its details are incomplete
@then a reader can tell it is a future desire rather than a function available today
@plan_next the first product-function recorder milestone

### US-16 · Wants the record to be honest about what is known

@source 2026-11-30 — recorder-first product direction
@when evidence is incomplete, conflicting or out of date
@then the uncertainty remains visible instead of being presented as a confirmed function
@then a reader can distinguish verified current behavior, future desires and claims not yet verified
@open What evidence is sufficient to describe a function as available today?
@ask decide
@plan_next the first product-function recorder milestone

### US-17 · Wants the function record to stay useful as the product changes

@source 2026-11-30 — recorder-first product direction
@when a current function changes or the owner adds information about a future function
@then the relevant record can be updated without losing its context or confusing future plans with current behavior
@open How should changes be detected and reviewed without claiming the record is automatically complete?
@ask decide
@ship 0.6.0 :: scripts/walkthrough-lint.sh :: no card, no decision and no [need:] tag says why
@open A warning is not a review: whether anyone reads one, or repairs the record it points at, is untested
@ask verify

A refusal is now dated: the row in `decisions/README.md` carries the date, so a decision whose code is
gone reads as old rather than as true. That answered the open question this need used to carry.

## 9 · What the product already does

Written 2026-11-30 by reading the product rather than by asking anyone: the install scripts, the
lint, the changelog and the skill. Each need names where it can be checked, and each is marked with
the release that carries it. This is the first pass of the recorder direction, not a claim that every
function is here.

@state the product is installed in a repository, or about to be

### US-18 · Wants the install to leave a project that finds the record again

The install links the skill into the harness folders, writes one pointer into `AGENTS.md`, and keeps
the skill's source out of the repository. A later session starts from that pointer instead of from a
conversation.

@source 2026-11-30 — `scripts/install.sh` :: `add_pointer AGENTS.md`

@when runs the install in a project
@then `AGENTS.md` names `walkthrough/journey.md` once, not twice
@then a second run reports every path as already there and writes nothing
@ship 0.5.0 :: scripts/install.sh :: add_pointer AGENTS.md

### US-19 · Wants to see at a glance which needs are built and which are not

Without this, a reader of the journey cannot tell an available function from a wish, and the release
each one landed in is lost with the chat.

@source 2026-11-30 — `CHANGELOG.md` :: `## [0.5.0]`

@when asks what is built, what is next, or what was dropped
@then the answer names needs by ID, in three lists, without restating an outcome
@ship 0.5.0 :: SKILL.md :: ## roadmap

### US-20 · Wants to be told when the record changed with nothing to explain it

A need can be edited in a commit that no card and no decision mentions. Nothing about the edit looks
wrong afterwards, so the reader cannot tell a considered change from a hurried one.

@source 2026-11-30 — `scripts/walkthrough-lint.sh` :: `diff --unified=0 HEAD`

@when a need heading changes in a commit that neither a card nor a decision names
@then the check prints one warning naming the needs that moved
@then it exits zero and a tree without git reports that it skipped the rule
@ship 0.5.0 :: scripts/walkthrough-lint.sh :: a need that moved or changed its promise

### US-21 · Wants the two installs to find each other

Install the record into a project that already keeps a board, or the board into a project that
already keeps a record. Whoever arrives second should join the pair instead of leaving a note for
someone to do it by hand.

@source 2026-11-30 — `scripts/install.sh` :: `seek_flow_trail()`

@when either install runs and the other product is already there
@then the edge between them is declared once and one usage row is logged
@then an absent partner is reported as a line, and no file naming it is created
@ship 0.5.0 :: scripts/install.sh :: seek_flow_trail()

### US-22 · Wants to turn a need down and keep the reason

Refusing is a decision with a reason, and the reason is the part a later session cannot recover. The
need keeps its number so the gap stays visible.

@source 2026-11-30 — `SKILL.md` :: `## decide`

@when says a need is out
@then a row is added to `decisions/` and the need becomes `@refuse` with its reason in place
@ship 0.4.0 :: SKILL.md :: ## decide

## 10 · Taking the install that is already there

A copy installed three releases ago should come up to the newest one without anyone deleting a folder.
The second install should also be able to see the first: a project that already holds a board, or a
record, gets the pair rather than two neighbours and a note.

What this pass inspected: `scripts/bootstrap.sh`, `scripts/install.sh`, `scripts/walkthrough-lint.sh`,
`CHANGELOG.md` and a dry run of the install in this repository. What it did not: a real bootstrap
against a remote, a second consumer's copy, and any git tree where the silent-change rule could fire.

@state walkthrough is installed at an older release, or a second install arrives in a project that
already holds a board or a record

### US-23 · Wants to upgrade a copy without deleting anything

The newest release is found by asking the remote, not by typing a version, and the version printed at
the end is read back from the checkout that answered — not from the downloader. Nothing in the upgrade
touches a need the person already wrote.

@source 2026-12-02 — `scripts/bootstrap.sh` :: `newest_ref()`, `version_at()`
@source 2026-12-02 — `scripts/install.sh` :: `put()`

@when runs the bootstrap again in a project that already has a record
@then the newest release tag is detected, and `~/.walkthrough` moves to it
@then the skills are relinked, the pointer is found already there, and every existing need is kept
@then a `--dry-run` prints the release it would move to and writes nothing

### US-24 · Wants the agent to find the record without being told where it is

A person installs once and keeps working. The next session in that project opens `AGENTS.md`, finds one
line naming `walkthrough/journey.md`, and starts from the record instead of from the conversation that
ended.

@source 2026-12-02 — `scripts/install.sh` :: `link_skill()`, `add_pointer()`
@source 2026-12-02 — a dry run in this repository: seven harness folders kept, one pointer already there

@when a new session opens the project
@then each harness folder on the machine holds a link to the skill
@then `AGENTS.md` names the journey exactly once, and a second install adds no second line

### US-25 · Wants a need that moved without a reason to be named

A commit that edits a need and names neither a card nor a decision leaves nothing to read afterwards.
The check prints the IDs that moved and exits zero: it names the change, it does not block it.

@source 2026-12-02 — `scripts/walkthrough-lint.sh` :: the silent-change rule
@source 2026-12-02 — a dry run in this repository, which is clean, so the warning was not seen firing

@when a need heading changes in a commit that no card and no decision names
@then the check prints the needs that moved, with the commit's own diff as the evidence
@then a tree without git prints `nogit` and exits zero instead of guessing
@open whether anyone reads the warning; no session has been observed repairing a record because of it
@ask verify
@todo the rule has not been seen firing on a real commit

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
@source 2026-12-02 — `README.md` :: `## The problem, in one file`, `## Two jobs, one file`, `## Where it fits`

@when opens the front page with no prior knowledge of the product
@then the problem is stated before the folder structure
@then two uses are shown as sessions — one before anything is built, one after the first release
@then where the product sits beside `AGENTS.md`, flow-trail and sddio is named in one place
@ship 0.7.0 :: README.md :: ## The problem, in one file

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

@source 2026-12-03 — flow-trail/doing/walkthrough-ux :: P2 helper for P0.1
@when a journey file holds about twenty needs, or the next one would push it past a screenful
@then `journey-2.md` may hold the following moments, and both files open with their own summary
@then the check reads every volume for duplicate and out-of-order IDs
@open whether this repository at forty-one needs should split, or whether the summary and the table are enough
@ask decide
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
