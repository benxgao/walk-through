# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning: `MAJOR.MINOR.PATCH`,
where a rule change is a `MAJOR` for every consumer copy already in the wild.

## [Unreleased]

## [0.13.0] — 2026-12-29

The default record now changes on its own. An empty folder gets a `bootstrap` route and an install
that runs it when the project already has product code; a project with no release tag can write
`@ship unreleased`; the pointer tells ordinary work to update the need a change touches; the lint
names an empty record; and an install replaces an untouched rule page from an older release while
keeping anything the project edited. The rule changes are a MAJOR for consumer copies:
`templates/AGENTS.md`, `templates/rules/journey.md`, `writing.md`, `bootstrap.md` and `checking.md`
changed.

### Added

- **`bootstrap` route** in `SKILL.md` — reads the product first, asks one question only when the
  repository cannot answer it, and writes the first need, the `## At a glance` block and `cursor:` in
  one pass. `install` runs it in the same session when the project already has product code.
- **`@ship unreleased :: <path> :: <string>`** — how a project with no release tag records a
  behaviour that is in the product today; the release name replaces `unreleased` when one is tagged.
- **An empty record is named** — the lint prints one `note` line when a journey holds no need, and
  warns when needs exist but `cursor:` is empty.
- Journey needs US-48 to US-51.

### Changed

- `scripts/install.sh` replaces a page whose bytes equal a template for that path at some release
  tag (an untouched copy from an older release) and reports it as `updated`; a page the project
  edited is kept and reported as `kept — differs from the template`. A joined `flow-trail` edge in
  `walkthrough/AGENTS.md` is re-joined after the replacement.
- The pointer in `AGENTS.md` says to update the need a change touches, not only to read the folder
  before adding one.
- `discover` recomputes the volume's summary block and sets `cursor:` in the same pass; `record`
  accepts `unreleased` as the release part of `@ship`.
- `templates/rules/bootstrap.md` and `templates/rules/writing.md` say the template ships with an
  empty `person:` and `cursor:` line and one question, not with a person and a cursor.

## [0.12.1] — 2026-12-29

Documentation and example cleanup. The rule pages, README and journey needs now use walkthrough's own
product in every example, and the README leads with the three pages that cite each other and the second
journey volume. The skill and rule pages also read both journey volumes wherever they point at the
journey.

### Changed

- The example record in `templates/rules/journey.md`, the first-need example in
  `templates/rules/bootstrap.md`, the README walkthrough and `walkthrough/journey.md` US-3, US-4 and
  US-9 now describe walkthrough's own product instead of an unrelated chat product.
- README rewritten around the three citing pages, the second volume and the current check output;
  stale counts and examples refreshed.
- `SKILL.md` (`record`, `discover`, `review`, `answer`) and `templates/rules/checking.md` and
  `templates/rules/writing.md` name `journey-2.md` or both volumes where they named only `journey.md`.
- `docs/install.md` names `v0.12.1` and no longer calls the roadmap pages new in the current release.

## [0.12.0] — 2026-12-29

The journey, persona and roadmap pages now cite each other instead of restating each other. A
journey header names the same role as the primary persona and points at `walkthrough/persona.md`;
roadmap lines that come from a need cite it as `(US-<n>)`, and `- [x]` means the repository delivers
the item today. A journey past about twenty needs can split into `journey-2.md`, and the check reads
counts, markers and anchors across both volumes.

### Added

- **`journey-2.md` second volume** — both files share one ID space, each opens with its own
  `## At a glance`, and the lint reads markers, `@ask`, `@open`, `@ship` anchors and summaries from
  both volumes.
- **Journey rule § A second volume** in `templates/rules/journey.md`.
- **Roadmap checkbox meaning and `(US-<n>)` citations** in `templates/rules/roadmap.md` and
  `templates/roadmap.md`.
- Journey needs US-46 and US-47.

### Changed

- `templates/rules/journey.md` says `person:` is the primary persona's role name in
  `walkthrough/persona.md` and the summary's first line starts with the same words.
