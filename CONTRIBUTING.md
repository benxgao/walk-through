# Contributing

This repository is a format, not a framework. A rule change is a change to what every consumer's copy
means, so it starts as a need in `walkthrough/journey.md` and ends as a diff.

## Before the first edit

```bash
npx sddio start          # the entries that constrain this work
```

Then read, in this order: [`walkthrough/AGENTS.md`](walkthrough/AGENTS.md) (the admission test, under
sixty lines), [`templates/rules/journey.md`](templates/rules/journey.md) (the format), and
[`flow-trail/README.md`](flow-trail/README.md) (work larger than one commit is a card, and a card
records the option that lost).

## Check the record

There is nothing to install and nothing to build. One script, no dependencies:

```bash
bash scripts/walkthrough-lint.sh walkthrough     # 0 error, 0 warning
bash scripts/install.sh --dry-run .              # what an install would write, without writing it
```

`walkthrough-lint.sh` is the only check. It reports duplicate IDs, IDs out of order, a need with no
status and no content, an unknown marker, and a copy that drifted from `templates/`. It reads and never
rewrites: a failing line is a question for the owner, not a patch.

Adding a check is adding a `grep` or a `test -f`. A rule that cannot be written as one does not belong
in the script — it belongs to `review`, which is the skill reading the record.

## What a change looks like

- **Templates first.** `templates/` is the only copy of what a consumer receives. Edit it, then copy the
  file into `walkthrough/`; the linter warns when the two disagree. Never the other way round.
- **Change the journey before the rule.** A rule exists because a need asked for it, not the reverse.
- **A need may stay incomplete.** Missing `@then` is not a defect, and `@then` may be words. Inventing a
  number so a sentence looks checkable is the failure the format exists to stop.
- **Keep the source and the open question.** A need without `@source` is re-litigated; an `@open` that
  the agent quietly answers is worse than an unanswered one.
- **Every decision gets a row with the rejected alternative** — in `flow-trail/…/README.md` while the
  work is open, and one row in `walkthrough/decisions/README.md` when a need is refused.
- **Files are English.** Commit messages too. The conversation around them can be in any language.

## What gets refused

- A package, a build step, a bundler or a runtime of any kind. `install.sh`, `bootstrap.sh` and
  `walkthrough-lint.sh` are `bash`; adding a second language to this repository is the defect.
- A second place that restates `journey.md` — a summary, a checklist, a "product spec" beside it.
- A second copy of a template file — including a skill inside a project folder, now that the repository
  root is the skill.
- A marker or front-matter field without a need that uses it.
- A lint rule that needs a parser. If it does, it is `review`, not lint.

## Reporting

Bugs and rule changes use the issue templates. Security reports go to [`SECURITY.md`](SECURITY.md),
not to a public issue.
