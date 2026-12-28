# journey.md — the one file a person reads and an agent keeps

One person, one pass, in order. Prose is for the reader, the markers are for a machine, and a need
without them is still a need. Nothing else is parsed.

This page is the format. What may be written where, and what a report means, are in
`writing.md` and `checking.md` beside it.

## Shape

````markdown
---
person: Product owner
cursor: 2026-12-03 · 0.8.0 · a1b2c3d
---

# Product owner

## 1 · Starting from an idea that only lives in a conversation

The idea is clear enough to say out loud, and nothing in the repository says it yet.

@state an idea exists in a conversation that has ended

### US-1 · Wants to start from what they can already say

They have two sentences about the product and no specification. A record that waits for every field
loses the only thing they know.

@source 2026-11-30, first conversation with the owner

@when reads walkthrough/journey.md
@then the need is on the page before it is complete
@then an outcome is allowed to stay in words
@ship 0.8.0 :: walkthrough/rules/journey.md :: A need may be incomplete.

### US-2 · Wants to see what is still undecided without hunting for it

@when reads walkthrough/journey.md
@then every open question is visible without the chat
@open whether a list at the top is enough, or whether open questions need their own view
@ask decide
````

## Markers

| Marker | Where | Means |
| --- | --- | --- |
| `## N · <moment>` | journey | one moment in the person's pass, in order |
| `### US-<n> · <need>` | story | one need; the ID is fixed for life |
| `@person` | once per step, or on a story | whose need it is; recorded, never compiled |
| `@state` | once per step | what is already true when the moment starts; optional |
| `@when` | inside a story | what the person does; optional while the need is still forming |
| `@then` | inside a story | an expected outcome, in words; optional, not necessarily a number |
| `@source` | inside a story | where this came from — a conversation, a document, an observation |
| `@open` | inside a story | what is still undecided, in the words it was asked in |
| `@ask` | under one `@open` | what would settle it: `decide` waits on a person, `verify` on a command |
| `@ship` | inside a story | it is in the product today, with an anchor into the file that proves it |
| `@plan_next` | inside a story | it is not built yet; accepted for the next planning pass |
| `@plan_later` | inside a story | it is not built yet; kept as a future direction, not the next commitment |
| `@todo <reason>` | inside a story | behaviour nobody has pinned down yet |
| `@refuse <reason>` | inside a story | a need decided against, in one clause |
| `@reopen <condition>` | under one `@refuse` | what would bring it back; omit it if nothing would |

`@ship` is the only marker that names a file, because `@ship` is the only one claiming something
can be checked today:

```text
@ship 0.8.0 :: walkthrough/rules/journey.md :: A need may be incomplete
@ship 0.8.0 (anchor pending) :: walkthrough/rules/writing.md
@ship unreleased :: walkthrough/journey.md :: ## At a glance
```

- Two `::` separate three parts: the release, a path, and a string still in that file. Never a line
  number: a line moved one commit up makes a number a lie, and no check can tell "moved" from "gone".
- The release is the version it landed in, or `unreleased` while the project has no release tag. A
  project with no tag writes `@ship unreleased :: <path> :: <string>`; the release name replaces
  `unreleased` when one is tagged.
- `(anchor pending)` is honest and still names the path. It is a debt, not a shape to copy.
- A need with no `@ship`, no `@plan_next`, no `@plan_later` and no `@refuse` is unplaced: the record has
  not decided whether it belongs in the product. That is a question for `review`, not a defect.

## Rules

1. **One person, one pass.** "The admin can also" is a second journey file, not a second voice here.
2. **A need may be incomplete.** Record what is known and leave the rest as `@open`. A missing
   `@then` is not a defect, and a session never waits for a complete story before saving one.
3. **An outcome is words, not necessarily a number.** A count or comparison is welcome when someone
   knows it. "The first page should not feel overwhelming to someone opening it for the first time"
   is a real outcome; inventing `sections <= 3` so it looks checkable is the failure this rule exists
   to stop.
