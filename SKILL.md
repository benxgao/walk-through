---
name: walkthrough
description: Use when someone wants their product written down — what it does today, what it should do, and what nobody has decided yet — or is working out what to build before building it — "record what this actually does", "catch the record up", "what does this do today", "help me work out what this should do", "install walkthrough here", "add a need", "what is still unclear", "why is this here", "what is built and what is next", "write the product persona", "write the roadmap", "we are not doing that". Records current and desired needs from the product itself and from the work already happening, asking only the one question the repository cannot answer. Operates on walkthrough/ in the current repository. Needs no runner, package manager or test framework.
---

# walkthrough

A product written down while it is still an idea, and kept honest after it ships. The routes below
are the whole skill, and none of them is a command. Read `walkthrough/AGENTS.md` in the project
before you write: it says which page to load for what, and none of the routes here restates a rule
found there.

## install

The person says "install walkthrough here", or the repository has no `walkthrough/` folder yet.
Write the record into the project root and nothing else:

1. Copy everything under `templates/` from this skill into `walkthrough/`, keeping the paths: twelve
   files, of which `AGENTS.md`, `journey.md`, `persona.md`, `roadmap.md`, `Timeline.md`,
   `decisions/README.md` and six under `rules/`. Do not copy only the pages you remember — the load
   table names all of them.
2. `mkdir -p walkthrough/decisions` if the copy did not create it.
3. Append the pointer below to the project's `AGENTS.md` unless it already names
   `walkthrough/journey.md`:

   ```markdown
   ## Product direction

   The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is
   still undecided. `walkthrough/rules/journey.md` is the format.
   Read `walkthrough/AGENTS.md` before adding a need, and after a change a person can see, update
   the need it touches; change the journey, not a summary of it.
   ```

4. Seek the other product before reporting: if `flow-trail/README.md` and `flow-trail/usage.md` exist,
   uncomment the `flow-trail@card.close → walkthrough@review` line in `walkthrough/AGENTS.md` in place
   and append one `flow-trail/usage.md` row with `via: hook`. If they do not, write nothing and say
   `no flow-trail here; the pointer is the only hook`. Never create a file naming an absent product.
5. If the project already has product code — a README, source or scripts outside `walkthrough/` — run
   the `bootstrap` route in the same session, so the folder does not end as the template. An empty
   repository gets one line saying the first need comes from the first conversation.
6. Report the paths you wrote and the one `seek` line. Write no `package.json`, no test file, no
   `settings.json`: the record is Markdown and needs nothing installed.

If `scripts/install.sh` is reachable on this machine, run it instead — it does the same steps and
also links this skill into the harness folders. Do not invent a step of your own.

## bootstrap

The repository has a `walkthrough/` folder and `journey.md` holds no need yet. Read the product
first — README, code, scripts, tests, changelog — and answer from what is there.
`walkthrough/rules/bootstrap.md` is the long form.

1. Read `walkthrough/AGENTS.md`, `walkthrough/persona.md` and `walkthrough/rules/bootstrap.md`.
2. Fill `person:` and the `#` heading from what the repository says about who it serves. Ask one
   question only when the repository cannot answer it — never a questionnaire.
3. Write the first moment and its first need under `## 1 · <moment>`, with `@source` naming the
   file, command or conversation it came from.
4. In the same pass write `## At a glance` at the top of `journey.md` and set `cursor:` to today,
   the release and the commit. Report the need in one line, not a form.

## persona

The person asks to create, write, update or review a persona, or asks who the product serves and how
those people use it.

1. Read `walkthrough/AGENTS.md`, then `walkthrough/rules/persona.md`.
2. Read `walkthrough/persona.md` if it exists. If it is missing, create it from the installed
   `templates/persona.md` shape.
3. Keep the compact persona format: `Model in one line`, one `Primary persona`, repeatable `Secondary
   persona` sections, `Not our persona`, and `Out of scope for this persona`.
4. Put product usage in the existing role prose and bullets: when the person enters, what they do, what
   they need, and what they do not want. Do not invent an event table, IDs, metadata fields or a second
   persona schema.
5. Write `walkthrough/persona.md`.

A detailed step-by-step use case belongs in `walkthrough/journey.md`; cite the persona there with
`@source` when a need comes from it.

## delivery roadmap

The person asks what is planned, in which order, or which repository builds what: "write the roadmap",
"what is in the MVP", "what comes next and what is later". This is the hand-written delivery plan, not
the generated `Timeline.md`.

1. Read `walkthrough/AGENTS.md`, then `walkthrough/rules/roadmap.md`.
2. Read `walkthrough/roadmap.md` if it exists. If it is missing, create it from the installed
   `templates/roadmap.md` shape.
3. Keep the compact roadmap format: `## Stage` for `MVP`, `Next`, `Later` in that order, then one
   `## Repo — <repository name>` per repository under each stage, then a checkbox list of
   `- [ ] **Feature or item** — the technology it uses`, and `## Deferred` at the end. A line that
   comes from a journey need cites it as `(US-<n>)`; `- [x]` means the repository delivers the item
   today.
4. Give every `Next` line its `trigger:`, every `Later` line its `evidence:`, every `Deferred` line its
   reason. One feature sits in one stage. Name the technology; write `technology open` when it is not
   chosen. Do not add IDs, dates, estimates, owners or a second schema.
