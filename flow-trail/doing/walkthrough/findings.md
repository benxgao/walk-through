# Findings: walkthrough

What this card learned. Conclusions live in [`README.md`](./README.md). Ordered by what it costs a
reader **not** to know — not by when it was found. Each entry ends with what cites it, so a claim
that has stopped mattering can be found and retired instead of outliving its usefulness.

## F10 — A state is context, so a compiled comment beats an invented Given

- **Saw** (2026-11-30, R1 implementation) — a catch-all `Given(/^.+$/)` made every step ambiguous:
  cucumber matches all definitions regardless of keyword, so `6 scenarios (6 ambiguous)`.
- **Saw** — demanding one step per `@state` puts a runner back in front of the conversation: a state is
  a sentence about the situation, and nobody claimed it.
- **Means** — `@state` compiles to `    # state: …` above the steps. The claim is in `@then`, and the
  glossary drops to two phrasings.
- **Cost if unknown** — either ambiguity, or a step file that has to grow a function for every situation
  an owner describes, which is the same entry condition the direction removed.
- **Cited by** — `rules/journey.md` § Compiling, `tech.md` § Step glossary, `CHANGELOG.md` 0.3.0.
- **Check** — `walkthrough compile` emits a `# state:` line for every compiled need, and `walkthrough
  spec` reports `6 scenarios (6 passed)` with no ambiguity.

## F9 — Discovery is the only current product job; integrations are future possibilities

