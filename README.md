# walk-through

**Product requirements discovery for agents.**

`walkthrough/journey.md` is your product written as one person walking through it — what they need,
why it matters, and what nobody has decided yet. A conversation writes it; the next session reads it
instead of asking you to start over.

Four Markdown files and one skill. Nothing running, nothing installed, no stack chosen before you can
describe the product.

## Install

**With your agent** — paste this, repository open:

```text
Install walkthrough in this repository:
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/benxgao/walk-through/HEAD/scripts/bootstrap.sh)"
Show me the output, and the version it prints last.
Do not edit AGENTS.md or .gitignore yourself.
Then keep working. Record needs as the work happens; do not interview me.
```

**By hand** — the same script, from a clone:

```bash
git clone https://github.com/benxgao/walk-through ~/.walkthrough
bash ~/.walkthrough/scripts/install.sh .
```

**Or copy four files** and skip the script entirely — `AGENTS.md`, `journey.md`, `rules/journey.md`,
plus one paragraph in your `AGENTS.md`. Exact commands, upgrade and uninstall are in
[`docs/install.md`](docs/install.md).

Every route writes the same thing, and none of them needs npm, Node, Python or a test framework:

```
walkthrough/
  AGENTS.md          the rule a session reads before it writes
  journey.md         the product, one person, in order
  rules/journey.md   the format: ten markers, seven rules
  decisions/         what was turned down, and why
```

## Use it

Say what you want in your own words. The agent writes `journey.md`; you correct it.

| You say | What comes back |
| --- | --- |
| "record what this actually does" | needs for the functions the product has today, each with a source and the release it landed in |
| "catch the record up" | the same pass over what changed since the record was last written |
| "help me work out what this should do" | one question at a time: who it is for, what they do today, what should happen next |
| "add US-9: after a failed upload, they can retry without re-entering the file" | the need, where it came from, and the question nobody has answered |
| "we are not doing notifications" | a row in `decisions/` and `@refuse` on the need, with the reason |
| "what is still unclear?" | every `@open` and `@todo`, named back to you — nothing invented |
| "why is US-4 there?" | the need, its source, and the decision behind it, in three lines |

### What one need looks like

```markdown
## 1 · Opening a conversation with nothing to say

@state signed in, no conversation started

### US-1 · Wants a first line to click on

They freeze at an empty box. A prompt that says "type something" is not an answer.

@source 2026-11-30 — the first conversation with the owner

@when opens the conversation page
@then three topics are already there to click
@then the first page does not feel like an empty form
@open whether three is the right number, or just the easiest one to show
```

Three things to notice: an outcome in words (`does not feel like an empty form`) sits beside a countable
one, `@source` says where the need came from, and `@open` keeps the unanswered question instead of
inventing an answer.

### A session, start to finish

1. **Ask.** "Help me work out what this should do." The agent asks who it is for and what they do today.
2. **Answer in sentences.** "It is for someone opening a chat app with nothing to say; today they stare
   at an empty box and close it."
3. **Watch it land.** The agent writes the moment and the need in your wording, and marks what is still
   undecided.
4. **Correct.** "Three topics was a guess — ask me later." It becomes `@open` instead of a fake number.
5. **Stop when you are tired.** The record is useful unfinished; the next session starts from it.

## What a machine reads

Prose is for the reader and is never parsed. Ten markers are the part a later session reads.

| Marker | Where | Means |
| --- | --- | --- |
| `## N · <moment>` | journey | one moment in the person's pass, in order |
| `### US-<n> · <need>` | need | one need; the ID is fixed for life |
| `@person` | once per step, or on a need | whose need it is; recorded, never compiled |
| `@state` | once per step | what is already true when the moment starts; optional |
| `@when` | inside a need | what the person does; optional while the need is still forming |
| `@then` | inside a need | an expected outcome, in words; optional, and not necessarily a number |
| `@source` | inside a need | where this came from — a conversation, a document, an observation |
| `@open` | inside a need | what is still undecided, in the words it was asked in |

Two more are status rather than content: `@todo <reason>` for behavior nobody has pinned down yet, and
`@refuse <reason>` for a need decided against. Both stay in the file with their reason.

The last two answer what is built and what is next, without a second document: `@ship <version>`
on a need that ships today, `@plan <phase>` on one that does not yet, and a `## Roadmap` section
in the journey that names both lists by need ID.

The seven rules are in [`templates/rules/journey.md`](templates/rules/journey.md). The two that
matter most: a need may be incomplete, and `@then` is words, not necessarily a measurement. And
writing the record is unobserved work — a session infers from the work in front of it, and asks
only when a wrong entry could not be undone by a later diff.
entry could not be undone by a later diff.

## Check it

```bash
bash ~/.walkthrough/scripts/walkthrough-lint.sh walkthrough
#   needs 22 · shipped 12 · planned 4 · open 10 · sources 16 · todo 7 · refused 1 · decisions 4
#   0 error, 0 warning
```

It reports duplicate numbers, numbers out of order, a need with no status and no content, an unknown
marker, a copy that drifted from the templates, and — the one rule that watches the work rather than the
file — a `journey.md` edited in a commit that neither a card nor `decisions/` mentions. It reads; it
never rewrites, and a tree without git skips that last rule instead of guessing. A repository without
git history is still installed.

## What it will not do

- **No planning, no task tracking, no tests.** What is in flight is your board's business. This folder
  answers what the product is for.
- **No invented precision.** A count is welcome when you actually gave one. A number invented to make a
  sentence look checkable is the defect, not the fix.
- **No runtime.** No npm, no Node, no Python, no runner. Four `bash` scripts, everything else Markdown.
- **No silent loss.** Every need keeps a visible status: draft, `@todo` or `@refuse`. A need that
  quietly disappears between sessions is the failure this folder exists to prevent.
- **No claim of complete coverage.** A pass records what was inspected and says what it did not reach;
  an inventory nobody can finish is still worth keeping honest.
- **No questionnaire.** Nothing opens with "tell me about your product". The record is written
  from the work already happening; a session asks only when a wrong entry cannot be fixed by a
  later diff.

## Repository map

| Path | Holds | Read it when |
| --- | --- | --- |
| [`SKILL.md`](SKILL.md) | the seven verbs: install, record, discover, review, answer, decide, roadmap | you are the agent |
| [`docs/install.md`](docs/install.md) | three ways in, upgrade, uninstall, the handshake | you are installing |
| [`templates/`](templates/) | the four files a project receives — the only copy | you change what lands |
| [`scripts/install.sh`](scripts/install.sh) | link, pointer, ignore, copy, seek — idempotent | install by hand |
| [`scripts/bootstrap.sh`](scripts/bootstrap.sh) | the paste: newest tag, checkout, install | install from a chat |
| [`scripts/seek-walkthrough.sh`](scripts/seek-walkthrough.sh) | flow-trail's side of the handshake | you installed flow-trail second |
| [`scripts/walkthrough-lint.sh`](scripts/walkthrough-lint.sh) | structure, drift, silent changes | you want the numbers |
| [`walkthrough/`](walkthrough/) | this product's own record, with an open question | you want an example |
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
