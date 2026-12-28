# walk-through

**Your product, written down while it is still an idea — and kept true after it ships.**

Every new conversation with your agent starts by guessing again: what this product is for, who it is
for, what was decided, and what nobody has answered. The guess is plausible, confident and different
each time. `walkthrough/journey.md` is the file that ends the guessing.

It is a small folder of Markdown in your repository: what the product does today, what you want it to
do, and the questions nobody has answered — in your words, in the order a person meets them. Your
agent writes it while you work. The next session reads it instead of asking you to start over.

## Three pages, one record

The record is three pages that cite each other instead of restating each other:

| Page | Answers | Points at |
| --- | --- | --- |
| `journey.md`, then `journey-2.md` | what one person needs, in order — shipped, planned, refused, still open | `persona.md` |
| `persona.md` | who the product serves and how those people use it | — |
| `roadmap.md` | what each repository delivers, with which technology, in which stage | `(US-<n>)` |

A journey header names the same role as the primary persona, and the summary's first line starts with
it. A roadmap line that comes from a need carries its number, and `- [x]` means the repository delivers
the item today. A record past about twenty needs splits into `journey-2.md`: both volumes share one ID
space, each opens with its own summary, and the check reads them as one record.

Since 0.8.0 the record also answers the four questions a reader asks in the first thirty seconds: where
the product stands, which question is waiting on **you**, whether a feature is really there, and how
old the record is. Each has one place in the file and one way for the check to verify it.

## The first minute

Someone opening the record after a week is not reading it, they are checking it. So it answers first.

```markdown
## At a glance

Product owner with an idea, a coding agent, and an unfinished record.
shipped 14 / planned 2 / unverified 8 / open 13
Questions to settle: US-11 (what an agent may do alone), US-16 (what evidence says a function is available), US-25 (does anyone read a warning)
```

Who it is for, how much of it exists, and the three questions to settle next — four lines above the
needs they cover. Each volume opens with its own summary; the counts are recomputed at the end of every
pass and the check says when they have gone stale. The heading and the four count words are English
keywords: the check matches them literally.

Above that block, the frontmatter carries one more line:

```yaml
cursor: 2026-12-03 · 0.8.0 · b12b7c1
```

The date, the release and the commit the record was last reconciled against — so "how out of date is
this?" is a diff, not a feeling.

## The problem, in one record

You describe the product for ten minutes and still cannot answer the next question — because that answer
lives in a conversation that ended. Write it down once and the conversation changes shape:

| Without a record | With `journey.md` |
| --- | --- |
| "What are we building again?" | the agent opens `AGENTS.md`, finds the journey, reads it |
| A decision is re-argued every session | one dated row in `decisions/`, with the condition that would bring it back |
| A vague worry becomes a fake number | "the record should not feel like a form to fill" stays the outcome |
| Nobody knows if a feature shipped | `@ship 0.8.0 :: path :: a string still in that file` — the claim has somewhere to point |
| You cannot tell which questions need you | `@ask` names who blocks each one: `decide` for you, `verify` for a command |
| A re-design erases the old one | a refused need keeps its number, its reason and its reopen condition |

## Two jobs, one record

**Record what exists.** Say "record what this actually does" and the agent inspects the code, the
scripts, the changelog and the releases, and writes one need per thing a person can do — each with where
it came from, the release it landed in, and a string a later session can check. A behaviour the code
has but nobody has run does not get to say `@ship`; it stays `@open` or `@todo`.

**Work out what should exist.** Say "help me work out what this should do" and the agent asks one
question at a time — who it is for, what they do today, what should happen next — and writes the answer
down as you say it. You correct it; it never invents the answer you have not given.

The two share the same record on purpose. A record of what shipped and a conversation about what is
next are the same product, and keeping them apart is how the two versions drift.

## Install

**With your agent** — paste this, repository open:

```text
Install walkthrough in this repository:
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/benxgao/walk-through/HEAD/scripts/bootstrap.sh)"
Show me the output, and the version it prints last.
Do not edit AGENTS.md or .gitignore yourself.
Then keep working. Record needs as the work happens; ask only what the repository cannot answer.
```

**By hand** — the same script, from a clone:

```bash
git clone https://github.com/benxgao/walk-through ~/.walkthrough
bash ~/.walkthrough/scripts/install.sh .
```

**Or copy the pages** and skip the script entirely — every file under `templates/`, plus one paragraph
in your `AGENTS.md`. Exact commands, upgrade and uninstall are in [`docs/install.md`](docs/install.md).

All three write the same folder, add one section to `AGENTS.md` and ignore one folder. It needs no npm,
no Node, no Python, no test framework, and it never chooses your stack:

```
walkthrough/
  AGENTS.md          the start-up page: which rule page to read, and when
  journey.md         the product, one person, in order
  journey-2.md       the following moments, when one file passes about twenty needs
  persona.md         who the product serves, and how those people use it
  roadmap.md         what each repository delivers, with which technology, in which stage
  Timeline.md        what is built, generated by asking for the roadmap
  rules/             journey.md   — the format, and what a marker means
                     writing.md   — the page read while writing a need
                     checking.md  — the page read when the record is doubted
                     bootstrap.md — the first need for a record with no needs yet
                     persona.md   — the format for the product persona page
                     roadmap.md   — the format for the delivery roadmap page
  decisions/         what was turned down, one row each
```

`AGENTS.md` is a start-up page, not a rule file: a session reads it, learns which page to open for the
job in front of it, and reads only that page. 0.8.0 split the rules into separate pages for exactly
this reason — the old single page restated its own counts in four places and disagreed with itself.

Run the same paste again to upgrade. Your needs and your wording are never touched; a rule page that
still holds a released template's bytes is replaced and reported as `updated`, and the check tells you
when a page you edited is older than the release you are on.

## What one need looks like

```markdown
## 1 · Starting from an idea that only lives in a conversation

@state an idea exists in a conversation that has ended

### US-1 · Wants to start from what they can already say

They have two sentences about the product and no specification. A form that asks for a number before
it accepts the feeling is not a better record; it is a smaller one.

@source 2026-11-30 — the first conversation with the owner

@when opens the repository with a coding agent
@then the first need is on the page in under a minute
@then the first page does not feel like an empty form
@open whether a need may land without every field, or has to wait for them
@ask decide
@ship 0.8.0 :: walkthrough/rules/journey.md :: A need may be incomplete
```

Five things to notice. The moment comes first, so a reader meets the person before the feature. An
outcome in words (`does not feel like an empty form`) sits beside a countable one (`in under a minute`)
and neither is dressed up as the other. `@source` says where the need came from, so it can be argued
with rather than re-litigated. `@open` keeps the unanswered question instead of inventing an answer,
and `@ask` says whether it blocks a person or a command. `@ship` names a release — or `unreleased`
while the project has no release tag — **and** a string still in the file, so "this exists" is a
claim the next session can check, not one it has to believe.

## Use it

Say what you want in your own words. The agent writes `journey.md`; you correct it.

| You say | What comes back |
| --- | --- |
| "record what this actually does" | needs for today's functions, each with a source, a release and an anchor |
| "catch the record up" | the same pass over what changed since `cursor:` last moved |
| "help me work out what this should do" | one question at a time: who it is for, what they do today, what happens next |
| "add US-9: after a failed upload, they can retry without re-entering the file" | the need, its source, and the question nobody has answered |
| "we are not doing notifications" | `@refuse <reason>`, `@reopen <condition>` under it, and one row in `decisions/README.md` |
| "what is still unclear?" | the open questions split by `@ask`: what waits on you, what a command can settle |
| "why is US-4 there?" | the need, its source, and the decision behind it, in three lines |
| "write the product persona" | `walkthrough/persona.md`, using the compact persona shape and its product-usage bullets |
| "write the roadmap" | `walkthrough/roadmap.md`, using `MVP`, `Next`, `Later` and `Deferred`, one checkbox per feature with its technology |
| "what is built, what comes next, and what stays later?" | `Timeline.md` rewritten by horizon, with open questions and incomplete records kept separate |
| "the journey is getting long" | a second volume, `journey-2.md`, with the following moments and its own summary; the check reads both as one record |

