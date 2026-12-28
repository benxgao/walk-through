# bootstrap — the record has no real need yet

`journey.md` ships with an empty `person:` and `cursor:` line and one question. This page is what a
session does next.

Read the product first — README, code, scripts, tests, changelog — and answer from what is there.
Ask one question, write the answer, and move on. Not a form, not five questions before the first
edit: a person who answers one sentence has already given the record something to keep. Ask only the
question the repository cannot answer, usually who this is for.

## Three questions

1. **Who is this for, and what do they do today instead?** → `person:` and the `#` line. Write them
   as someone with a want: `a product owner with an idea, a coding agent, and no record yet`.
2. **Where does their pass start, and what is already true there?** → `## 1 · <moment>` and
   `@state`: `@state an idea exists in a conversation that has ended`.
3. **What do they want at that moment, in their words?** → `### US-1 · <need>`, then `@when` if they
   said it, `@then` in the words they used, and `@source`.

## What the first need looks like

```markdown
## 1 · Starting from an idea in a conversation that has ended

@state an idea exists in a conversation that has ended

### US-1 · Wants to start from what they can already say

They have two sentences and no specification. A form that asks for a number before it accepts the
feeling loses the only thing they know.

@source 2026-12-03 — the first conversation with the owner

@when opens the repository with a coding agent
@then the first need is on the page before it is complete
@open whether a need may land without every field, or has to wait for them
@ask decide

### US-2 · Wants to know the summary still matches the needs

@source 2026-12-03 — the same conversation

@then the counts at the top match the needs below
@open whether a stale summary should warn or fail
@ask verify
```

Two things to copy rather than the words:

- **US-2 has no `@when`.** It is legal: the person described the outcome and not the trigger, and the
  empty `@when` is the next question, not a failure.
- **Every `@open` has one `@ask`.** `decide` waits on the owner, `verify` waits on a command. A question
  with no tag is one more line nobody knows who to hand to.

## After the first need

Replace the question under the `#` heading with the summary block — `rules/journey.md` § the summary
at the top — and set `cursor:` to today's date, the release and the commit. The empty file is over;
from here a session adds needs as the work happens.