- The startup table names `journey-2.md` and says when to read `persona.md`.
- `walkthrough/persona.md` is filled for this repository; `walkthrough/roadmap.md` cites needs and
  ticks delivered boxes.
- The skill's `roadmap` route reads both journey volumes into `Timeline.md`.

## [0.11.0] — 2026-12-25

Walkthrough now carries a reusable delivery roadmap page beside the persona. The page keeps the compact
roadmap shape: `MVP`, `Next` and `Later` stages, one heading per repository under each stage, one
checkbox per feature with the technology it uses, and `Deferred` at the end. A roadmap request now
writes `walkthrough/roadmap.md` and reads `walkthrough/rules/roadmap.md`. The installer adds both files
when they are missing and leaves existing consumer content untouched.

### Added

- **`templates/roadmap.md`** — the reusable one-page delivery roadmap shape derived from an existing
  consumer roadmap page.
- **`templates/rules/roadmap.md`** — where the roadmap lives, which headings it keeps, what each stage
  means, and the rule that every `Next` line carries a `trigger:` and every `Later` line an `evidence:`.
- **`walkthrough/roadmap.md`** and **`walkthrough/rules/roadmap.md`** — this repository's own copy of
  the installed roadmap pages.
- The startup table, install docs and skill route now point roadmap work at `walkthrough/roadmap.md`.
- The lint warns when `roadmap.md` or `rules/roadmap.md` is missing, without reading the roadmap's
  lines.
- Journey need US-45 records the request.

### Changed

- `templates/rules/journey.md` says the delivery roadmap is a separate hand-written page, not the
  generated `Timeline.md`.
- `scripts/install.sh` skips `.DS_Store` when it copies templates.

## [0.10.0] — 2026-12-24

Future plans now carry an explicit horizon. `@plan_next` means a need is accepted for the next planning
pass; `@plan_later` keeps a valid future direction visible without making it the next commitment. `@open`
and `@todo` keep their separate meanings: an unanswered question and an incomplete record.

### Added

- **Plan horizon guidance** in the journey, writing, checking, README and install pages.
- **Upgrade guidance** that asks an existing consumer to choose `@plan_next` or `@plan_later` for each
  old `@plan` line instead of guessing.
- **Installer migration notice** when an existing journey still contains the old bare `@plan` marker.

### Changed

- Renamed the active plan markers from `@plan` to `@plan_next` and `@plan_later`.
- The roadmap now reports `next` and `later` separately while keeping open questions and incomplete
  records outside those horizons.
- The lint counts both plan markers as `planned`, reports their separate counts, and treats bare `@plan`
  as an unknown marker.

## [0.9.1] — 2026-12-24

Persona guidance now names only the predefined walkthrough pages. References to an arbitrary external
persona path were removed from the skill, templates, documentation, and product record.

### Changed

- Removed external persona-path instructions while keeping `walkthrough/persona.md` as the persona home.

## [0.9.0] — 2026-12-24

Walkthrough now carries a reusable persona page beside the journey. The page keeps the compact
persona shape: one product model, a primary persona, secondary personas, product usage in
clear prose and bullets, and explicit exclusions.

A persona request now writes `walkthrough/persona.md` and reads `walkthrough/rules/persona.md`. The
installer adds both files when they are missing and leaves existing consumer content untouched.

### Added

- **`templates/persona.md`** — the reusable one-page persona shape derived from
  an existing consumer persona page.
- **`templates/rules/persona.md`** — where the persona lives, which headings it keeps, and how product
  usage belongs in the existing prose and bullets rather than a new event schema.
- **`walkthrough/persona.md`** and **`walkthrough/rules/persona.md`** — this repository's own copy of
  the installed persona pages.
- The startup table, install docs and skill route now point persona work at `walkthrough/persona.md`.

### Changed

- A persona is product context, not a second journey. Detailed step-by-step needs still belong in
  `walkthrough/journey.md`.
- Existing consumer persona files are left untouched during upgrade. A new persona page is add-only.