5. Write `walkthrough/roadmap.md`. Do not regenerate or edit `walkthrough/Timeline.md` for this — that
   stays the `roadmap` route over journey needs.

## record

The person wants what exists written down: "record what this actually does", "catch the record up",
or a release that shipped with nothing saying so. The product is the source, not the transcript.
`walkthrough/rules/writing.md` § Recording what already exists is the long form.

1. Name the scope you will inspect, and say it back in one line: the install scripts, the checks, the
   skill's own routes, the changelog — or, in a consumer project, the areas the person named.
2. Read what can be checked. A function is something a person can do; the file that implements it is
   not a function.
3. Write one need per function, with `@when`, `@then`, `@source` naming the path, command or
   observation, and `@ship` with the release it landed in — or `unreleased` when the project has no
   release tag — plus an anchor: a path and a string still in that file. `walkthrough/rules/writing.md`
   § An anchor names a string.
4. Where the code and the evidence disagree — the code exists, nobody has run it — write `@open` or
   `@todo`, never `@ship`, and give every `@open` its `@ask`.
5. Put the pass in its own moment. The prose says what you inspected and what you did not, so the next
   reader sees the edge of what is known.
6. Finish the record, not just the needs: recompute the summary block at the top of each journey
   volume, set `cursor:` to today, the release and the commit, and ask for `roadmap` so `Timeline.md`
   matches. Never call the inventory complete.

Do not ask what the product does; read it. Ask only when two sources contradict each other, and the
answer decides `@ship` against `@open`.

## discover

The person has an idea, a complaint, or half a flow. Infer first, then offer the line back — the
record is written without stopping them. Ask one question at a time, and only at a fork a later diff
cannot fix. `walkthrough/rules/writing.md` § Writing it is unobserved work is the long form.

1. Read the change in front of you: the diff, the card, the transcript. Say what it looks like in one
   line, and which need it is.
2. Who is this for, and what do they do today instead — answer it from what you already have; ask
   only if the answer decides whether the need exists at all.
3. Walk through one attempt: where they start, what they do, what should happen, what comes next.
4. Ask only the next question that would change the record, and say why the diff cannot fix it.
   Failure, cancellation, coming back, permission, data — one at a time.
5. Write what you inferred in their words, with `@source` naming where it came from — a conversation,
   a code path, a closed card.
6. Keep what is undecided: `@open` in the sentence it was asked in, and one `@ask` under it saying
   whether a person or a command settles it. Never fill it with plausible behavior.

Edit the journey only — `walkthrough/journey.md`, or `walkthrough/journey-2.md` when the record has a
second volume — and recompute that volume's `## At a glance` block and `cursor:` in the same pass. A
need may stay incomplete; save it anyway and say what is missing in one line, not as a question
list. An empty record is what the `bootstrap` route is for.

## review

Read every journey volume and name what is still open, split by who is blocking it: the `@open` questions
tagged `@ask decide` are the ones to put in front of the person, and the `@ask verify` ones are work for a
command. Also name every `@todo` and every need that has prose but no `@when`. In one paragraph, not a
checklist. Ask which of the person's questions they want to settle now, once; never answer them
yourself.

## answer

The person asks what the product is, why a need exists, or what was turned down. Read
`walkthrough/journey.md`, `walkthrough/journey-2.md` when it exists, `walkthrough/Timeline.md` and
`walkthrough/decisions/README.md`. Reply with the moment, the need ID and the source or decision behind
it — three lines. Do not summarize the folder back at them.

## decide

The person says a need is out. Turn the need into `@refuse <reason>` in place, add `@reopen
<condition>` when something specific would bring it back, and add one row to
`walkthrough/decisions/README.md`. Never delete the need: the number stays and the reason stays.
This is the one route to ask a confirming question, because a `@refuse` never gets undone by a diff.

## roadmap

Send this when the person asks what is built, what comes next, what stays later, or what was dropped —
not on every session. Read the `@ship`, `@plan_next`, `@plan_later` and `@refuse` lines from `journey.md` and, when it
exists, `journey-2.md`, then rewrite `walkthrough/Timeline.md` whole from them: one row per need with
its status, plan text or release, anchor when one exists, and the date it last moved. The first line says it is generated. Reply with the
lists by horizon and need ID, plus one clause each. `@open` and `@todo` explain blockers or incomplete
records; they do not become a plan horizon by themselves. Never restate an outcome; point at the need.

## Checking the record

`scripts/walkthrough-lint.sh [walkthrough]` reports duplicate IDs, numbers out of order, needs with no
status and no content, an unknown marker, an `@open` with no `@ask`, an `@ship` with no anchor or an
anchor whose string is gone, a volume's summary block whose counts are stale, a refusal the index does not
carry, a promise rewritten under an unchanged heading, and a copy that drifted from `templates/`. When
a copy's text is exactly a release's template and the template has changed since, the warning names
that release. One drift is allowed and expected: a copy the install has joined to a board carries the
uncommented edge.

It is a report, not a gate, and it is optional. `walkthrough/rules/checking.md` says what each line
means and which question a person can answer without it. Never rewrite a need to make it pass.
