---
approved: # a date, or empty. Empty means this record is still a draft.
person: someone with a product idea, a coding agent, and no requirement anyone can read
---

# Someone with a product idea, a coding agent, and no requirement anyone can read

They can talk about the product for ten minutes and still fail the next question. The idea lives in a
conversation that ended, so every session starts by re-deriving it — in a different mood, from a
different half of the chat — and the answer comes back different each time. This is the pass they make
as an idea becomes a product, and it is allowed to remain unfinished.

Ben's priority, 2026-11-30: first make walkthrough a recorder of product functions. It should capture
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

@source 2026-11-30 — Ben, on what this tool is for

@when reads walkthrough/journey.md
@then the need is on the page before it is complete
@then an outcome is allowed to stay in words
@ship 0.4.0

### US-2 · Wants to know what a machine reads before writing a word

A person or an agent can read the prose; markers give the record a small, recognizable structure
without requiring a parser. The line between the two should be visible before the first need is written.

@when reads walkthrough/rules/journey.md
@then every marker they may write is named
@then the line between prose and markers is visible
@ship 0.4.0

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
@ship 0.4.0 — the record keeps an outcome in words; whether the page is calm is still read by a person

### US-4 · Wants to see what is still undecided without hunting for it

An open question that lives only in the transcript is lost by the next session.

@when reads walkthrough/journey.md
@then every open question is visible without the chat
@open whether a count of topics is the right first move, or just the easiest one to measure
@ship 0.4.0 — `@open` lines survive a session; the topic count is still undecided

## 3 · Coming back with a different agent

A week later the conversation is gone. What remains is the folder.

@state the record was written in an earlier session

### US-5 · Wants the next session to know why a need exists

A need with no reason is re-litigated every time someone reads it.

@source 2026-11-30 — the same conversation, second pass

@when reads walkthrough/journey.md
@then the need's source is on the page beside it
@then a refusal keeps the reason it was refused
@ship 0.4.0

### US-6 · Wants an unfinished need to be usable, not blocked

Three sessions writing the same idea must land on the same numbers, or every re-read is a rewrite.

@when reads walkthrough/journey.md
@then no two needs share a number
@then the numbers rise in the order the needs appear
@ship 0.4.0 — `scripts/walkthrough-lint.sh` reports both

## 4 · Deciding what this is not

### US-7 · Wants the folder to plan, test and track the work as well

@refuse a record that also plans and tests becomes a second workflow, and the first thing that rots is the sentence nobody was allowed to leave vague. Planning, tasks and execution stay where the person already does them; this folder answers what the product is for.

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
@ship 0.4.0

## 6 · Starting with the clues already at hand

The owner has a short idea or an agent prompt, not a complete requirements document. The prompt may
already say who the product is for, what happens, what should happen next, or what is unknown. These
are hints, not a form that must be filled before a useful story can be recorded.

@state a person or agent has an idea, a prompt, or an existing product record

### US-9 · Wants a simple story to start from what is already known

@source 2026-11-30 — Ben, product direction in this conversation
@when an agent encounters an idea or prompt with a few useful clues
@then it records the need in a short story, using the relevant existing fields when known
@then it preserves where the idea came from and leaves missing details open rather than inventing them
@open How should an agent distinguish a prompt's stated requirement from its own inference?
@todo prompt-to-story behavior has not been demonstrated in a real project

For example, Ben's chatbot idea can begin with a few lines, without filling every field:

> Need: Ask the website chatbot a question using Ben's corpus as a source.
> `@when` Someone asks a question on benxgao.com.
> `@then` The chatbot draws on information from the corpus.
> `@source` Ben's chatbot example in this conversation.
> `@open` Who is the chatbot for, and what should happen when the corpus has no answer?

AWS is an implementation preference from the same prompt, not evidence that a particular answer
behavior has been agreed. These lines are an interpretation to correct, not an approved chatbot spec.

### US-10 · Wants to add to the product record without starting over

@source 2026-11-30 — Ben, product direction in this conversation
@when the owner provides more information about an existing need
@then the relevant story is updated while its ID, context and source remain understandable
@then an answered question becomes part of the need instead of remaining falsely open
@open How should an agent enrich a pre-existing product document that is not a walkthrough journey?
@todo updating an existing external product document has not been demonstrated

## 7 · Letting agents continue the work

The owner's longer-term goal is that a future sub-agent can make progress from a small amount of
direction, while a person can also review or enrich the same record and ask for implementation.
This is set aside while recording current and desired functions takes priority. Neither path requires
pretending that a draft is complete.

@state at least one story or relevant product note is available

### US-11 · Wants an agent to develop needs as it learns

@source 2026-11-30 — Ben, product direction in this conversation
@when an agent or future sub-agent learns something relevant while working
@then it can add or refine a simple story and keep what is still uncertain visible
@then a later person or agent can see the source and continue from the updated record
@open Which changes may an agent accept on its own, and which need the owner's confirmation?
@todo autonomous sub-agent discovery is a future goal, not a shipped capability

### US-12 · Wants implementation to begin from the stories

