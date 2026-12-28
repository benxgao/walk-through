---
person: Product owner
cursor: 2026-12-29 · 0.13.0 · ace9b9a
---

# Product owner

Who this person is, what they need from the product, and what it deliberately does not cover:
`walkthrough/persona.md`.

## At a glance

Product owner with an idea, a coding agent, and an unfinished record.
shipped 14 / planned 2 / unverified 8 / open 13
Questions to settle: US-11 (what an agent may do alone), US-16 (what evidence says a function is available), US-25 (does anyone read a warning)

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

"The record should not feel like a form to fill" is the requirement. A count of fields is not a better
version of it; it is a smaller, different claim that happens to be checkable.

@when looks again at what was recorded after that answer
@then the record does not feel like a form to someone opening it for the first time
@todo judged by reading the record with the owner; no step implements a feeling
@ship 0.4.0 :: walkthrough/rules/journey.md :: An outcome is words, not necessarily a number.

### US-4 · Wants to see what is still undecided without hunting for it

An open question that lives only in the transcript is lost by the next session.

@when reads walkthrough/journey.md
@then every open question is visible without the chat
@open whether a list at the top is enough, or whether open questions need their own view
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

For example, a product idea can begin with a few lines, without filling every field:

> Need: Record what the product does today and what its owner hopes it will do later.
> `@when` Someone asks a coding agent what the product does.
> `@then` The record names the current functions and keeps desired ones separate.
> `@source` A product-idea example in the original discussion.
> `@open` Who reads the record, and what should happen when a function cannot be confirmed?

A specific implementation preference from the same prompt is not evidence that a particular
behavior has been agreed. These lines are an interpretation to correct, not an approved product spec.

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