### A session, start to finish

1. **Ask.** "Help me work out what this should do." The agent asks who it is for and what they do today.
2. **Answer in sentences.** "For a product owner with an idea and a coding agent; today the idea lives
   in a chat that ended and nothing in the repository says what the product is for."
3. **Watch it land.** Your wording becomes the moment and the need; what is undecided is marked.
4. **Correct.** "Whether a need can land without every field was a guess — ask me later." It becomes
   `@open` with `@ask decide`, not a fake number.
5. **Stop when you are tired.** The record is useful unfinished; the next session starts from it.

Later, when the product has shipped, the same pass runs backwards: "record what this actually does"
reads the repository rather than your memory, and keeps `@open` on anything nobody has run.

A record that outgrows one file splits: `journey-2.md` is read as the same ID space, so a need keeps its
number wherever it lives. Each volume opens with its own `At a glance`, and the check reads markers,
anchors and counts across both.

## What a machine reads

Prose is for the reader and is never parsed. The markers are the part a later session reads — a small
set of lines, each meaning one thing, listed once in
[`templates/rules/journey.md`](templates/rules/journey.md) § Markers. Nothing here repeats that table:
a second copy is how two files start disagreeing.

Three distinctions are worth knowing before you install, because they keep the roadmap honest:
`@plan_next` means a future need belongs in the next planning pass, `@plan_later` keeps it visible for a
later pass, and a bare `@plan` is not used. `@open` carries an unanswered decision or verification, while
`@todo` explains why the record is incomplete; neither one silently means next or later. `@open` carries an
`@ask`, and `@ship` carries an anchor. The full rules are in
[`templates/rules/journey.md`](templates/rules/journey.md), and what may be written where is in
[`templates/rules/writing.md`](templates/rules/writing.md). A need may be incomplete, and `@then` is
words, not necessarily a measurement.

First pass, with the gaps left in? [`docs/example-journey.md`](docs/example-journey.md) is a real one,
written badly on purpose.

## Check it

```bash
bash ~/.walkthrough/scripts/walkthrough-lint.sh walkthrough
#   needs 47 · shipped 34 · planned 2 (next 2, later 0) · unplaced 10 · open 19 (decide 13, verify 6)
#   sources 52 · todo 7 · refused 1 · decision rows 1 · anchored 34, pending 0
#   0 error, 0 warning
```

It reads; it never rewrites, and a repo without git skips the last rule instead of guessing. What it
catches, in the order it costs you:

- **A promise that quietly changed** — a `@then` or a `@ship` rewritten under an unchanged heading, in a
  commit that no card, no decision and no `[need:US-7]` explains.
- **An anchor that stopped being true** — the string an `@ship` names is gone from the file it points
  at, so the claim needs repair or the line needs moving.
- **A summary that drifted** — the four counts at the top no longer match the needs below them.
- **A question nobody owns** — an `@open` with no `@ask`, a refusal `decisions/` does not carry.
- **A copy that fell behind** — a rule page older than the release it came from, named by that release.

What each line means, and the three `grep`s that answer a question without an agent, are in
[`templates/rules/checking.md`](templates/rules/checking.md).

## What it will not do

- **No task management, estimates, schedules or tests.** `@plan_next` and `@plan_later` record only
  where a future need sits; actual work in flight is your board's business — `flow-trail` if you use it,
  whatever you already read if you do not. This folder answers what the product is for.
- **No invented precision.** A count is welcome when you actually gave one. A number invented to make a
  sentence look checkable is the defect, not the fix.
