---
approved: # a date, or empty. Empty compiles to @draft: nothing counts it until someone approves.
person: someone with a product idea, a coding agent, and no requirement anyone can read
---

# Someone with a product idea, a coding agent, and no requirement anyone can read

They can talk about the product for ten minutes and still fail the next question. The idea lives in a
conversation that ended, so every session starts by re-deriving it — in a different mood, from a
different half of the chat — and the answer comes back different each time. This is the pass they make
before anything is built, and it is allowed to end unfinished.

## 1 · Starting from a feeling

The first minute decides the rest. A folder that opens with a form produces a filled-in form.

@state an idea exists in a conversation that has ended
@person someone who has node, and nothing installed in this repository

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

Prose is free and nothing parses it. The markers are the part that survives a different session, so
the line between the two has to be visible before the first need is written.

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

## 5 · Keeping the door open without promising anything

One stable number and one plain sentence per need is enough for a later tool to read.

@state the record has been read by a tool other than the one that wrote it

### US-8 · Wants the record to work on a machine with nothing installed

A teammate clones the repository with an agent on their machine and no package manager.

@when reads walkthrough/AGENTS.md
@then nothing in the folder needs installing
@then a copy of the folder is a working install
@ship 0.4.0

## Roadmap

Need IDs only: the behaviour and its reason are written beside the need.

- **Shipped** — US-1, US-2, US-3, US-4, US-5, US-6, US-8: all of it in 0.4.0.
- **Planned** — none placed yet. `walkthrough-trigger` P0 adds `@ship` and `@plan` to the format; the
  trigger that fires without a package is `flow-trail/doing/walkthrough-trigger/`.
- **Turned down** — US-7: planning, tracking and tests stay with the tools the person already uses.
