---
name: walkthrough
description: Use when someone wants their product written down — what it does today, what it should do, and what nobody has decided yet — or is working out what to build before building it — "record what this actually does", "catch the record up", "what does this do today", "help me work out what this should do", "install walkthrough here", "add a need", "what is still unclear", "why is this here", "what is built and what is next", "we are not doing that". Records current and desired needs from the product itself and from the work already happening, without interviewing anyone. Operates on walkthrough/ in the current repository. Needs no runner, package manager or test framework.
---

# walkthrough

A product written down while it is still an idea, and kept honest after it ships. Seven verbs, none
of them a command. Read `walkthrough/AGENTS.md` in the project before you write; none of these
restates a rule found there.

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

4. Seek the other product before reporting: if `flow-trail/README.md` and `flow-trail/usage.md` exist,
   uncomment the `flow-trail@card.close → walkthrough@review` line in `walkthrough/AGENTS.md` in place
   and append one `flow-trail/usage.md` row with `via: hook`. If they do not, write nothing and say
   `no flow-trail here; the pointer is the only hook`. Never create a file naming an absent product.
5. Report the four paths you wrote and the one `seek` line. Write no `package.json`, no test file, no
   `settings.json`: the record is Markdown and needs nothing installed.

If `scripts/install.sh` is reachable on this machine, run it instead — it does the same four steps and
also links this skill into the harness folders. Do not invent a fifth step.

## record

The person wants what exists written down: "record what this actually does", "catch the record up",
or a release that shipped with nothing saying so. The product is the source, not the transcript.
`walkthrough/rules/journey.md` § Recording what already exists is the long form.

1. Name the scope you will inspect, and say it back in one line: the install scripts, the checks, the
   skill's own routes, the changelog — or, in a consumer project, the areas the person named.
2. Read what can be checked. A function is something a person can do; the file that implements it is
   not a function.
3. Write one need per function, with `@when`, `@then`, `@source` naming the path, command or
   observation, and `@ship` with the release the changelog or the tags attribute it to.
4. Where the code and the evidence disagree — the code exists, nobody has run it — write `@open` or
   `@todo`, never `@ship`.
5. Put the pass in its own moment. The prose says what you inspected and what you did not, so the next
   reader sees the edge of what is known.
6. Update `## Roadmap` with the needs now shipped. Never call the inventory complete.

Do not ask what the product does; read it. Ask only when two sources contradict each other, and the
answer decides `@ship` against `@open`.

## discover

The person has an idea, a complaint, or half a flow. Infer first, then offer the line back — the
record is written without stopping them. Ask one question at a time, and only at a fork a later diff
cannot fix. `walkthrough/rules/journey.md` § Unobserved by default is the long form.

1. Read the change in front of you: the diff, the card, the transcript. Say what it looks like in one
   line, and which need it is.
2. Who is this for, and what do they do today instead — answer it from what you already have; ask
   only if the answer decides whether the need exists at all.
3. Walk through one attempt: where they start, what they do, what should happen, what comes next.
4. Ask only the next question that would change the record, and say why the diff cannot fix it.
   Failure, cancellation, coming back, permission, data — one at a time.
5. Write what you inferred in their words, with `@source` naming where it came from — a conversation,
   a code path, a closed card.
6. Keep what is undecided: `@open` in the sentence it was asked in. Never fill it with plausible behavior.

Edit `walkthrough/journey.md` only. A need may stay incomplete; save it anyway and say what is missing
in one line, not as a question list.

## review

Read the whole file and name what is still open: every `@open`, every `@todo`, and every need that has
prose but no `@when`. In one paragraph, not a checklist. Ask which of them the person wants to settle
now, once; never answer them yourself.

## answer

The person asks what the product is, why a need exists, or what was turned down. Read
`walkthrough/journey.md` and `walkthrough/decisions/`. Reply with the moment, the need ID and the
source or decision behind it — three lines. Do not summarize the folder back at them.

## decide

The person says a need is out. Add one row to `walkthrough/decisions/` and turn the need into
`@refuse <reason>` in place. Never delete the need: the number stays and the reason stays. This is the
one route to ask a confirming question, because a `@refuse` never gets undone by a diff.

## roadmap

Send this when the person asks what is built, what is next, or what was dropped — not on every
session. Read the `@ship` and `@plan` lines plus `## Roadmap` at the end of `journey.md`, and reply
with the three lists, need ID and one clause each. Never restate an outcome; point at the need.

## Checking the record

`scripts/walkthrough-lint.sh [walkthrough]` reports duplicate IDs, needs that fell out of order, needs
with no status and no content, and a copy that drifted from `templates/`. When a copy's text is exactly
a release's template and the template has changed since, the warning names that release. One drift is
allowed and expected: a copy the install has joined to a board carries the uncommented edge. It is a
report, not a gate, and it is optional. Never rewrite a need to make it pass.