## [0.8.0] — 2026-12-03

The record now says in its first ten lines where the product stands, every open question says who is
blocking it, and "shipped" points at a string a later session can check. The rule page was split into
four, so a session reads one page at start-up instead of five files that disagreed about how many rules
there were.

A consumer copy gains the new pages on its next install and keeps every need it wrote. Two files are
worth replacing by hand: `walkthrough/AGENTS.md` and `walkthrough/rules/*.md`. `journey.md` is never
touched — but a copy that never adds a `## At a glance` block will see one error from the lint, because
that block is now how a reader enters the file.

**The markers are English**, including in that one pass: a copy that still writes `@ask 决定` / `@ask 验证`
or opens with the Chinese summary heading gets one error per line until the two strings are replaced.
Nothing a need says changes — the repair is a find-and-replace.

### Added

- **`## At a glance`** — ten lines at the top of `journey.md`: the person, four counts, and the three
  questions to settle next. Recomputed at the end of a pass; the lint checks the IDs it names and warns
  when the counts go stale.
- **`@ask`** — one under every `@open`, `decide` or `verify`. The lint counts both, so a review can name the
  questions waiting on a person instead of all nineteen.
- **`@ship` anchors** — `@ship 0.8.0 :: path :: a string still in that file`, never a line number.
  `(anchor pending) :: path` is the honest debt. The lint reports an anchor whose string is gone.
- **`rules/writing.md`, `rules/checking.md`, `rules/bootstrap.md`** — the write-time page, the
  read-back page, and three questions with one example each for a record that holds no need yet.
- **`Timeline.md`** — `Need｜Status｜Release｜Anchor｜Since`, rewritten whole by `roadmap`. It replaces
  the hand-kept `## Roadmap` section, which is gone from the template.
- **`cursor:`** in the frontmatter: the date, the release and the commit the record was last
  reconciled against. `rules/reconcile.md` is named in the load table and not written.
- **`docs/example-journey.md`** — a first pass written badly on purpose, with what each defect costs.
- **A second volume** — `journey-2.md` is read as the same ID space, so a record past about twenty
  needs can split without an ID meaning two things.

### Changed

- **`walkthrough/AGENTS.md` is a start-up page**, not a rule file: one entry line, three prohibitions, a
  table saying which page is read when. The admission test, the write tiers and the unobserved-work
  rules moved to `rules/writing.md`.
- **`@refuse` is one clause on the need**, plus `@reopen <condition>` when something specific would
  bring it back. `decisions/` is a one-row-per-refusal index, not a folder of diaries.
- **`decisions/` holds refusals only.** The four pass journals and two earlier decision documents were
  moved to `flow-trail/done/walkthrough/findings.md` § Archive, where a dated log belongs.
- **The silent-change rule watches promises, not just headings.** A `@then` or `@ship` rewritten under
  an unchanged heading is named unless a card, a decision, or `[need:US-<n>]` / `[need:none]` in the
  commit message explains it. A new need is not a change and stays quiet.
- **`install.sh` reads the page list from `templates/`** instead of naming three files, so a page added
  to the template lands without a second edit.
- `README.md` and `docs/install.md` name the format instead of restating it; the marker table now lives
  in one file. The front page leads with what a reader checks first — the summary block, the anchor, the
  `cursor:` line — and the install section lists the four rule pages by name.

### Fixed

- **`refused` counted marker lines, not needs** — a refusal whose reason sat on the next line read as a
  draft. It is counted on the need now, and `decisions/README.md` is checked against it.
- **The lint's first release-read of a volume** resolved `journey.md` against the repository root
  instead of the folder, so the silent-change rule could not read the previous version of a nested
  record.

## [0.7.0] — 2026-12-02

The front page now says what the product is for: a product written down while it is still an idea,
and kept honest after it ships. Nothing in `templates/` moved, so a consumer copy needs no action —
upgrade only if you want the drift warning and the new README.

### Changed

