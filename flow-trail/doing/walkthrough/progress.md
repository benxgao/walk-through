---
card: walkthrough
status: open
phases:
  - { id: P1, name: "One journey, compiled by hand once", code: "[x]", verified: "[x]" }
  - { id: P2, name: "The compile verb and its rules", code: "[x]", verified: "[x]" }
  - { id: P3, name: "Install test in the consumer", code: "[x]", verified: "[ ]" }
  - { id: R1, name: "Product requirements discovery core", code: "[x]", verified: "[x]" }
  - { id: R1b, name: "No runtime; install copies flow-trail", code: "[x]", verified: "[x]" }
  - { id: R2, name: "Discovery and fresh-session continuity pilot", code: "[ ]", verified: "[ ]" }
  - { id: CL, name: "Close", code: "[ ]", verified: "[ ]" }
next: "R2 — one real conversation and a fresh-session continuation from the saved record"
---

# Progress: walkthrough

## Current plan — 2026-11-30 scope clarification

- R1 and R2 are the active proposed phases; their scope and exit evidence live in README.md.
- R1 changes the product to discovery, recording, review and answers. R2 checks a real conversation
  and a fresh-session continuation. Neither requires a consumer product implementation slice,
  consumer test execution or flow-trail use.
- R3 in README.md is optional simplification after feedback, not a prerequisite for closing.
- P1-P3 below are historical work. P3.3/P3.4 remain paused, not verified or newly required.
- BDD and flow-trail retain possible future reuse only. No integration implementation is planned.
- R1 is implemented and measured (see 2026-11-30 below); R2 has not started.

## R1 — the discovery core, as built

**Done 2026-11-30, in this repository.** The record is the product; the compiled suite is opt-in.

| What R1 asked for | Evidence |
| --- | --- |
| The journey rewritten first | `walkthrough/journey.md`: 8 needs, 6 compiled, 1 `@todo`, 1 `@refuse`, 2 `@source`, 1 `@open` |
| Rules, AGENTS, skill and templates aligned | eight markers, six rules, four routes (`discover`, `answer`, `review`, `decide`), four skill verbs |
| Incomplete and qualitative needs allowed | rule 2 and rule 3; `qualitative >= 1` passes; US-3 carries a qualitative `@then` and compiles to `@todo` |
| Reasons, sources, open questions preserved | `@source` 2, `@open` 1, `decisions/` 3 files; `sources >= 1` and `decisions >= 1` pass |
| Core usable without npm | `--help`, `--version`, `init` run with `packages/walkthrough/node_modules` moved aside; no import of `@cucumber/cucumber` |
| Default init stops writing tests | fresh `git init`: 5 entries, no `package.json`, no `cucumber.mjs`, no `tests/` |
| Cucumber no longer a prerequisite | CLI imports compile/run dynamically; `parseArgs` moved to `src/args.js` |
| One template authority | `templates/folder/skill/SKILL.md` deleted; `template_drift = 0` |

**Verify** (run 2026-11-30):

```bash
node packages/walkthrough/bin/walkthrough.js compile   # 8 stories · 6 compiled · 1 todo · 1 refused
node packages/walkthrough/bin/walkthrough.js spec      # 6 scenarios (6 passed), 18 steps
walkthrough init --path /tmp/wt-check                  # 5 entries, no package.json
```

R1's own exit evidence — "the owner can develop a rough idea and a fresh agent can explain it" — is
what R2 tests; nothing here claims it.


## Baseline

Measured 2026-11-23, before the first edit, in `small-talk-agents`. `walkthrough/` did not exist; the
whole design lived in one chat and in `sddio_docs/adr/adr_100.md`.

| Metric | Before | Command | Output |
| --- | --- | --- | --- |
| Files under `walkthrough/` | 0 | `find walkthrough -type f 2>/dev/null \| wc -l` | `0` |
| Documents stating a product direction | 0 | `grep -rl '^## Not now' --include='*.md' AGENTS.md flow-trail sddio_docs walkthrough 2>/dev/null \| wc -l` | `0` |
| Cards in `doing/` | 0 | `ls -d flow-trail/doing/*/ 2>/dev/null \| wc -l` | `0` |

