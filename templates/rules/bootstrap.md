# bootstrap — the record has no real need yet

`journey.md` ships with a person, a cursor and one question. This page is what a session does next.

Ask one question, write the answer, and move on. Not a form, not five questions before the first
edit: a person who answers one sentence has already given the record something to keep.

## Three questions

1. **Who is this for, and what do they do today instead?** → `person:` and the `#` line. Write them
   as someone with a want: `a first-time visitor with nothing to say in an empty chat box`.
2. **Where does their pass start, and what is already true there?** → `## 1 · <moment>` and
   `@state`: `@state Signed up, no conversation started`.
3. **What do they want at that moment, in their words?** → `### US-1 · <need>`, then `@when` if they
   said it, `@then` in the words they used, and `@source`.

## What the first need looks like

```markdown
## 1 · Opening a conversation with nothing to say

@state Signed in, no conversation started

### US-1 · Wants something to click instead of a blank box

They freeze at the empty input. "Type something" is not an answer.

@source 2026-12-03 — the first conversation with the owner

@when opens the conversation page
@then three topics are there to click
@open whether three is the right number, or just the easiest one to show
@ask decide

### US-2 · Wants the example to show a whole conversation

@source 2026-12-03 — the same conversation

@then the example shows at least four turns
@open how long an example should be before it stops being an example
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
