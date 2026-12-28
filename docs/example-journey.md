# A first pass, written badly on purpose

This is what a real first session looks like. Four needs, two open questions, one invented number, one
heading that names a screen instead of a person. It is here so a first-time reader can see the shape
without reading this repository's own record, which is forty-seven needs deep and not what a first pass looks
like.

Do not copy the defects. [`rules/writing.md`](../templates/rules/writing.md) says what each one costs.

````markdown
---
person: someone keeping six houseplants alive in a flat with two windows
cursor:
---

# Someone keeping six houseplants alive in a flat with two windows

They water everything on Sunday because that is when they remember, then one plant dies in a week and
they cannot tell which habit did it.

## 1 · Opening the app on a Sunday morning

@state six plants, no record of when any of them was watered

### US-1 · Wants to know which plant is due today

@source the chat, in November

@when opens the app
@then a list of the plants that are due today
@then the page loads in under one second
@open should a plant that is overdue be shown first?
@ship 0.3.0

### US-2 · Wants the plant's page to show the last time it was watered

@when taps a plant
@then the last watered date is at the top
@open how far back should the history go?
@ask decide

## 2 · The watering screen

### US-3 · Wants to mark a plant as watered without a confirmation dialog

@when taps "watered"
@then the plant leaves today's list
@then nothing asks "are you sure"

### US-4 · Wants to undo a tap that was a mistake

@when taps undo within a few seconds
@then the plant returns to today's list with its old date
@todo nobody has decided what "a few seconds" is
````

Five things this pass gets wrong, and one it gets right.

1. **`@then the page loads in under one second`** is invented. Nobody measured it, and it turns a
   feeling into a target nobody agreed to. If the person did not say a number, the outcome stays in
   words.
2. **`@source the chat, in November`** cannot be checked. A date and a sentence — "2026-11-02, the
   conversation where the six plants came up" — is a source; "the chat" is a memory.
3. **`@ship 0.3.0` has no anchor.** Nothing in the repository says 0.3.0 ever carried the list, so the
   claim is a rumour with a version number on it.
4. **`@open should a plant that is overdue be shown first?` has no `@ask`.** It is a question for the
   person, and now the next review has to guess whether to ask them or go and look.
5. **`## 2 · The watering screen`** names a screen. A moment is what the person is doing — "coming back
   the next day" — and a screen is where the code put it.

The one it gets right: **US-4 has no `@when`**, and that is legal. The person described the outcome and
not the trigger, `@todo` already says what is undecided, and no check should reject a need for it. A
first pass with an empty field is a pass; a first pass with a filled-in guess is a lie with a shape.