> Not measurable yet: how often a direction gets re-derived. The card's own trigger, so it cannot be
> the baseline.
>
> The three zeroes carried to this repository on 2026-11-24: the card moved, the product did not exist
> yet, and the numbers were still true on the other side of the move.

## Phases

Re-cut 2026-11-24, third time. The first cut was a recording system; the second compiled scenarios the
moment a discussion settled; this one reverses the direction of generation — the journey is source, the
specs are output — and adds the move: the product's home is its own repository, so P3 stops being an
extraction drill and becomes an install.

### P1 — One journey, compiled by hand once

**Done 2026-11-24.** Seven stories about this product, one `.feature` written by hand from them, one
scenario red for the right reason.

**Files**: `walkthrough/journey.md`, `walkthrough/specs/a-journey-you-write.feature`,
`walkthrough/tech.md`, `tests/steps/`.

**Verify** (run, output recorded in `findings.md`):

```bash
grep -c '^### US-' walkthrough/journey.md                  # 7
grep -h '^  Scenario' walkthrough/specs/*.feature | wc -l   # 7
npx cucumber-js --dry-run                                   # 6 collected, 0 undefined, US-6 @skip
npm run spec                                                # 5 passed, 1 failed — US-7
```

**Checklist**:

- [x] **1.1 — every story is accounted for**: seven stories, `unaccounted = 0` passes, one `@refuse`
  compiled to `@skip`. Counts are in the session note below, so the next compile has something to
  differ against.
- [x] **1.2 — the journey is one person in order**, four steps, and its prose carries what stories
  cannot: the first minute, the week-later return, why a deletion has to leave a gap.
- [x] **1.3 — `tech.md` names one runner, one language, and a step glossary** of six phrasings, plus
  the twelve metrics those phrasings may name.
- [x] **1.4 — the hand-written feature carries a note per place the compile was not obvious**: six
  numbered notes in the header, and `F2` records that the first real compile deletes them.

### P2 — The compile verb and its rules

**Verified 2026-11-24, in a copy under `/tmp/p2-drill`.** The verb is a skill, so the drill is a person
following `SKILL.md` on a copy of the folder: emit once (the hand spec was the baseline), emit again
with nothing changed, then change one `@then` and emit a third time. The real `specs/` was never
touched — the drill's output is evidence, not the product.

**Verify** (run, numbers in `findings.md`):

```bash
diff hand-written.spec emitted.spec        # 15 comment lines gone, 0 scenario lines changed
# change `@then routes = 4` to `>= 4`, emit again
diff compile1.spec compile3.spec           # 2 lines, one scenario, no other story moved
```

**Checklist**:

- [x] **2.1 — an unchanged journey produces no diff.** Unchanged stories were emitted byte-identically;
  what the emit does *not* keep is the header, and that is `F2`.
- [x] **2.2 — a changed `@then` changes one scenario**, two lines, and no other story moves.
- [x] **2.3 — a story with no observable `@then` is reported, not compiled.** `F3` says the report is
  the only place this is visible: the suite drops `@skip` scenarios before it runs.
- [x] **2.4 — the compiler stays a skill verb with no program behind it.** The only code is
  `tests/steps/`, which reads the folder and cannot write to it.

### P3 — Install test in the consumer

**Installed 2026-11-24; two checks open.** The skill is linked into both harness directories and reads
from both; `small-talk-agents` got the folder, the runner, one config file and a journey of its own.

```bash
cp -r walkthrough ../small-talk-agents/walkthrough      # then delete the three instance files
ln -sfn <repo>/walkthrough/skill ~/.agents/skills/walkthrough
ln -sfn ~/.agents/skills/walkthrough ~/.workbuddy-ai/skills/walkthrough
```

**Checklist**:

- [x] **3.1 — the skill is reachable from both directories, and the harness lists it**: `head -3` reads
  the same `SKILL.md` through `~/.agents/skills/walkthrough` and `~/.workbuddy-ai/skills/walkthrough`,
  and the skill registry reports `walkthrough` enabled with its `description` — model-visible, unlike
  `flow-trail`, which is `user-invocable-only`. Whether the description *fires* needs a fresh session.
- [x] **3.2 — the copy runs where it lands**: `npx cucumber-js --dry-run` in the consumer collects 5
  scenarios and 20 steps, all undefined, with nothing inside the folder moved and one `paths` line
  added. `F5` says that list is the handover.
- [ ] **3.3 — a person writes a journey before reading the rules.** Blocked on the owner: the journey
  installed there is an agent's draft, built from the format's own example, so it cannot answer
  `DISC-001`.
- [ ] **3.4 — `kill_if` is judged.** Needs two weeks of real product work; the clock starts at the
  first consumer journey, which is 3.3.

### CL — Close

- [ ] Durable evidence moved to `findings.md`
- [ ] `## Outcome` carries Before, After and Command
- [ ] Every decision has a `## Decisions` row with its rejected alternative
- [ ] `## Residual` written; "nothing" is valid, silence is not
- [ ] `DISC-001` in `.sddio` resolved against what P1 and P3 actually did
- [ ] Every earlier card this work used has a `usage.md` row; "none" is valid
- [ ] `git rm flow-trail/doing/walkthrough/progress.md`
- [ ] `git mv flow-trail/doing/walkthrough flow-trail/done/walkthrough`

## Session notes

### 2026-11-23 21:40 — opening

- Did: card moved into `doing/`; baseline measured (three zeroes); four phases written from the
  design chat, with `journey.md`, `landscape/tech.md` and a re-authored `rules/writing.md` folded in.
- Verified by: none — nothing is built yet.
- Used: `sddio_docs/adr/adr_100.md` (ADR-001) — the boundary rule became P2.3 and P4.4.
- Tried and dropped: a fifth column for "assumptions" separate from ideas. Dropped because a belief
  without a falsifier is exactly what `kill_if` already refuses; a second place to write it would
  let it survive there.
- Next: P1 — `AGENTS.md` and `rules/writing.md`.
- Blocked on: none.

### 2026-11-24 11:05 — the entry surface

- Did: chose two doors over one. A `description` on a model-visible skill so it fires on its own, and
  `/walkthrough` as the manual bypass for the days it does not. Both end at `walkthrough/AGENTS.md`;
  the skill restates no rule. The file lives **inside** the folder at `walkthrough/skill/SKILL.md`.
- Did: moved the skill from P1 to P2, correcting the previous session note. Its `description` is a
  restatement of `direction.md`, so P1 would write it twice with the first copy a guess.
- Verified by: `grep -A2 skillOverrides ~/.workbuddy-ai/settings.json` → `flow-trail` is
  `user-invocable-only`, i.e. invisible to the model, so a skill in that mode can only ever be started
  by a person typing it.
- Tried and dropped: `user-invocable-only` as the only mode — it makes the record depend on the one
  thing the folder exists to stop depending on.
- Next: P1 — `AGENTS.md` and `rules/writing.md`.
- Blocked on: none.

### 2026-11-24 11:20 — the journey is the source, the suite is compiled

- Did: inverted the generation. `journey.md` is hand-written prose carrying four markers; `specs/` is
  compiled from it on command. Both earlier drafts generated the artifact a person reads, which is why
  both rotted silently.
- Did: wrote `walkthrough/rules/journey.md` — the source language, six rules. The load-bearing one is
  "prose is never parsed": if the compiler needs it, it moves into a marker.
- Tried and dropped: BDD's own `As a / I want / so that` as the source form. Nothing in it is
  observable, so every scenario has to be invented afterwards.
- Tried and dropped: `bin/compile.sh` with an ID map. The compiler is a skill verb; a program would
  need its own tests and would put a build step back into a folder whose whole claim is that it has none.
