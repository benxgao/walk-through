# 2026-11-30 — the product is discovery, not a suite

The choice: `walkthrough/` records what a product needs and why, while it is still being worked out.
Compiling that record into scenarios stays possible and stops being the point.

## Why

- The failure was never a missing test. It was a session re-deriving what the product is, in a
  different mood, and getting a different answer.
- A format that demands a number before it accepts a sentence pushes the owner to invent one. The
  invented number then outlives the sentence it replaced.
- A repository with no chosen stack cannot be asked to pick a runner before it can describe its product.

## The alternative that lost

Making the compiled suite the front door: `walkthrough init` writes tests, a manifest and a runner
config, and the journey is only valid once every `@then` is a defined step. It loses because it makes
a testing platform the entry condition for a conversation, and because the first useful sentence is
usually the one nobody can measure yet.

## Consequences

- `init` writes the record and nothing else; `--with-tests` is the explicit path to the old setup.
- `@then` is words. A count is welcome when the owner actually gave one; inventing it is the defect.
- `@source` and `@open` are recorded and never compiled. They are what a later session reads first.
- `compile` and `spec` remain, marked as optional consumers. No new exporter, adapter or handoff
  command is promised, and nothing here depends on `flow-trail`.