@source 2026-11-30 — Ben, product direction in this conversation
@when a person asks an agent to implement an enriched need, or a future sub-agent proceeds on its own
@then the agent can use the relevant stories and their context to begin the work
@then uncertainty that affects the work remains visible instead of silently becoming a requirement
@open When is a story sufficiently understood for an agent to start, and when should it stop and ask?
@open What actions may a sub-agent take without explicit approval, and what must always be confirmed?
@todo direct implementation by sub-agents has not been designed or demonstrated

### US-13 · Wants the record to reflect what was actually built

@source 2026-11-30 — Ben, product direction in this conversation
@when work reveals that a story was met, changed, or remains incomplete
@then the person or agent can update the same story without presenting an unverified result as shipped
@then a later session can distinguish what was built from what is still a goal
@open What evidence is enough to mark a story shipped, especially for a qualitative outcome?
@todo the relationship between implementation evidence and story updates remains to be worked out

## 8 · Seeing what the product actually does and hopes to do

The owner has a product already in use, or a product taking shape. Its current behavior may be
spread across code, tests, documents and conversations; its future functions may be incomplete ideas.
They want one useful record, not a claim that every possible feature has been found.

@state the owner wants to understand or record a product's current and desired functions

### US-14 · Wants the product's actual current functions recorded

@source 2026-11-30 — Ben, recorder-first direction in this conversation
@when a person or agent examines a product and its available evidence
@then the record describes as much of its current user-facing behavior as can be established
@then each current function can be traced to a source or observation
@open How should the record show a function whose code exists but whose availability or behavior cannot yet be confirmed?
@plan the first product-function recorder milestone
@todo recording an existing product's functions has not been demonstrated end to end

### US-15 · Wants future functions recorded alongside current ones

@source 2026-11-30 — Ben, recorder-first direction in this conversation
@when the owner describes a function they hope the product will have
@then the record keeps the desired behavior even if its details are incomplete
@then a reader can tell it is a future desire rather than a function available today
@plan the first product-function recorder milestone

### US-16 · Wants the record to be honest about what is known

@source 2026-11-30 — Ben, recorder-first direction in this conversation
@when evidence is incomplete, conflicting or out of date
@then the uncertainty remains visible instead of being presented as a confirmed function
@then a reader can distinguish verified current behavior, future desires and claims not yet verified
@open What evidence is sufficient to describe a function as available today?
@plan the first product-function recorder milestone

### US-17 · Wants the function record to stay useful as the product changes

@source 2026-11-30 — Ben, recorder-first direction in this conversation
@when a current function changes or the owner adds information about a future function
@then the relevant record can be updated without losing its context or confusing future plans with current behavior
@open How should changes be detected and reviewed without claiming the record is automatically complete?
@plan the first product-function recorder milestone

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
@ship 0.5.0

### US-19 · Wants to see at a glance which needs are built and which are not

Without this, a reader of the journey cannot tell an available function from a wish, and the release
each one landed in is lost with the chat.

@source 2026-11-30 — `CHANGELOG.md` :: `## [0.5.0]`

@when asks what is built, what is next, or what was dropped
@then the answer names needs by ID, in three lists, without restating an outcome
@ship 0.5.0

### US-20 · Wants to be told when the record changed with nothing to explain it

A need can be edited in a commit that no card and no decision mentions. Nothing about the edit looks
wrong afterwards, so the reader cannot tell a considered change from a hurried one.

@source 2026-11-30 — `scripts/walkthrough-lint.sh` :: `diff --unified=0 HEAD`

@when a need heading changes in a commit that neither a card nor a decision names
@then the check prints one warning naming the needs that moved
@then it exits zero and a tree without git reports that it skipped the rule
@ship 0.5.0

### US-21 · Wants the two installs to find each other

Install the record into a project that already keeps a board, or the board into a project that
already keeps a record. Whoever arrives second should join the pair instead of leaving a note for
someone to do it by hand.

@source 2026-11-30 — `scripts/install.sh` :: `seek_flow_trail()`

@when either install runs and the other product is already there
@then the edge between them is declared once and one usage row is logged
@then an absent partner is reported as a line, and no file naming it is created
@ship 0.5.0

### US-22 · Wants to turn a need down and keep the reason

Refusing is a decision with a reason, and the reason is the part a later session cannot recover. The
need keeps its number so the gap stays visible.

@source 2026-11-30 — `SKILL.md` :: `## decide`

@when says a need is out
@then a row is added to `decisions/` and the need becomes `@refuse` with its reason in place
@ship 0.4.0

## Roadmap

Need IDs only: the behaviour and its reason are written beside the need.

- **Shipped** — US-1, US-2, US-3, US-4, US-5, US-6, US-8: all of it in 0.4.0. US-22: the decide
  route, in 0.4.0. US-18, US-19, US-20, US-21: recorded 2026-11-30 from the 0.5.0 release.
- **Planned** — US-14, US-15, US-16, US-17: first product-function recorder milestone.
- **Turned down** — US-7: planning, tracking and tests stay with the tools the person already uses.