- Next: P1 — six stories about small-talk-agents, then one hand compile and read the diff.
- Blocked on: one sentence about what the product is, and who the person in the journey is.

### 2026-11-24 11:25 — renamed `walkthrough`, and the verb became `compile`

- Did: renamed the folder and this card from `product-view` to `walkthrough`; the compile verb dropped
  `bdd` for `compile` — a verb in a command names the act, and `bdd` names the format that comes out.
- Why: the old name described a *view* of something that already exists, and that stopped being true the
  moment the folder became the place the product is written down before it is built.
- Verified by: `git status --short` showed the three card files as renames; `flow-trail-lint.sh` 0/0.

### 2026-11-24 12:10 — the card moved house, and P1 is done

- **Moved**: the three card files and `walkthrough/rules/journey.md` left `small-talk-agents` and
  landed here, which is now the product's home (`sddio_docs/adr/adr_200.md`). The consumer keeps
  nothing of it: `small-talk-agents` is the install test and, after that, a consumer.
- **Installed**: `flow-trail 0.7.1` through its own bootstrap (board, `AGENTS.md` pointer, ignore
  line) and `@sddio/cli 0.3.2` through `npm install --save-dev` + `sddio init --hook flow-trail
  --no-install`. The hook is declared; the bootstrap had already run, so `init` did not fetch it twice.
- **Wrote**: `journey.md` — seven stories, four steps, one person. Resolved the block of 11:20 by
  making the person someone who has the product *in this repository*: a journey about a consumer
  nobody has built produces seven reds and teaches nothing, and P1 asks for exactly one.
- **Compiled by hand**: `specs/a-journey-you-write.feature`, one scenario per story, with six
  numbered notes where the mapping was not mechanical (`F2`).
- **Measured**: 7 stories, 6 collected scenarios (US-6 is `@refuse` → `@skip`), 24 steps, `5 passed,
  1 failed` in 0.046s. The failure is US-7, "the compile runs again", and the error names the missing
  behaviour rather than a missing step.
- **Chose**: six step phrasings and twelve metrics, instead of one step per sentence. `tech.md` holds
  the glossary; `tests/steps/metrics.js` holds the implementation, so adding a metric is a code change
  and the vocabulary stays auditable.
- Verified by: `npx cucumber-js --dry-run` (6, 0 undefined), `npm run spec` (1 red, on purpose),
  `npx sddio start`, `flow-trail-lint.sh`.
- Tried and dropped: keeping the small-talk journey here as the example. It is a document about a
  product that does not exist, checked by a suite with nothing to read.
- Next: P2's verification, which is P3 — install into `small-talk-agents`, write its journey, then
  three compiles of one journey with no diff between them.
- Blocked on: acceptance of the folder as it stands. The install test is the next session, by agreement.

### 2026-11-24 13:30 — the install test

- **Installed the skill**: `~/.agents/skills/walkthrough` → `walk-through/walkthrough/skill`, and
  `~/.workbuddy-ai/skills/walkthrough` → that link. Same shape as `flow-trail`'s install, so both
  harness directories read one file. Firing is untested until a session restart.
- **Installed the folder**: `cp -r` into `small-talk-agents` brought 7 files, 4 of which are the
  product. The other 3 — an 87-line journey, a 66-line spec, one decision — are *this* repository's
  instance and had to go (`F4`). The install is now documented as a copy plus three deletions, and
  the decision row says why not a template directory.
- **Wrote the consumer's journey**: six stories about a first-time visitor to a small-talk product,
  built from the format's own example rather than invented from nothing. It is a draft, and it is
  labelled as one: 3.3 wants the owner's words, and 3.3 is still open.
- **Wrote its spec**: `walkthrough/specs/first-visit.feature`, five scenarios plus US-6 as `@skip`.
- **Ran it**: `npx cucumber-js --dry-run` collects 5 scenarios and 20 steps — all 20 undefined, which
  is the consumer's worklist, not a broken install (`F5`). One `paths` line in `cucumber.mjs`, and
  nothing inside the folder moved.
