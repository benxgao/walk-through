# walk-through

**Product requirements discovery for agents.**

`walkthrough/journey.md` is your product written as one person walking through it — what they need,
why it matters, and what nobody has decided yet. A conversation writes it; the next session reads it
instead of asking you to start over.

Four Markdown files and one skill. Nothing running, nothing installed, no stack chosen before you can
describe the product.

## Get started

Paste this at your agent, with the repository open:

```text
Install walkthrough in this repository:
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/benxgao/walk-through/HEAD/scripts/bootstrap.sh)"
Show me the output, and the version it prints last.
Do not edit AGENTS.md or .gitignore yourself.
Then ask me what this product should do, one moment at a time.
```

- One paste, and the same paste upgrades. It asks the remote for its newest tag, puts the checkout in
  `~/.walkthrough`, links the skill into every harness folder on the machine, appends the pointer to
  `AGENTS.md`, ignores `.agents/skills/`, and writes `walkthrough/`.
- It reports each path it changed, `(already there)` for the ones it skipped, and ends on the version
  it read back from `.claude-plugin/plugin.json`.
- By hand it is the same script, and `--dry-run` prints the plan without writing it.

No npm, no Node, no `package.json`: the installer is `bash`, and what it writes is Markdown.

## What it writes

```
walkthrough/
  AGENTS.md          the rule a session reads before it writes
  journey.md         the product, one person, in order
  rules/journey.md   the format: eight markers, six rules
  decisions/         what was turned down, and why
```

A need can look like this — and none of it needs a number:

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

## What a machine reads

Prose is for the reader and is never parsed. Eight markers are the part a later session reads.

| Marker | Where | Means |
| --- | --- | --- |
| `## N · <moment>` | journey | one moment in the person's pass, in order |
| `### US-<n> · <need>` | story | one need; the ID is fixed for life |
| `@person` | once per step, or on a need | whose need it is; recorded, never compiled |
| `@state` | once per step | what is already true when the moment starts; optional |
| `@when` | inside a need | what the person does; optional while the need is still forming |
| `@then` | inside a need | an expected outcome, in words; optional, and not necessarily a number |
| `@source` | inside a need | where this came from — a conversation, a document, an observation |
| `@open` | inside a need | what is still undecided, in the words it was asked in |

Two more are status rather than content: `@todo <reason>` for behavior nobody has pinned down yet, and
`@refuse <reason>` for a need decided against. Both stay in the file with their reason.

The six rules are in [`templates/rules/journey.md`](templates/rules/journey.md). The one that matters
most: a need may be incomplete, and `@then` is words, not necessarily a measurement.

## Using it, day to day

| You say | What comes back | Where it lands |
| --- | --- | --- |
| "help me work out what this should do" | one question at a time, your answers in your words | `journey.md` |
| "what is still unclear?" | every `@open` and `@todo`, named back to you | nothing, or new `@open` lines |
| "why is US-4 there?" | the need, its source, the decision behind it — three lines | nothing |
| "we are not doing that" | a row in `decisions/`, the need becomes `@refuse` | `decisions/` + `journey.md` |

Nothing is renumbered, so a later tool — a test suite, a board, another agent — can keep naming the
need it was written for.

## Checking the record

```bash
bash ~/.walkthrough/scripts/walkthrough-lint.sh walkthrough
#   needs 8 · open 1 · sources 2 · todo 1 · refused 1 · decisions 3
#   0 error, 0 warning
```

It reports duplicate numbers, numbers out of order, a need with no status and no content, an unknown
marker, and a copy that drifted from `templates/`. It reads; it never rewrites. It is a report, not a
gate, and a repository without it is still installed.

## What it will not do

- **No planning, no task tracking, no tests.** What is in flight is your board's business. This folder
  answers what the product is for.
- **No invented precision.** A count is welcome when you actually gave one. A number invented to make a
  sentence look checkable is the defect, not the fix.
- **No runtime.** No npm, no Node, no Python, no runner. `install.sh` and `walkthrough-lint.sh` are
  `bash`; everything else is Markdown.
- **No silent loss.** Every need keeps a visible status: draft, `@todo` or `@refuse`. A need that
  quietly disappears between sessions is the failure this folder exists to prevent.

## Repository map

| Path | Holds | Read it when |
| --- | --- | --- |
| [`SKILL.md`](SKILL.md) | the entry: install, discover, review, answer, decide | you are the agent |
| [`templates/`](templates/) | the four files a project receives — the only copy | you are changing what a consumer gets |
| [`scripts/install.sh`](scripts/install.sh) | link, pointer, ignore, folder — idempotent | you are installing by hand |
| [`scripts/bootstrap.sh`](scripts/bootstrap.sh) | the paste: newest tag, checkout, then `install.sh` | you are installing from a chat |
| [`scripts/walkthrough-lint.sh`](scripts/walkthrough-lint.sh) | structural checks, no rewriting | you want the numbers |
| [`walkthrough/`](walkthrough/) | this product's own record, with an open question in it | you want an example |
| [`flow-trail/`](flow-trail/) | the board: in flight, parked, skipped | you are resuming work |
| [`sddio_docs/`](sddio_docs/) | why the folder is separate, and why it lives here | you are questioning the shape |

`walkthrough/` here is a copy of `templates/` plus this repository's own journey, and the linter warns
when the two disagree. Edit the template, then copy it across; never the other way round.

## Contributing

A rule change is a change to what every consumer's copy means, so it starts as a need in
`walkthrough/journey.md` and ends as a diff. Details in [`CONTRIBUTING.md`](CONTRIBUTING.md); release
history in [`CHANGELOG.md`](CHANGELOG.md).

## License

MIT. See [`LICENSE`](LICENSE).
