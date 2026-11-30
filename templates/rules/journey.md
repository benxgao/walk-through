# journey.md — the one file a person reads and an agent keeps

One person, one pass, in order. Prose is for the reader. Ten markers are for a machine, and a need
without them is still a need. Nothing else is parsed.

## Shape

````markdown
---
approved:            # a date, or empty. Empty means this need is still a draft.
person: First-time visitor
---

# First-time visitor

## 1 · Opens the chat and gets stuck

The input box is empty, and they do not know what to say first.

@state Signed up, but has not started a conversation

### US-1 · Wants a way to get started right away

@source 2026-11-30, first conversation with the owner

@when Opens the chat page
@then Exactly 3 topics are available to choose from
@then At first glance, the page should not look like a blank form

### US-2 · Wants to see how others start a chat

@when Opens the example for any topic
@then Shows a conversation with at least 4 turns
@open Should example conversations be labelled as fictional?
````

## The ten markers

| Marker | Where | Means |
| --- | --- | --- |
| `## N · <moment>` | journey | one moment in the person's pass, in order |
| `### US-<n> · <need>` | story | one need; the ID is fixed for life |
| `@person` | once per step, or on a story | whose need it is; recorded, never compiled |
| `@state` | once per step | what is already true when the moment starts; optional |
| `@when` | inside a story | what the person does; optional while the need is still forming |
| `@then` | inside a story | an expected outcome, in words; optional, and not necessarily a number |
| `@source` | inside a story | where this came from — a conversation, a document, an observation |
| `@open` | inside a story | what is still undecided, in the words it was asked in |
| `@ship` | inside a story | it is in the product today; name the release when one is known |
| `@plan` | inside a story | it is not built yet; name the moment or the release that would build it |

Two more are status rather than content: `@todo <reason>` for behavior nobody has pinned down yet, and
`@refuse <reason>` for a need decided against. Both stay in the file with their reason.

`@ship` and `@plan` are the only two that answer "does this exist yet", and both are optional. A need
with neither is a need the record has not placed; the roadmap below is where the reader looks first.

## Recording what already exists

The product may run before anyone writes it down. Then the record's first job is inventory, not
conversation.

- Read what can be checked: the code, the tests, the documents, the running product, and the releases.
- Write what a person can do today with `@ship`, and give `@source` the path, command or observation it
  came from. A function the code implies still belongs here; the file it lives in does not.
- A behavior you could not confirm — the code exists, nobody has run it — keeps `@open` or `@todo`.
  `@ship` is a claim about availability, not about a merge.
- Never let one pass read as a complete inventory. Say in the moment's prose what you inspected and
  what you did not, so the next reader can see the edge of what is known.

## Six rules

1. **One person, one pass.** "The admin can also" is a second journey file, not a second voice here.
2. **A need may be incomplete.** Record what is known and leave the rest as `@open`. A missing `@then`
   is not a defect, and a session never waits for a complete story before saving a useful one.
3. **An outcome is words, not necessarily a number.** A count or comparison is welcome when someone
   knows it. "At first glance, the page should not look like a blank form" is a real outcome;
   inventing `buttons <= 3` so it looks checkable is the failure this rule exists to stop.
4. **Prose is never parsed.** If a machine needs it, it moves into a marker. A model may read prose to
   understand the product and may propose behavior, but a proposal becomes a need only when the owner
   says so.
5. **IDs are assigned once.** Delete a need and the number is gone — never renumber, never reuse.
6. **Every need keeps a visible status.** Draft, `@todo` or `@refuse`. A need that quietly disappears
   between sessions is the one outcome this folder exists to prevent.
7. **Writing it is unobserved work.** The owner sees the record change, never a questionnaire. A
   session infers from what it is doing, the code, the board and the transcript; it asks only when a
   wrong entry would be costly and cannot be undone by a later diff.

## What a session does with this file

- **discover** — infer from what the session is already doing, then write it. Ask one question at a
  time, and only when the answer would change a line that cannot be corrected by a later diff.
- **review** — read the whole file and name what is still `@open` or `@todo`; never fill a gap with
  plausible behavior. Name it in one line and let the person choose to answer.
- **answer** — quote the need, its `@source` and the decision that shaped it. Do not summarize the
  folder back at the person.

## Unobserved by default

The person is working; the record is a side effect of that work, not an interview in front of it.

- **Infer, then offer a diff.** "I read this change as US-6; say no and I revert the line." A revert
  costs one diff, so the guess is cheap and the interruption is not spent.
- **Never open a questionnaire.** No numbered question list, no form, no five questions before the
  first edit. One question at a time, only at a fork the file cannot answer.
- **An observation is a source.** "The code does X" and "the board card says Y" are `@source` lines,
  so a session that never spoke to the owner still has something to cite.
- **Ask only where the cost of a wrong line is permanent**: an ID reused, a `@refuse` given for
  something the owner wanted, a need marked `@ship` that does not exist. Everything else is corrected
  by the next session's diff.
- **Silence is not failure.** A session that wrote nothing because the change told it nothing is a
  correct session; the lint's `needs` count is not a score.

## The roadmap is part of the journey

Shipping and planning are the same file, not two. `@ship` and `@plan` say it per need; a `## Roadmap`
section at the end says it in one place.

```markdown
## Roadmap

- **Shipped** — US-1, US-2: in the product today.
- **Planned** — US-4: the release that would carry it, or the moment it waits on.
- **Turned down** — US-7: refused, and `decisions/` holds the reason.
```

- Three lists, need IDs only. A sentence repeated here is the drift this section exists to prevent.
- A need missing from all three is unplaced, not shipped. That is a question for `review`.
- The roadmap never restates an outcome; `@ship` beside the need is where the behaviour is written.

## Checking the record

`scripts/walkthrough-lint.sh walkthrough` reports what a reader would otherwise have to hunt for:
two needs sharing a number, numbers that fell out of order, a need with no status and no content, an
unknown marker, and a copy that drifted from `templates/`.

- It reads; it never rewrites. A failing line is a question for the owner, not a patch.
- It checks structure only. Whether a need is true, and whether a qualitative outcome was met, is
  what `review` is for.
- Nothing in this folder is gated on it, and a repository without the script is still installed.

## Why this shape and not BDD's own

`As a / I want / so that` is a sentence for a meeting, not a source language: nothing in it is
observable, so every scenario has to be invented afterwards. Here the readable half is prose you can
rewrite freely, and the recorded half is the small set of markers a machine may read. The cost is one
rule — "prose is never parsed" — and it buys the thing that matters: a re-read is a diff, not a rewrite.