- **Verified P2 in a copy**, not in `specs/`: emitted the suite from the journey, emitted it again
  unchanged, then changed one `@then`. Unchanged stories were byte-identical; the change produced two
  lines and touched no other story. The first real emit also deleted 15 header comment lines — `F2`,
  measured.
- Verified by: the two `head -3` reads through the symlinks, `npx cucumber-js --dry-run` on both
  sides, and the `/tmp/p2-drill` diffs. `flow-trail-lint.sh` 0/0 after the card was rewritten.
- Tried and dropped: a `walkthrough-template/` beside the product. It would be a second tree kept in
  step by hand, which is the drift the card exists to prevent.
- Next: 3.3 — the owner rewrites `small-talk-agents/walkthrough/journey.md`, then compiles it. 3.4
  waits two weeks from that first real journey.

### 2026-11-24 — the global install (0.2.0)

- **The install left the repository.** `npm install -g @benxgao/walk-through` and nothing else: the
  package carries cucumber-js, resolves it through `import.meta.resolve`, and runs it in-process. A
  consumer keeps no dependency, no lockfile, no `node_modules`, no `scripts.spec`. Verified on a fresh
  `git init` in `/tmp`: `init` → `compile` → two step files → `walkthrough spec`, `1 scenario (1
  passed)`, 3 steps, `node_modules` absent, second `compile` printing `no diff`.
- **Chose a CLI over a skill verb.** A skill can be missing and the folder still looks installed; a
  binary on `PATH` that answers `--version` cannot. `compile`, `spec`, `init`, `skill` are commands; the
  skill now tells an agent to *run* them and never to type a `.feature`.
- **Chose a `resolve` hook over a relative import.** `tests/steps/*.js` says
  `import { Given } from 'walkthrough'`, and `module.registerHooks` rewrites that specifier to the
  package's own root, so a step file names nothing it does not control and no path is hard-coded.
- **Found and fixed `F6`**: `init` carried its own copy of `steps.js` that had drifted from the
  template — it imported `@cucumber/cucumber` (unresolvable without a local install) and declared
  `When(/^reads (.+)$/, () => …)` with a capture group and no parameter, which cucumber 13 rejects with
  `function has 0 arguments, should have 1 …`. Every consumer's first run would have failed on it.
  `init` now copies `templates/steps/` verbatim, so the two cannot drift.
- **Found and fixed `F7`**: `approved: # a date…` was read as the approval value; the trailing comment
  is now stripped. Also fixed `@skip` being concatenated onto a `Scenario:` name.
- Verified by: `walkthrough spec` in this repository (6 scenarios, 25 steps, all passed),
  `walkthrough compile` twice (`no diff` on the second), the `/tmp/fc4`–`fc7` consumer runs, and a
  global reinstall from the tarball under both `walkthrough` and `@benxgao/walk-through`.
- Tried and dropped: copying ESM step files into a temp `.mjs` to dodge cucumber's `require()` of a
  CommonJS projection. `init` writes the minimal `{private, type:"module"}` manifest instead — one
  file, no dependencies, and the step files load as themselves.
- Tried and dropped: publishing as plain `walkthrough`. npm already has a 2013 package at `0.2.1`
  under that name; the package is scoped to `@benxgao/walk-through` and the *command* stays
  `walkthrough`, so nothing a person types changes.
- Blocked on: `npm login`. `npm whoami` returns `ENEEDAUTH` on this machine, so the tarball installs
  locally but nothing has been published yet.

### 2026-11-30 — the package name

- **Corrected the scope.** The package is `@benxgao/walk-through`, matching the repository slug — the
  earlier `@benxgao/walkthrough` (no hyphen) was wrong. Ben's call; the *command* is still plain
  `walkthrough`, so no example a person reads or types changed except the one install line.
- **Stopped the scope leaking into consumers' files.** `src/paths.js` read `name` straight from
  `package.json`, so every compiled spec's provenance line would have said
  `# Compiled by @benxgao/walk-through 0.2.0 …`. It now uses a `COMMAND` constant: the header names
  the command that wrote the file, not the registry entry that shipped it.