- **No runtime.** No npm, no Node, no Python, no runner. A few `bash` scripts, everything else Markdown.
- **No silent loss.** Every need keeps a visible status: draft, `@todo` or `@refuse`. A need that
  quietly disappears between sessions is the failure this folder exists to prevent.
- **No claim of complete coverage.** A pass records what was inspected and says what it did not reach;
  an inventory nobody can finish is still worth keeping honest.
- **No questionnaire.** Nothing opens with "tell me about your product". The record is written from the
  work already happening; a session asks only when a wrong entry cannot be fixed by a later diff.
- **One journey, one or two volumes.** `walkthrough/journey.md` and, past about twenty needs,
  `journey-2.md` share one ID space; no other file claims to say what the product journey is.
- **One persona home.** A persona written by walkthrough lives in the predefined
  `walkthrough/persona.md` page. The journey names the primary persona by role name and cites that
  page; it does not repeat it.
- **One roadmap home.** The delivery roadmap written by walkthrough lives in the predefined
  `walkthrough/roadmap.md` page; `Timeline.md` stays generated from journey needs. A roadmap line that
  comes from a need cites it as `(US-<n>)`, and a ticked box means the repository delivers it today.

## Where it fits

- **`AGENTS.md` / `CLAUDE.md`** say how to work in a repository. The journey says what the work is for.
- **`persona.md`** says who the product serves and how those people use it. The journey turns one of
  those needs into an observable product story.
- **`roadmap.md`** says what each repository delivers and in which stage. The journey says what one
  person needs; the roadmap says which repository builds it and with which technology.
- **`flow-trail`** (or your issue tracker) tracks what is in flight. The journey keeps what the card is
  about, and about a need it never closes.
- **`sddio`** keeps what the code cannot say — specs, decisions, open questions. The journey keeps what
  a person needs and how they should feel, which a command cannot falsify. The two are separate folders
  with one declared edge and no shared vocabulary, on purpose.

## Repository map

| Path | Holds | Read it when |
| --- | --- | --- |
| [`SKILL.md`](SKILL.md) | the routes: install, persona, delivery roadmap, record, discover, review, answer, decide, roadmap | you are the agent |
| [`docs/install.md`](docs/install.md) | three ways in, upgrade, uninstall, the handshake | you are installing |
| [`templates/`](templates/) | the pages a project receives — the only copy | you change what lands |
| [`scripts/install.sh`](scripts/install.sh) | link, pointer, ignore, copy, seek — idempotent | install by hand |
| [`scripts/bootstrap.sh`](scripts/bootstrap.sh) | the paste: newest tag, checkout, install | install from a chat |
| [`scripts/seek-walkthrough.sh`](scripts/seek-walkthrough.sh) | flow-trail's side of the handshake | you installed flow-trail second |
| [`scripts/walkthrough-lint.sh`](scripts/walkthrough-lint.sh) | structure, anchors, drift, silent changes | you want the numbers |
| [`walkthrough/`](walkthrough/) | this product's own record, with its open questions | you want an example |
| [`docs/example-journey.md`](docs/example-journey.md) | a first pass, kept unfinished on purpose | you are writing your first need |
| [`flow-trail/`](flow-trail/) | the board: what shipped, what is parked | you are resuming work |
| [`sddio_docs/`](sddio_docs/) | why the folder is separate, and why it lives here | you question the shape |

`walkthrough/` here is a copy of `templates/` plus this repository's own journey, and the linter warns
when the two disagree. Edit the template, then copy it across; never the other way round.

## Contributing

A rule change is a change to what every consumer's copy means, so it starts as a need in
`walkthrough/journey.md` and ends as a diff. Details in [`CONTRIBUTING.md`](CONTRIBUTING.md); release
history in [`CHANGELOG.md`](CHANGELOG.md).

## License

MIT. See [`LICENSE`](LICENSE).
