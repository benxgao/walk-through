# writing — read this when a need is about to change

Everything structural is in `rules/journey.md`. If no need is being created or changed, this page
costs a click and gives nothing back; the next session will not read it twice either.

## Admission

A sentence belongs in `journey.md` only if all three hold:

1. It changes what the next session understands. A sentence nobody would act on is a defect.
2. It carries a source or a way to check it. A claim nobody can trace is an opinion with better
   formatting.
3. It describes what a person can do with the product, not how it is built.

Answer one more line before writing: `- Not in the code: <why the repository cannot say this>`. If
that line cannot be written, the need is a citation of a file, and a citation belongs in `@source`.

## What goes where

1. **Prose** — free. Rewrite it whenever a session understands the person better. Nothing reads it.
2. **Markers** — the part a machine reads. An ID is assigned once and never renumbered.
3. **`decisions/`** — one row per refused need, appended in place. The reason is one clause; the
   argument is the commit.

Two kinds of sentence share the file and neither may read as the other: what the product does today
(`@ship`) and what someone hopes it will do (`@plan_next` or `@plan_later`). A behaviour nobody has
confirmed keeps `@open` or `@todo` rather than borrowing `@ship`.

## Choosing a plan horizon

Use one plan marker when a future need is ready to place on the roadmap:

- `@plan_next <description>` means the next planning pass should take it up.
- `@plan_later <description>` means keep it visible, but do not treat it as the next commitment.
- `@open` is a question still waiting for a decision or a verification; it is not a horizon.
- `@todo <reason>` says why the record is incomplete; it is not a horizon.
- A bare `@plan` is not valid. If the horizon is not known, leave the need unplaced instead of guessing.

## Recording what already exists

The product may run before anyone writes it down. Then the record's first job is inventory.

- Read what can be checked: the code, the tests, the documents, the running product, the releases.
- Write what a person can do today with `@ship`, and give `@source` the path, command or observation
  it came from. A function the code implies still belongs here; the file it lives in does not.
- A behaviour you could not confirm — the code exists, nobody has run it — keeps `@open` or
  `@todo`. `@ship` is a claim about availability, not about a merge.
- A project with no release tag writes `@ship unreleased :: <path> :: <string>`; the release name
  replaces `unreleased` when one is tagged.
- A future need that is not yet ready for a horizon may remain without either plan marker; do not turn an
  `@open` or `@todo` line into `@plan_next` just to make the roadmap look full.
- Never let one pass read as a complete inventory. Say in the moment's prose what you inspected and
  what you did not, so the next reader can see the edge of what is known.
- Finish by rewriting the summary block at the top of each journey volume, and by asking for `roadmap`
  so `Timeline.md` matches.

## An anchor names a string

`@ship 0.8.0 :: path :: a string still in that file`, or `@ship unreleased :: path :: string` while
the project has no release tag. The string is the cheapest thing that survives an edit above it: a
heading, a function name, a sentence the file really says.

- Never a line number. The next commit invalidates it, and no check can tell a moved line from a
  deleted one.
- A string that no longer exists is the signal the anchor was for. Repair the anchor or move the
  `@ship` line; never delete the warning.
- Not written yet? `@ship 0.8.0 (anchor pending) :: path` still names the file, and the lint still
  wants the `::`. It is a debt with a name, not a shape to copy.

## A field may stay empty

`@when` stays optional for as long as the person has not told us when it happens, and an empty
`@when` is a clue for the next question rather than a failure. If you know why it is still empty,
write `@todo <reason>`; otherwise leave it out and let `review` ask.

## When the record is empty

`journey.md` ships with an empty `person:` and `cursor:` line and one question. There is no
placeholder to delete. Read the product first; ask only the one question the repository cannot
answer. `rules/bootstrap.md` says what the first pass writes, and the summary block lands in the same
pass as the first need.

## A refusal is two lines

```text
@refuse A record that also plans and tests becomes a second workflow.
@reopen An owner who wants the plan and the record in one file, and says why.
```

- The reason goes on the marker line. A refusal that explains itself further is a paragraph nobody
  reads, and the paragraph is what this shape replaced.
- `@reopen` is optional. Writing one means something specific would bring the need back.
- Add the row to `decisions/README.md` in the same pass: date, need, the same one clause, the same
  condition. Nothing else — no diary of the discussion.

## A deleted need leaves a gap

An ID that skips is the evidence that a need was deleted, so leave it: never renumber, never reuse,
and never write `@refuse no longer needed` to fill the hole. Deleting is deleting; the refusal marker is for a
need that was considered and turned down.

## Writing it is unobserved work

The owner sees the record change, never a questionnaire.

- **Infer, then offer a diff.** "I read this change as US-6; say no and I revert the line."
- **Never open a questionnaire.** One question at a time, only at a fork the file cannot answer.
- **An observation is a source.** "The code does X" and "the board card says Y" are `@source` lines.
- **Ask only where a wrong line is permanent**: an ID reused, a `@refuse` given for something the
  owner wanted, a need marked `@ship` that does not exist. Everything else is the next diff's job.
- **Silence is not failure.** A session that wrote nothing because the change told it nothing is a
  correct session; the lint's `needs` count is not a score.