- Verified by: `npm pack` → global reinstall → `walkthrough --version` (0.2.0), `walkthrough spec`
  (6/6, 25 steps), `walkthrough compile` twice (`no diff`), and a fresh `/tmp/fc9` consumer whose
  first line reads `# Compiled by walkthrough 0.2.0`.

### 2026-11-30 — requirements-first direction and roadmap

- **Brief**: Ben prioritizes conversational requirements discovery, agent understanding and preparation
  for delivery through flow-trail. Runnable tests are optional; no testing platform should be an
  entry requirement.
- **Planned**: README now holds positioning, interview behavior, minimal records, flow-trail handoff,
  optional verification paths, R1-R4, migration boundaries and success/stop conditions. F8 records
  the source, current coupling and corrections to earlier dependency/BDD advice.
- **Scope**: planning only. No journey, format, shipped template, runtime, test code or dependency
  was changed; the earlier working-tree changes remain in place. No commit, push or release.
- **Historical phases**: the P1-P3 checkboxes above describe the earlier design. P3.3/P3.4 are paused
  pending the new direction; no requirement-discovery or delivery pilot is being claimed as verified.
- **Next**: review and authorize R1, then rewrite the product journey before rules/templates/code.
  R2 must validate a real handoff before optional exporters are expanded.

### 2026-11-30 — narrowed to product requirements discovery for agents

- **Brief**: Ben limits the current product to discovering product requirements for agents. BDD and
  possible flow-trail invocation remain future opportunities, not additional jobs or release gates.
- **Updated**: README now focuses on discover/record/review/answer, lightweight product context,
  R1 discovery core, R2 conversational and fresh-session validation, and feedback-led R3. Removed
  the handoff feature, delivery pilot gate, testing-path matrix and planned integration phase.
- **Recorded**: F9 holds the clarified boundary; F8's broader recommendation is explicitly superseded.
  The earlier session notes are history. The front matter and current plan name the revised phases.
- **Scope**: plan and memory only. No journey, rules, skill/template, runtime, dependency or tests
  changed. No new integration format or command. No commit, push or release.
- **Next**: R1 — revise this product's journey around discovery before changing rules/templates/code.
  No core implementation or discovery pilot is claimed complete.

### 2026-11-30 13:00 — R1 implemented, 0.3.0 packed

- **Did**: rewrote the journey first (8 needs, 2 `@source`, 1 `@open`, 1 qualitative `@then`), then the
  rules (eight markers, six rules), `AGENTS.md` (four routes), the skill (discover/review/answer/decide)
  and `tech.md` (the optional suite, two phrasings). Added `@source` and `@open` to the compiler as
  recorded-but-not-compiled markers, and made `@state` compile to a comment instead of a `Given`.
- **Did**: `init` now writes the record only — `AGENTS.md`, `rules/journey.md`, `journey.md`,
  `decisions/`, `skill/`, and one pointer — and `--with-tests` is the explicit path to `tech.md`,
  `tests/steps/`, `cucumber.mjs` and a manifest. The CLI imports compile/run lazily and `parseArgs`
  moved to `src/args.js`, so help/version/init work with `node_modules` moved aside.
- **Did**: one skill template. `templates/folder/skill/SKILL.md` deleted; `init` copies
  `templates/skill/SKILL.md`. A new `template_drift` metric compares this repository's four mirrored
  files against the templates, so a consumer copy cannot drift silently.
- **Fixed**: `walkthrough spec -- --dry-run` and `--tags <expr>` now reach the runner; `run.js` had a
  `void argv` placeholder and forwarded nothing. An unknown flag is refused by name.
- **Measured**: `compile` → 8 stories, 6 compiled, 1 todo, 1 refused, `no diff` on a second run;
  `spec` → 6 scenarios (6 passed), 18 steps; fresh `git init` + `init` → 5 entries and no manifest;
  `init --with-tests` → 10 files and a placeholder that compiles to `@todo` and runs clean.