- **`README.md` rewritten around the two jobs** — recording what exists and working out what should
  exist — instead of around the file layout. It opens with the problem (every session re-derives the
  product), shows a before/after table, and walks two sessions: one before anything is built, one after
  the first release. Two sections are new: `## The problem, in one file` and `## Where it fits`
  (`AGENTS.md`, flow-trail, sddio). The stale `needs 22` sample and a duplicated sentence in the marker
  paragraph were fixed.
- `docs/install.md` § Upgrade now says what an upgrade does **not** move: a `walkthrough/AGENTS.md` or
  `rules/journey.md` copied from an older release keeps the older admission test, and shows the warning
  the lint prints for it.

### Added

- **`walkthrough-lint.sh` names the release a copy fell behind.** If a copy's bytes equal a published
  template's bytes and the template has changed since, the warning reads `it is the v0.5.0 text and
  templates/rules/journey.md has changed since`. Matched by blob, not mtime, because `cp` stamps a stale
  copy with the time it was copied.
- `bootstrap.sh --dry-run` prints `release  vX.Y.Z` first, so the plan names the version it would install.
- `sddio_docs/adr/adr_300.md` — supersedes ADR-001 and ADR-002, which still described `specs/`, `tech.md`
  and the compiled suite deleted in 0.4.0.
- `walkthrough/decisions/2026-12-02-three-needs-recorded-and-none-invented-away.md` — the reason US-23
  to US-26 exist, in the form the silent-change rule reads.
- `walkthrough/journey.md` § 10 and § 11 — US-23 to US-26, recorded from the install rather than from a
  conversation: upgrading a copy, the pointer a session finds, a need that moved being named, and a copy
  that fell behind.

### Fixed

- This repository's own `walkthrough/AGENTS.md` and `walkthrough/rules/journey.md` were the 0.5.0 text
  while the release was 0.6.0, and the drift check could not see it. Both now come from `templates/`,
  with the joined edge restored the way `install.sh` restores it.
- The README's lint sample said `needs 22 · shipped 12` with a second copy of the last rule sentence;
  it now matches what `walkthrough-lint.sh` prints for this folder.
- `README.md` said an install writes "three Markdown files" and, four lines above, "copy four files".
  One of the four is `decisions/`, a folder the install creates empty.

## [0.6.0] — 2026-11-30

The record can now be filled from the product itself, not only from a conversation. A seventh verb,
`record`, inspects what exists and writes it down with a source and the release it landed in.

The admission test changed: a described behavior with a source belongs in the folder even when the
code already implements it. A consumer copy that keeps the old test will silently skip the functions
it can most easily verify, so replace `walkthrough/AGENTS.md` and `walkthrough/rules/journey.md` from
`templates/`. Your needs are untouched, and no marker is required: a need without `@ship` still lints
without error.

### Added

- **`record`** — the fifth route and the seventh verb. Read the install scripts, the checks, the
  routes and the changelog; write one need per function a person can do, with `@when`, `@then`,
  `@source` and `@ship`, and say in the moment's prose what the pass did not inspect.
- `rules/journey.md` § Recording what already exists — a behavior the code implies still belongs in
  the record; a behavior nobody has run keeps `@open` or `@todo`; `@ship` is a claim about
  availability, not about a merge.
- Trigger phrases a person actually says: "record what this actually does", "catch the record up",
  "what does this do today".

### Changed

- **The admission test admits a described behavior.** Rule 1 was "a restatement of the code is a
  defect", which forbade exactly the sentence a recorder must write. It now forbids a sentence nobody
  would act on, and rule 3 keeps the ban on file names, flags and internal steps.
- `AGENTS.md` has five routes, not four. `discover` keeps its job — reading a half-formed idea — and
  does not grow an inspection branch.
- `README.md` counts seven verbs and gained two `Use it` rows plus one `What it will not do` bullet:
  no claim of complete coverage.

### Fixed

- `flow-trail/done/walkthrough` and `flow-trail/done/walkthrough-trigger` metric rows that had stopped
  being runnable: a `cmp` assertion that broke the day 0.5.0 uncommented the edge, three Command cells
  holding prose instead of a command, and a `grep -c` that exits `1` when the count is `0`.
  `verify-outcome.sh --run` now reports `18 ok, 0 drifted, 0 command failures`.

## [0.5.0] — 2026-11-30

The record says what the product does today and what it plans, and the two installs find each other.
Nothing new to install: the same paste, the same four files. A copy already in the wild stays
valid — the new markers are optional, and a need without either lints without error.

### Added

- `@ship <version>` and `@plan <phase>` — two optional markers that answer "is this built" without
  a second document. `## Roadmap` names both lists by need ID, plus what was turned down.
