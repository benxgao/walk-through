---
name: walkthrough
description: Use when someone is working out what a product should do before it is built — "help me work out what this should do", "install walkthrough here", "add a need", "what is still unclear", "why is this here", "we are not doing that". Operates on walkthrough/ in the current repository. Needs no runner, package manager or test framework.
---

# walkthrough

Requirements discovery for agents. Five verbs, none of them a command. Read
`walkthrough/AGENTS.md` in the project before you write; none of these restates a rule found there.

## install

The person says "install walkthrough here", or the repository has no `walkthrough/` folder yet.
Write the record into the project root and nothing else:

1. Copy `templates/AGENTS.md`, `templates/journey.md` and `templates/rules/journey.md` from this
   skill into `walkthrough/`, keeping the paths.
2. `mkdir -p walkthrough/decisions`.
3. Append the pointer below to the project's `AGENTS.md` unless it already names
   `walkthrough/journey.md`:

   ```markdown
   ## Product direction

   The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is
   still undecided. `walkthrough/rules/journey.md` is the format.
   Read `walkthrough/AGENTS.md` before adding a need; change the journey, not a summary of it.
   ```

4. Report the four paths you wrote. Write no `package.json`, no test file, no config: the record is
   Markdown and needs nothing installed.

If `scripts/install.sh` is reachable on this machine, run it instead — it does the same four steps and
also links this skill into the harness folders. Do not invent a fifth step.

## discover

The person has an idea, a complaint, or half a flow. Ask about one moment at a time:

1. Who is this for, and what do they do today instead?
2. Walk through one attempt: where they start, what they do, what should happen, what comes next.
3. Ask only the next question that would change the record. Failure, cancellation, coming back,
   permission, data — one at a time, and only when the answer changes something.
4. Write the answer in their words, with `@source` naming where it came from.
5. Keep what is undecided: `@open` in the sentence it was asked in. Never fill it with plausible behavior.

Edit `walkthrough/journey.md` only. A need may stay incomplete; save it anyway and say what is missing.

## review

Read the whole file and name what is still open: every `@open`, every `@todo`, and every need that has
prose but no `@when`. Ask which of them the person wants to settle now. Never answer them yourself.

## answer

The person asks what the product is, why a need exists, or what was turned down. Read
`walkthrough/journey.md` and `walkthrough/decisions/`. Reply with the moment, the need ID and the
source or decision behind it — three lines. Do not summarize the folder back at them.

## decide

The person says a need is out. Add one row to `walkthrough/decisions/` and turn the need into
`@refuse <reason>` in place. Never delete the need: the number stays and the reason stays.

## Checking the record

`scripts/walkthrough-lint.sh [walkthrough]` reports duplicate IDs, needs that fell out of order, needs
with no status and no content, and a copy that drifted from `templates/`. It is a report, not a gate,
and it is optional. Never rewrite a need to make it pass.
