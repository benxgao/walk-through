# Findings: walkthrough

What this card learned. Conclusions live in [`README.md`](./README.md). Ordered by what it costs a
reader **not** to know — not by when it was found. Each entry ends with what cites it, so a claim that
has stopped mattering can be found and retired instead of outliving its usefulness.

## Reference — the repository as shipped, 0.4.0

| Path | Holds | Written by |
| --- | --- | --- |
| `SKILL.md` | the entry: install, discover, review, answer, decide | a person, rarely |
| `templates/AGENTS.md` | the admission test, four routes, three write tiers | a person, rarely |
| `templates/rules/journey.md` | the format: eight markers, six rules | a person, rarely |
| `templates/journey.md` | the placeholder a project starts from | a person, once |
| `scripts/install.sh` | link, pointer, ignore, copy — idempotent | a person |
| `scripts/bootstrap.sh` | newest tag → `~/.walkthrough` → `install.sh` | a person |
| `scripts/walkthrough-lint.sh` | structure only; reports, never rewrites | a person |
| `.claude-plugin/plugin.json` | the only file that carries a version | a person |
| `walkthrough/` | this repository's own record: templates plus its journey and decisions | a person, freely |

## F11 — A format that needs a runner needs a stack, and the stack becomes the entry condition

- **Saw** (2026-11-30) — 0.2.0 shipped a Node package with cucumber inside it: 88 packages, 28 MB, and
  `init` wrote `tests/steps/`, `cucumber.mjs` and a `package.json` into every consumer. 0.4.0 deleted
  `packages/`, `tests/` and the compiled `specs/`; the install now writes five files and no manifest
  (`find . -path ./.git -prune -o -type f -print | wc -l` → `5`).
- **Means** — "no dependencies in your repository" was true and useless: the machine still needed npm,
  and the first thing a new project received was a test harness for a product nobody had described.
- **Cost if unknown** — a repository with no chosen stack is asked to choose one before it can say what
  its product is for, and the conversation starts from a template instead of the owner's sentences.
- **Not in the code because** — the sentence said one thing and the installer did another; only reading
  what `init` wrote, rather than what the README promised, showed it.
- **Cited by** — `## Decisions`, the runtime row; `## Lessons`, the second bullet.
- **Check** — a fresh `git init` plus `scripts/install.sh .` leaves `ls package.json cucumber.mjs tests`
  reporting three absences, and a second run writes nothing.

## F1 — The trigger is a `description` line; a slash command can only be typed by a person

- **Saw** (2026-11-24, `~/.workbuddy-ai/settings.json` and `ls -la ~/.agents/skills/ ~/.flow-trail`) —
  `skillOverrides` names exactly two skills, both `user-invocable-only`; this repository's `.gitignore`
  hides `.agents/skills/` and the project-level `.workbuddy-ai/`.
- **Means** — the `description` is what starts the skill in the visible mode, so it has to be the
  phrases a person actually says; a skill under an ignored folder cannot survive a clone, so it has to
  live in the repository and be linked out.
- **Cost if unknown** — someone puts the skill in `.agents/skills/`, it works on this machine, and the
  folder shipped to a consumer next month has no entry point at all.
- **Not in the code because** — the mechanism lives in a home-directory settings file and four symlinks;
  `git ls-files` shows nothing about which skills exist or who can start them.
- **Cited by** — `## Decisions`, the root-is-the-skill row; `## Residual`, the unproven firing.
- **Check** — `git check-ignore -q .agents/skills/x` exits 0 while `~/.agents/skills/walkthrough/SKILL.md`
  reads from the checkout.

## F4 — The copy is not the install

- **Saw** (2026-11-24, install into a consumer repository) — `cp -r` landed seven files; four were the
  product and three were this repository's own journey, spec and decision. Nothing in the consumer's run
  noticed the difference.
- **Saw** (2026-11-30) — the same shape reappeared as two template trees, and the fix that held was one
  copy plus a check: `templates/` is the only source, `walkthrough/` is an instance, and
  `walkthrough-lint.sh` prints `differs from templates/AGENTS.md` when they part.
- **Means** — "copy the folder" is an install only when something separates the product from the
  example, and a check that names the drifting file is cheaper than a rule people have to remember.
- **Cost if unknown** — a consumer's folder carries another product's needs, and the first thing they
  debug is someone else's journey.
- **Not in the code because** — two files being different is not a fact the repository states; only a
  reader who knows which one is the product can tell drift from an intentional local edit.