- **A silent-change rule.** `walkthrough-lint.sh` reads `git diff` against `HEAD` and warns when a
  `### US-n` heading changed in a commit that neither a `flow-trail` card nor `decisions/` mentions.
  It reports and exits `0`; a tree without git prints `nogit` and skips the rule.
- **A handshake between the two installs.** With `flow-trail/README.md` and `flow-trail/usage.md`
  present, `install.sh` uncomments the `flow-trail@card.close → walkthrough@review` edge in
  `walkthrough/AGENTS.md` in place and logs one `usage.md` row. Without them it prints
  `no flow-trail here; the pointer is the only hook` and creates nothing.
- `scripts/seek-walkthrough.sh` — flow-trail's side of the same handshake, for when the record is
  already there and the board arrives second.
- A pointer target for `.github/copilot-instructions.md`, and a closing line for the install that
  tells a session to keep working instead of interviewing.

### Changed

- **The record is written unobserved.** Rule 7 in `rules/journey.md`, § Unobserved by default: a
  session infers from the diff, the board and the transcript, and asks only when a wrong entry could
  not be undone by a later diff. `discover` infers first and offers the line back.
- `AGENTS.md` ships an `## Edges` section whose edge is commented out until a partner is found. The
  uncommented line is also the marker: a second install says `already declared` instead of logging.
- The lint output gained `shipped` and `planned` counts, and the drift check tolerates exactly the
  two comment characters a declared edge adds — nothing else.

### Fixed

- The README still advertised eight markers, six rules and `decisions 3`, and its paste block still
  asked the agent to interview the person it was installing for. All three now match 0.5.0.

## [0.4.0] — 2026-11-30

The package is gone. `walkthrough` is a skill, four Markdown templates and three `bash` scripts, and
the install is the one flow-trail uses: paste a line at your agent.

### Added

- `scripts/bootstrap.sh` — asks the remote for its newest tag, puts the checkout in `~/.walkthrough`,
  then runs `install.sh`. `--dry-run` prints the plan, `--main` follows the branch.
- `scripts/install.sh` — link the skill into every harness folder, append the pointer to `AGENTS.md`,
  ignore `.agents/skills/`, copy `templates/` into `walkthrough/`. Idempotent; `--relink` replaces an
  older copy; a broken link into a moved checkout is repaired rather than reported.
- `scripts/walkthrough-lint.sh` — duplicate IDs, IDs out of order, a need with no status and no
  content, an unknown marker, and template drift. A report, never a rewrite.
- `.claude-plugin/plugin.json` — the one file that carries a version.
- `SKILL.md` at the repository root, with an `install` verb, so the root is the skill.

### Changed

- **No runtime.** `packages/walkthrough/`, `tests/`, `cucumber.mjs` and the compiled `specs/` are
  removed. Nothing in this repository needs npm, Node, Python or a test framework, and nothing writes
  a `package.json` into a consumer's repository.
- `walkthrough/skill/SKILL.md` moved to the repository root; `templates/` is the only copy of the four
  files a project receives. `init`, `compile`, `spec`, `explain` and the npm install are gone.
- The journey's `@then` lines are outcomes in words, not metric names: there is no runner left to
  disagree with them, and `walkthrough-lint.sh` reports structure instead.

## [0.3.0] — 2026-11-30

Superseded before publication by 0.4.0: the npm package described below was built and installed
locally, then removed along with the runtime it needed. Kept for the record.