4. **Prose is never parsed.** If a machine needs it, it moves into a marker.
5. **IDs are assigned once.** Delete a need and the number is gone — never renumber, never reuse.
6. **Every need keeps a visible status.** Draft, `@todo` or `@refuse`. A need that quietly
   disappears between sessions is the one outcome this folder exists to prevent.
7. **Every open question says who is blocking it.** One `@ask` per `@open`, `<person>` or `<command>`.
8. **The persona is cited, not restated.** `person:` is the primary persona's role name in
   `walkthrough/persona.md`, and the summary's first line starts with the same words; a need that
   comes from the persona cites `walkthrough/persona.md` in `@source`.

## The summary at the top

Every `journey.md` opens with a summary a person can read in thirty seconds, before the first
moment. It is recomputed at the end of a pass, never hand-kept:

````markdown
## At a glance

A product owner with an idea, a coding agent, and an unfinished record.
shipped 25 / planned 2 / unverified 3 / open 18
Questions to settle: US-31 (where the product stands), US-32 (who is blocking), US-38 (what a refusal looks like)
````

- The first line starts with the person, in the same words as `person:`; `person:` is the role name
  the primary persona carries in `walkthrough/persona.md`.
- The second counts needs four ways. `shipped` carries `@ship`, `planned` carries either plan marker,
  `unverified` has none of `@ship` / `@plan_next` / `@plan_later` / `@refuse`, and `open` counts `@open` lines.
- The third names the three questions to answer next, by ID, with half a sentence. Fewer is allowed.
- The heading and the four count words are English keywords: the lint matches `## At a glance` and the
  `shipped / planned / unverified / open` line literally, so a translated copy no longer parses.
- The lint checks that the block exists and that every ID in it is a need. It warns when the counts
  no longer match the record.

## Plan horizons

`@plan_next` and `@plan_later` answer only when a future need belongs in the roadmap:

- `@plan_next` means the need is accepted for the next planning pass.
- `@plan_later` means the need remains a valid future direction, but is not the next commitment.
- A need may carry one plan marker, or no plan marker while its place is still undecided.
- `@open` names an unanswered decision or verification. `@todo` names an incomplete record. Neither one
  silently means `next` or `later`.
- A bare `@plan` is not a marker in this format. Choose `@plan_next`, `@plan_later`, or leave the need
  unplaced until its horizon is known.

## Roadmap

`Timeline.md` answers what is built, what comes next, what stays later, and what was turned down. It is
generated by the `roadmap` route and rewritten whole. It is not kept by hand, and it is not a second copy
of anything: every row points at the need's marker and its evidence.

- A need missing from the table is unplaced, not shipped or later.
- The table never restates an outcome; the markers beside the need are where its meaning is written.

A delivery plan by stage and repository — MVP, Next, Later, Deferred — is a separate page,
`walkthrough/roadmap.md`, with its shape in `rules/roadmap.md`. `Timeline.md` is generated from needs;
`roadmap.md` is written by a person and names repositories and technology. Neither replaces the other.
The table carries every need from every volume.

## A second volume

A journey past about twenty needs may split: `journey.md` keeps the first moments and
`journey-2.md` holds the following ones.

- Both files share one ID space: an ID is unique across the pair and rises in the order the needs
  appear in its own file.
- Each volume opens with its own `## At a glance`; its counts describe the needs in that volume.
- `person:` is repeated in `journey-2.md`; the `cursor:` line stays on `journey.md`.
- The check reads markers, `@ask`, `@open`, `@ship` anchors and summaries from both volumes.

## Why this shape and not BDD's own

`As a / I want / so that` is a sentence for a meeting, not a source language: nothing in it is
observable, so every scenario has to be invented afterwards. Here the readable half is prose you can
rewrite freely, and the recorded half is the small set of markers a machine may read. The cost is one
rule — "prose is never parsed" — and it buys the thing that matters: a re-read is a diff, not a
rewrite.
