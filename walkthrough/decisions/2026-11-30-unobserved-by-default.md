# 2026-11-30 — the record is written without watching the person work

The choice: `walkthrough/` is maintained as a side effect of the work already happening. A session
infers a need from the change in front of it and offers the line back as a diff. Nobody is
interviewed, and no question list opens a session.

## Why

- The person wanted the product described, not to be examined. A tool that asks five questions before
  the first edit is a second GrillMe with better manners.
- A wrong line is cheap: it is one diff, and the next session reads the corrected file. A wrong
  question costs attention that never comes back, and it costs it before any value is visible.
- The inference has evidence the interview does not: the code that changed, the card that closed, the
  transcript that produced both. That is a stronger `@source` than a hurried answer.

## The alternative that lost

A guided session that opens with "who is this for, and what do they do today" and writes only the
answers. It loses because it makes a conversation the entry condition for a file that could have been
updated while nobody was looking, and because the first useful need usually appears mid-implementation.

## Consequences

- `rules/journey.md` rule 7 and § Unobserved by default are the binding text; `walkthrough/AGENTS.md`
  repeats one sentence so a session cannot miss it.
- A session may write a need it inferred. `@source` names the observation — the code, the card, the
  transcript — rather than a conversation that never happened.
- Questions survive in one narrow place: an ID about to be reused, a `@refuse` the owner may not have
  wanted, or a `@ship` for something that does not exist. Those are permanent, so they are asked.
- Writing nothing is a valid session. The record's value is the diff it accumulates, not the count.