The product is discovery. The folder records what a product needs, why, and what is still undecided;
compiling that record into scenarios stays possible and stops being the front door.

### Added

- `@source` and `@open` — where a need came from, and what nobody has decided yet. Both are recorded
  and never compiled, so a later session reads them first.
- `walkthrough init --with-tests` — the explicit path to the old setup. Without it, `init` writes no
  test file, no manifest and no runner config.
- **A zero-install path.** `templates/folder/` holds exactly the record, so
  `cp -r packages/walkthrough/templates/folder/. walkthrough/` is a complete install with no npm and
  no Node. The optional `tech.md` moved to `templates/tests/` so a copy cannot pick up the runner.
- Metrics `qualitative`, `open_questions`, `sources`, `decisions` and `template_drift`, so a record can
  assert that a qualitative need survived and that a copy has not drifted from the shipped templates.
- `walkthrough` as a skill with four verbs: discover, review, answer, decide.

### Changed

- **`init` writes the record and nothing else.** `AGENTS.md`, `rules/journey.md`, a journey
  placeholder, `decisions/`, `skill/`, and one section in the consumer's `AGENTS.md`.
- **A `@state` compiles to a comment, not a `Given`.** It is context rather than an assertion, so a
  runner is never asked for a step definition for a sentence nobody claimed. This changes compiled
  output: recompile, and the `Given` lines become comments.
- **`@then` is words.** A count or comparison is welcome when the owner gave one; a qualitative
  outcome is a real outcome. `@todo` now also covers "nobody has pinned this down yet".
- The default step glossary is two phrasings (`When reads <path>`, `Then <metric> <op> <value>`),
  because `Given` is no longer emitted.
- `--help`, `--version`, `init` and `skill` no longer load the compiler or the runner, so discovery
  works on a machine where the optional suite was never installed. `parseArgs` moved to
  `src/args.js`.
- `assertFolder` checks `AGENTS.md` and `journey.md`. `specs/` belongs to the optional suite, so a
  folder with no compiled scenario is a working folder.

### Removed

- `templates/folder/skill/SKILL.md` — a second copy of the skill template. `templates/skill/SKILL.md`
  is the only authority; `init` copies it into the folder.
- `templates/folder/tech.md` moved to `templates/tests/tech.md`, so `templates/folder/` is the record
  and nothing else. `init --with-tests` reads the new location.

## [0.2.0] — 2026-11-24

The install moved out of the repository and onto the machine. A consumer now needs Node and nothing
else: no `package.json`, no lockfile, no `node_modules`, no `scripts.spec`.

### Added

- `npm install -g walkthrough` — one package, one dependency it carries itself
  (`@cucumber/cucumber`), resolved through `import.meta.resolve` so it works from the global prefix.
- `walkthrough init`, which writes the folder, `tests/steps/{steps,metrics}.js`, `cucumber.mjs`, a
  minimal `{private, type:"module"}` manifest when none exists, and the `AGENTS.md` pointer. Existing
  files are reported as `kept`, never overwritten, unless `--force`.
- `walkthrough compile` — idle writes nothing and prints `diff     no diff`; a change prints
  `added`/`changed`/`not run` lists. `pretty(parse(x)) === x` holds, so an unchanged story is
  byte-identical between compiles.
- `walkthrough spec` — the runner, in-process, with `--dry-run`, `--tags` and the rest passed through.
  Exit codes: `0` no drift / green, `1` drift or a failed scenario, `2` could not run.
- `walkthrough skill [--agents|--claude|--workbuddy|--print]` — links `SKILL.md` into a skill directory.
- `@person` as a fifth marker, scoped to one step, for the case where the person doing it is not the
  front-matter person.
- Metrics `drift` and `dependencies`, so a repository can assert "the specs match the journey" and
  "this repository has no dependencies" as stories of its own.

### Changed

- **A repository no longer installs anything.** The copy-the-folder install is gone; `walkthrough init`
  generates the same files from the package's `templates/`, which is now the only copy of each.