- **Source** (2026-11-30, Ben's follow-up) — focus on 'product requirements discovery for agents'.
  Leave room for future BDD tests and possible flow-trail invocation, without emphasizing testing
  or planning work as product responsibilities.
- **Saw** — the earlier plan added a handoff route, delivery pilots, verification paths and a test
  integration phase. Making them optional still gave them too much weight in the product scope.
- **Means** — discover, record, review and answer are the core loop. Preserve intent, reasons,
  assumptions and open questions; validate useful interviewing and continuity across sessions.
- **Boundary** — stable story references and explicit behavior leave room for later consumers.
  No integration API, exporter, handoff command, task schema or integration-specific metadata now.
  BDD and flow-trail are neither prerequisites nor release gates, nor promised later phases.
- **Cost if unknown** — agents turn a focused discovery tool back into a combined requirements,
  planning and testing workflow, adding work before the owner's product intent is understood.
- **Cited by** — README's requirements-first direction, revised R1-R3 and success/stop conditions.
- **Check** — R2 reviews a real product conversation and a fresh-session continuation. It requires
  no implementation slice or tests. This plan update does not claim that pilot has been run.

## F8 — Requirements discovery is the product; executable BDD is one optional output

The later scope clarification in F9 supersedes this entry's broader product recommendation and
proposed delivery/test pilot gates. The observations and technical corrections below remain evidence
from the earlier discussion, not current product obligations.

- **Source** (2026-11-30, Ben's product-direction brief) — walk-through should help agents understand
  the project, draw out requirements from conversation, and prepare later testing and delivery.
  Runnable cases are desirable, not required. Complete intent can feed flow-trail directly.
- **Saw** — the README positions compilation and executable scenarios as the central promise;
  `walkthrough/tech.md:8-20` prescribes Cucumber/Node and excludes other runners for the current setup.
  Those are implementation choices, not requirements of a platform-neutral product protocol.
- **Saw** — `src/init.js:69-81,99-106` creates JS step files, a root `package.json` when absent, and
  a Cucumber config. 'No npm dependencies in the consumer' is not 'no manifest or Node prerequisite'.
- **Saw** — `src/compile.js:16` imports the Cucumber adapter; `bin/walkthrough.js:9-10` imports compile
  and run eagerly. `src/cucumber.js` resolves Cucumber at module load, coupling even help/init to it.
- **Saw** — `toGherkin` classifies stories using marker presence, `@todo` and `@refuse`; it does not
  establish that a `@then` is observable, its metric exists, or any assertion has passed. A missing
  state gets an invented fallback Given. Semantic quality still requires review.
- **Correction to earlier advice** — removing direct parser/printer use while retaining Cucumber
  does not remove Cucumber's transitive parser dependencies. No package-count reduction was proved.
- **Correction to earlier advice** — a feature can be reused by different runners with compatible
  syntax and their own step implementations. It does not intrinsically belong to one runner.
  Playwright-BDD supplies such a JS/TS bridge; native Playwright and Python pytest paths need no BDD.
- **Correction to earlier advice** — explicit step implementations do not violate 'prose is never
  parsed'. File metrics can be wrong too. The useful guarantee is that deterministic tools do not
  invent behavior; implementing or reviewing assertions is a separate responsibility.
- **Correction to earlier advice** — excluded `@skip` scenarios need no dummy step implementation.
  Tag filtering must be configured for the selected runner. Silently passing a todo is not a fix.
- **Correction to earlier advice** — `.feature` is not proof of execution. Cucumber formatters report
  Cucumber runs; a Playwright Test run uses its own reporting path. A card, a journey, a scenario and
  a run are not a mandatory 1:1 mapping.
- **Means** — allow incomplete and qualitative requirements, record uncertainty and source, and
  distinguish owner confirmation, verification readiness, and actual delivery evidence. Keep a
  dependency-free core and optional exports rather than replacing Cucumber with a bespoke runner.
- **Cost if unknown** — agents force useful intent into made-up numbers, mark valid needs as skipped,
  and require a testing platform before the owner can explain the product or start delivery.
- **Cited by** — the earlier requirements-first plan; F9 records why its R1-R4 scope was narrowed.
- **External references** (checked 2026-11-30) —
  https://playwright.dev/docs/intro describes JS/TS Playwright Test;
  https://playwright.dev/python/docs/intro recommends pytest for Python;
  https://vitalets.github.io/playwright-bdd/ describes optional feature-to-Playwright generation and
  separate step implementations. These support integration choices, not a completed migration.
- **Earlier proposed check, superseded by F9** — resume without the original chat and deliver a
  story-referenced slice without `.feature` files. No such pilot was completed; delivery is no longer
  a release condition in the revised discovery plan.

## Reference — the folder as built, 2026-11-24

| Path | Holds | Written by |
| --- | --- | --- |
| `AGENTS.md` | the admission test, four routes, three write tiers | a person |
| `rules/journey.md` | the format: four markers, six rules | a person, rarely |
| `journey.md` | the product in one person's words, before it is built | a person, freely in prose |
| `tech.md` | the runner, the language, the step glossary | either |
| `specs/` | the compiled suite, one scenario per story | the compile, never a person |
| `decisions/` | the choice, the reason, the option that lost | a person |
| `skill/SKILL.md` | the entry: answer, compile, write | a person, and it is short on purpose |

## F1 — The trigger is a `description` line; a slash command can only be typed by a person

- **Saw** (2026-11-24, `~/.workbuddy-ai/settings.json` and `ls -la ~/.agents/skills/ ~/.flow-trail`) —
  `skillOverrides` names exactly two skills, both `user-invocable-only`; `flow-trail` installs as two
  symlinks ending at its own checkout; this repository's `.gitignore` hides `.agents/skills/` and the
  project-level `.workbuddy-ai/`.
- **Means** — three consequences for this folder:
  - The switch is one key in a home-directory settings file. Absent from it, the model sees the skill
    and may start it; `user-invocable-only` hides it, so only a typed `/name` reaches it.
  - In the visible mode the `description` is the trigger. `flow-trail`'s is a list of phrases ("plan
    this", "where were we") — that, not `/flow-trail`, is what fires it.
  - A skill under `.agents/skills/` or `.workbuddy-ai/skills/` is in no git repository: both are
    ignored here. So it cannot survive a copy or a fresh clone, and has to ride inside `walkthrough/`
    and be linked out.
- **Cost if unknown** — someone puts the skill in `.agents/skills/`, it works on this machine, and the
  folder shipped to a consumer next month has no entry point at all. The loss is invisible until the
  first clone, and by then the description is stale too.
- **Not in the code because** — the mechanism lives in a settings file in the home directory and two
  symlinks; `git ls-files` shows nothing about which skills exist or who can start them.
- **Cited by** — `flow-trail/doing/walkthrough/README.md` `## Decisions`, the two entry rows; and
  checklist 2.4 by name, because the progress file is deleted at close and a path to it would rot.
- **Check** — `git check-ignore -q .agents/skills/x && git check-ignore -q .workbuddy-ai/skills/x`
  exits 0 while both project locations stay ignored.

## F2 — A generated file cannot carry the notes that explain it

- **Saw** (2026-11-24, hand compile) — the hand pass needed twelve header lines for six places where
  the mapping was not mechanical (`grep -c '^#   [0-9]\.' walkthrough/specs/a-journey-you-write.feature`
  reports 6). They sit in the file the compile owns, and nothing reads them.
- **Means** — the first real compile deletes all six. The knowledge is real — `@state` becoming every
  story's Given, the ID becoming a tag rather than a title, `@refuse` carrying no steps — and it has
  exactly one home that survives: the journey's markers, or P2's own rules. It cannot live in `specs/`.
- **Cost if unknown** — P2 regenerates `specs/`, the annotations vanish, and the next person re-derives
  them from the diff of a file they were told not to read closely. The hand compile's whole purpose was
  to produce those notes before a machine wrote them away.
- **Not in the code because** — no compile exists to have an opinion. Once it does, "where do the
  compiler's own notes live" is a decision, and it is not derivable from the six rules.
- **Cited by** — `README.md` `## Lessons` first bullet, and P2 in the progress file, by name.
- **Check** — `grep -c '^#   [0-9]\.' walkthrough/specs/a-journey-you-write.feature` reports 6 today;
  after the first real compile it reports 0, and that is the moment the notes have to have moved.

## F3 — A refusal is silent in the run and loud only in the report

- **Saw** (2026-11-24, `npx cucumber-js --dry-run`) — 7 stories, 6 scenarios collected: US-6 is
  `@refuse` and compiles to a `@skip` scenario, which `tags: 'not @skip'` removes before it runs.
- **Means** — the suite cannot prove a refusal. Delete the `@refuse` line and the number of collected
  scenarios does not change; the loss shows up nowhere except the compile report, which is chat output
  today and written nowhere.
- **Cost if unknown** — the one outcome the folder calls unacceptable ("a silent skip") has a silent
  failure mode of its own. The count that would catch it — stories against scenarios — is the count
  this design deliberately makes unequal.
- **Not in the code because** — the report is a skill's reply, not a file. Until something writes it,
  "we refused X" is a sentence in a transcript.
- **Cited by** — `README.md` `## Lessons` fourth bullet, and P2.3 in the progress file.
- **Check** — `grep -c '^### US-' walkthrough/journey.md` is 7 while
  `npx cucumber-js --dry-run | grep 'scenarios ('` reports 6; the difference must equal
  `grep -c '^@refuse' walkthrough/journey.md`, which is 1.

## F4 — The copy is not the install

- **Saw** (2026-11-24, install into `small-talk-agents`) — `cp -r` landed 7 files. Four are the
  product (`AGENTS.md`, `rules/`, `tech.md`, `skill/`); three are this repository's instance: an
  87-line `journey.md` about walk-through itself, a 66-line spec compiled from it, and one decision.
  Deleting those three and writing the consumer's own journey left 6 files.
- **Saw** — after the copy, the consumer's `AGENTS.md` said nothing about the folder. `flow-trail`'s
  installer writes its own pointer for exactly this reason, and a `description` is read only if the
  agent looks. The install now ends with that pointer, and it is the fourth step in the `README`.
- **Means** — "the copy is the install" holds only after three deletions *and* one addition, none of
  which the folder can do for itself. A copy that keeps the old spec ends up with two `.feature` files,
  and a copy with no pointer is found only on the days the description happens to fire.
- **Cost if unknown** — the consumer's run goes green or red for reasons unrelated to their product,
  and the first thing they debug is someone else's journey. The check that would catch it here —
  `spec_scenarios = stories` — is a story about the folder, and a consumer's journey has no reason to
  carry it.
- **Not in the code because** — nothing marks which files are the product and which are this
  repository's instance, and nothing outside the folder says the folder exists. The difference is a
  decision someone made, and it is not in a file.
- **Cited by** — the install section in the repository `README.md`, and the decision row that names
  the three deletions.
- **Check** — in a consumer, `ls walkthrough/specs/*.feature | wc -l` is 1,
  `grep -c '^### US-' walkthrough/journey.md` matches that spec's scenario count, and
  `grep -c 'walkthrough/journey.md' AGENTS.md` is 1. Two feature files, a story count that only makes
  sense for another product, or a zero, means the install is half done.

## F5 — A fresh consumer's suite is undefined, and that list is the deliverable

- **Saw** (2026-11-24, `small-talk-agents`) — `npx cucumber-js --dry-run` collects 5 scenarios and
  20 steps, all 20 undefined; cucumber prints the snippet for each. Nothing in the folder had to move
  and the config was one `paths` line.
- **Means** — the install proves *collection*, not execution. "A suite that runs" is the consumer's
  own work, done beside their code; what the folder hands over at install time is the shape and the
  list of steps that do not exist.
- **Cost if unknown** — a reader expecting green after install reads the undefined report as a broken
  install, and starts repairing the folder instead of writing the product.
- **Not in the code because** — no file states what a fresh install should look like. The repository
  README says it now, in one sentence, and that sentence is the only place it is written down.
- **Cited by** — the install section in the repository `README.md`, and P3.2 in the progress file.
- **Check** — `npx cucumber-js --dry-run | grep 'steps ('` reports the same undefined count as
  `npm run spec`; a zero means the consumer has written its steps, which is the next card, not this one.

## Receipts

| What | Command | Output | Date |
| --- | --- | --- | --- |
| Baseline, files under the folder | `find walkthrough -type f \| wc -l` | `0` | 2026-11-23 |
| Baseline, cards in `doing/` | `ls -d flow-trail/doing/*/ \| wc -l` | `0` | 2026-11-23 |
| Which skills hide from the model | `sed -n '/skillOverrides/,+4p' ~/.workbuddy-ai/settings.json` | two entries, both `user-invocable-only` | 2026-11-24 |
| How `flow-trail` is installed | `ls -la ~/.agents/skills/ ~/.flow-trail` | one link into a checkout; `~/.flow-trail` at `0.7.1` | 2026-11-24 |
| Stories the journey declares | `grep -c '^### US-' walkthrough/journey.md` | `7` | 2026-11-24 |
| Scenarios the runner collects | `npx cucumber-js --dry-run` | `6 scenarios`, `0 undefined` | 2026-11-24 |
| What a run costs | `npm run spec` | `5 passed, 1 failed`, `0.046s` | 2026-11-24 |
| Stories nobody can compile | `grep -c '^@refuse' walkthrough/journey.md` | `1` | 2026-11-24 |
| What the copy brings | `find walkthrough -type f \| wc -l` in the consumer, before deletions | `7` — 4 product, 3 instance | 2026-11-24 |
| What a fresh consumer's run says | `npx cucumber-js --dry-run` in `small-talk-agents` | `5 scenarios`, `20 steps (20 undefined)` | 2026-11-24 |
| One changed `@then`, one compile | `diff` compile 1 against compile 3 | `2` lines, one scenario, no other story moved | 2026-11-24 |
| What the first real compile costs | `diff` hand-written spec against the emitted one | `15` comment lines gone, `0` scenario lines changed | 2026-11-24 |
