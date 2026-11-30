# walkthrough/ — the product as an agent discovers it

`journey.md` is the product, written while someone is still finding out what it is. This file is the
only rule a session reads before it writes; `rules/journey.md` is the format.

The person should not notice it happening. A session infers a need from the work in front of it,
writes it, and offers the line back; it asks only at a fork a later diff cannot fix.
`rules/journey.md` § Unobserved by default is the long form.

## The admission test

A sentence belongs in this folder only if all three hold:

1. It changes what the next session understands. A sentence nobody would act on is a defect.
2. It carries a source or a way to check it. A claim nobody can trace is an opinion with better formatting.
3. It describes what a person can do with the product, not how it is built. A behavior the code already
   implements belongs here when a reader needs to know it is available; a file name, a flag or an
   internal step does not.

Two kinds of sentence share the file, and neither may read as the other: what the product does today
(`@ship`, written from the code, the tests, the documents or the product itself) and what someone hopes
it will do (`@plan`). A function whose availability you could not confirm keeps `@open` or `@todo`
rather than borrowing `@ship`. A pass over a product is never a complete inventory; say what you
inspected and what you did not.

## Five routes

| Route    | A person says                          | Reads                      | Writes                          |
| -------- | -------------------------------------- | -------------------------- | ------------------------------- |
| record   | "record what this actually does today" | the product, `journey.md`  | `journey.md`, needs with `@ship` |
| discover | "help me work out what this should do" | `journey.md`, `rules/`     | `journey.md`, prose and markers  |
| answer   | "why is US-4 there?"                   | `journey.md`, `decisions/` | nothing                          |
| review   | "what is still unclear?"               | `journey.md`               | `@open` lines, prose             |
| decide   | "we are not doing this"                | `decisions/`               | `decisions/`, one `@refuse`      |

- Every route ends here. None of them restates a rule that `rules/journey.md` already states.
- No route needs a person to say anything: a session that inferred a need writes it the same way.
- Nothing here needs a runner, a package manager or a test framework. A `walkthrough` command on the
  machine is a convenience; the folder works without it.

## Three write tiers

1. **Prose** — free. Rewrite it whenever a session understands the person better. Nothing reads it.
2. **Markers** — the part a machine reads. An ID is assigned once and never renumbered; a `@source` or
   `@open` line lives beside the need it belongs to.
3. **`decisions/`** — a refusal and its reason, kept forever. A deleted need leaves a gap, never a shuffle.

## What this folder does not do

- It does not plan, estimate, schedule or track work. What is in flight is `flow-trail/`'s business,
  and keeping that board is a separate choice rather than a requirement of this folder.
- It does not build the product. `@ship` says a behaviour is in it and `@plan` says what would build
  it; the code, the tests and the runner that prove either are outside this folder.
- It does not keep every version of a need. What someone turned down is a `@refuse` line or a row in
  `decisions/`, never a paragraph nobody reads.

## Edges

A card in `flow-trail/` closes with `card.close`. This folder does not start and does not stop
with it: the edge is a declaration, and no script here calls it. The line below is commented out
until `scripts/install.sh` finds a `flow-trail/` folder and joins the two; install the board first
if this project wants the pair.

<!-- flow-trail@card.close → walkthrough@review. Ask once per card: which journey moment did this
change, or did it change none? A `none` belongs in `decisions/`. -->