- Steps import from `walkthrough`, not `@cucumber/cucumber`: a `resolve` hook binds the bare specifier
  to the package's own root, so `tests/steps/*.js` names no path it does not control.
- `cucumber.mjs` is read by the CLI rather than by cucumber, so a host `package.json` without `"type"`
  no longer produces `MODULE_TYPELESS_PACKAGE_JSON` noise on every run.
- `compile` and `spec` are CLI verbs, not skill verbs: a skill can be missing, a binary on `PATH`
  cannot be silently absent in a way that still looks like a working folder.

### Fixed

- The install's `cucumber.mjs` was missing `import: ['tests/steps/**/*.js']`, so a consumer who
  followed it wrote step definitions cucumber never loaded and every step stayed undefined forever.
- `walkthrough init` wrote an inline copy of `steps.js` that had drifted from
  `templates/steps/steps.js`: it imported `@cucumber/cucumber` (unresolvable without a local install)
  and declared `When(/^reads (.+)$/, () => …)` with a capture group and no parameter, which cucumber 13
  rejects outright. `init` now copies both template files, so the two cannot drift again. Verified on a
  fresh `git init`: `1 scenario (1 passed)`, 3 steps, no `node_modules`.
- `approved: # a date…` was read as the approval value instead of being treated as empty, because the
  trailing comment was not stripped.
- `@skip` was concatenated onto the end of a `Scenario:` name, producing `Scenario: US-6 … @skip`.
- Node 22's `ExperimentalWarning` for `stripTypeScriptTypes` is silenced for the length of the call and
  passed through for every other warning.

### Known limits

- Published as `@benxgao/walk-through`: unscoped `walkthrough` on npm is an unrelated 2013 package.
  The installed command is plain `walkthrough`, so the scope never appears in what a person types.
- No CI. `walkthrough spec` is the whole loop.
- Windows is untested. The self-binding uses `pathToFileURL`, but the `require` hook assumes POSIX
  paths in one place (`/node_modules/`).

## [0.1.0] — 2026-11-24

The first version a consumer can record. Measured: 7 stories, 5 scenarios that run, 2 refusals with
their reasons, `npm run spec` green.

### Added

- `walkthrough/` — the journey format (`rules/journey.md`), this product's own `journey.md`, the
  compiled suite, the decisions store, and the entry skill.
- `walkthrough/decisions/2026-11-24-the-second-compile-is-a-drill.md` — what replaced the scenario
  that could never pass.
- The install: four steps, the consumer's `AGENTS.md` pointer, and the three gotchas that make a
  half-done copy look finished.
- `CONTRIBUTING.md`, `CHANGELOG.md`, `SECURITY.md`, issue templates.

### Changed

- **The suite is green.** US-7 is refused instead of failing: the compile is a skill verb, so no step
  definition can run it twice. The drill that checks the second compile is recorded instead.
- The spec is a real compile now, not a hand pass — its header is one provenance line, and the rule
  that regenerates it lives in `rules/journey.md`.
- Step glossary: 6 phrasings → 5. Metric vocabulary: 12 → 11 (`diff` left; no scenario may name it).
- `README.md` rewritten as a front page: problem, quick start, one worked example, the path table,
  the install, and what the tool refuses to do.

### Refused

- US-6 — the journey writing source code. Compiles to a `@skip` carrying the reason.
- US-7 — a scenario proving the second compile costs nothing to read. Same shape, different reason.

### Known limits

- The compile is a skill, so it needs `walkthrough/skill/SKILL.md` linked into a skill directory on
  the machine. The folder alone runs the suite; it cannot start the compile.
- No CI. `npm run spec` is the whole loop.
- One consumer has installed this; its journey is still a draft, so the "a
  person writes one before reading the rules" experiment is unproven.

[0.2.0]: https://github.com/benxgao/walk-through/releases/tag/v0.2.0
[0.1.0]: https://github.com/benxgao/walk-through/releases/tag/v0.1.0