- **Cited by** — `## Decisions`, the single-copy row; `## Outcome`, the drift row.
- **Check** — append a line to a copied `AGENTS.md`, run the linter, read the warning naming both files.

## F9 — Discovery is the only current product job; integrations are future possibilities

- **Source** (2026-11-30, product direction) — focus on product requirements discovery for agents. Leave room for
  future BDD tests and possible flow-trail invocation, without making testing or planning product work.
- **Means** — discover, record, review and answer are the core loop. Stable story references and plain
  condition/action/outcome descriptions keep the door open; no adapter, exporter, handoff command or
  extra metadata is written now.
- **Cost if unknown** — agents turn a focused discovery tool back into a combined requirements, planning
  and testing workflow, adding work before the owner's intent is understood.
- **Not in the code because** — the boundary is a decision about what the product is for; a repository
  can hold an exporter without saying whether exporting was ever part of the job.
- **Cited by** — `## Decisions`, the discovery row and the flow-trail row; `## Contract`, rules 4 and 5.
- **Check** — `grep -c '^@open' walkthrough/journey.md` is 1 and nothing rejects it; `SKILL.md` names no
  command that produces a scenario.

## F2 — A generated file cannot carry its own notes

Retired in 0.4.0: there is no generated file left, so the question has no answer here. Kept because a
usage row names it.

- **Saw** (2026-11-24, hand compile) — the hand pass needed twelve header lines for six places where the
  mapping was not mechanical; the first real compile deleted all six, and the knowledge had nowhere to live.
- **Means** — the compiler's own reasoning belongs in its rules or in the record, never in the artifact
  it emits.
- **Cost if unknown** — a reader re-derives the mapping from a file they were told not to read closely.
- **Not in the code because** — a deleted comment leaves no trace, and no test can assert that an
  explanation survived.
- **Cited by** — `flow-trail/usage.md`, the 2026-11-24 row; `templates/rules/journey.md`, which carries the rules instead.
- **Dies when** — nothing is generated: `ls walkthrough/specs` fails and `git ls-files '*.feature'` is empty.

## Reference — retired with the runtime

Removed in 0.4.0 along with the compiled suite, kept as one line each so a reader knows why the
question has no answer here any more.

- **F3** — a refusal was silent in the run and loud only in the report. There is no run; `@refuse` is a line a reader sees.
- **F5** — a fresh consumer's suite was undefined, and that list was the deliverable. There is no suite to be undefined.
- **F6, F7** — `init` drifted from its template, and front matter was parsed wrongly. `init` and the parser that read it are both gone.
- **F10** — a state compiled to a comment because a catch-all `Given` was ambiguous. Nothing compiles now; the rule survives in `templates/rules/journey.md`.

## Receipts

| What | Command | Output | Date |
| --- | --- | --- | --- |
| Baseline, files under the folder | `find walkthrough -type f \| wc -l` | `0` | 2026-11-23 |
| 0.1.0 stories and collected scenarios | `npx cucumber-js --dry-run` | 7 stories, 6 collected, US-6 `@skip` | 2026-11-24 |
| 0.1.0 first run | `npm run spec` | `5 passed, 1 failed`, naming US-7, `0.046s` | 2026-11-24 |
| 0.2.0 package | `npm ls --all \| wc -l` | 88 packages; `du -sh node_modules` → 28M | 2026-11-24 |
| 0.2.0 install into a consumer | `npm install -g` then `walkthrough init` | 10 files, including a manifest and `cucumber.mjs` | 2026-11-30 |
| 0.3.0 ambiguity, before the comment | `walkthrough spec` | `6 scenarios (6 ambiguous)` | 2026-11-30 |
| 0.4.0 fresh install | `scripts/install.sh .` in a new `git init` | 5 files, exit 0, last line `walkthrough 0.4.0` | 2026-11-30 |
| 0.4.0 second install | the same command again | every line `(already there)`, no `added` | 2026-11-30 |
| 0.4.0 linter on this repository | `scripts/walkthrough-lint.sh walkthrough` | `needs 8 · open 1 · sources 2 · todo 1 · refused 1 · decisions 3`, 0 error | 2026-11-30 |
| 0.4.0 install from the remote paste | `bash -c "$(curl … bootstrap.sh)"` | cloned tag `v0.4.0` into `~/.walkthrough`, wrote 5 files | 2026-11-30 |