- **Packaged**: `npm pack` → `benxgao-walk-through-0.3.0.tgz`, 18 files, 19.3 kB; global install from
  the tarball verified end to end (`walkthrough --version` → 0.3.0).
- **Blocked**: `npm publish` returns `ENEEDAUTH`; `npm whoami` cannot authenticate. Nothing is on the
  registry yet. The tarball is ready at `packages/walkthrough/benxgao-walk-through-0.3.0.tgz`.
- **Scope**: no integration adapter, exporter or handoff command. `flow-trail` is untouched by the
  product; BDD stays an optional consumer.
- **Next**: R2 — one real conversation, then a fresh session continuing from the record.

### 2026-11-30 13:20 — npm is no longer the way in

- **Asked**: whether using it still requires npm. It did for the folder, not for the record.
- **Did**: moved the optional `tech.md` from `templates/folder/` to `templates/tests/`, so
  `templates/folder/` is exactly the four files a consumer needs. `cp -r templates/folder/. walkthrough/`
  plus the skill is a complete install with no npm and no Node; documented in `README.md` and `AGENTS.md`.
- **Measured**: copy install and `init` produce byte-identical `AGENTS.md`, `journey.md`,
  `rules/journey.md` and `skill/SKILL.md` (`diff` per file, 2026-11-30); `init --with-tests` still finds
  `tech.md` at its new path; `spec` remains 6 scenarios, 18 steps.
- **Still true**: `compile`/`spec` need the package (Node + npm). They are optional consumers of the
  record, and nothing in discovery calls them.
- **Repacked**: 0.3.0 tarball rebuilt at `packages/walkthrough/benxgao-walk-through-0.3.0.tgz`;
  publishing still blocked on `ENEEDAUTH`.

### 2026-11-30 13:30 — the runtime is gone, install copies flow-trail

- **Asked**: if npm is not needed, remove every Node dependency and the code around it, and install the
  way flow-trail does.
- **Did**: deleted `packages/`, `tests/`, `cucumber.mjs`, `walkthrough/specs/`, `walkthrough/tech.md`,
  `walkthrough/skill/`. The repository root is now the skill (`SKILL.md`), `templates/` is the only
  copy of the four files a project receives, and `.claude-plugin/plugin.json` carries the version.
- **Did**: `scripts/install.sh` (link the skill into every harness folder, append the pointer, ignore
  `.agents/skills/`, copy the record; idempotent, `--relink`, repairs a broken link),
  `scripts/bootstrap.sh` (newest tag, `~/.walkthrough`, then the installer; `--dry-run`, `--main`,
  falls back to `main` with a printed note when no tag exists), and `scripts/walkthrough-lint.sh`
  (duplicate ids, ids out of order, a need with no status and no content, unknown markers, drift).
- **Did**: the journey's `@then` lines are outcomes in words instead of metric names, because there is
  no runner left to disagree with them. `walkthrough-lint.sh` reports the structural numbers instead.
- **Measured** (2026-11-30): fresh `git init` + `install.sh` → `AGENTS.md`, `.gitignore`, and the three
  record files, exit 0, last line `walkthrough 0.4.0`; second run writes nothing; `--dry-run` writes
  nothing; `lint` → `needs 8 · open 1 · sources 2 · todo 1 · refused 1 · decisions 3`, 0 error; a
  one-line edit to a copied `AGENTS.md` produces the drift warning; the two harness links now resolve
  to the repository root and `~/.agents/skills/walkthrough/SKILL.md` reads.
- **Removed**: the two harness links into `walkthrough/skill`, which broke when that folder was deleted;
  `install.sh` repaired them.
- **Released**: `v0.4.0` tagged and pushed (`8ae4a7f`). The README paste was run end to end from the
  remote: it cloned the tag into `~/.walkthrough`, wrote five files into a fresh `git init` project and
  ended on `walkthrough 0.4.0`; the installed linter reported `0 error`.

