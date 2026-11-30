# Card: walkthrough — product requirements discovery for agents

Product intent died with each session: what the owner meant, why a need mattered, which directions
lost, and what remained undecided. Ben's latest clarification on 2026-11-30 narrows the product to
helping agents discover and understand product requirements. Testing, implementation planning and
delivery are not additional product jobs. BDD and flow-trail remain possible future consumers only.
The plan below follows that scope; it does not describe implemented capabilities.

The card moved from `small-talk-agents` on 2026-11-24. The product lives in `walk-through`; the former
repository is a consumer. The earlier Outcome, Contract, Decisions, Lessons and Residual sections
record the 0.2.0 design and its historical experiments, not acceptance gates for the new direction.

Detail behind these conclusions: [`findings.md`](./findings.md), especially F9. F8 retains the earlier
brief and technical observations; its broader delivery/test roadmap is superseded by this plan.

## Requirements-first direction — 2026-11-30

### Position and boundaries

**Help agents discover what a product needs to do, why it matters, and what is still unknown.**

- User: a product owner working with agents, including projects with no chosen stack.
- Job: ask useful questions, clarify intent, retain reasons and boundaries, and preserve enough
  context for another agent to continue the discussion without the original chat.
- Core: plain Markdown plus an agent skill. Reading, interviewing, recording and reviewing require
  no npm, Node, Python, BDD syntax, testing environment, or workflow tool.
- Main output: an evolving product journey, with confirmed needs, assumptions and open questions.
  It is a product record, not a task plan, test specification or delivery checklist.
- Out of scope: implementation planning, task tracking, test generation/execution and delivery
  management. Do not add a second workflow, a universal test language or automatic source generation.
- An installer or CLI may remain a convenience; it must not be the entry condition for discovery.

### The conversation is the first feature

Use an interview loop, not a mandatory form or a request to write valid Gherkin:

1. Establish who is using the product, what problem they have, and what success would change.
2. Walk through one concrete attempt: entry, action, expected response, and next action.
3. Probe only relevant gaps: first use, failure, cancellation, return, permissions, data loss,
   external services, and constraints such as privacy or accessibility.
4. Separate the owner's statements, existing evidence, and the agent's proposed assumptions.
   Ask about contradictions; never silently choose one answer or invent a quota or behavior.
5. Save a small draft while talking. Review the changed requirements and unanswered questions,
   rather than asking the owner to approve an entire document after every answer.
6. Review what is understood, correct it with the owner, and record what to ask next. Unanswered
   questions do not prevent saving a useful draft or continuing in a later session.

The checklist is a questioning aid, not a requirement to create a story for every category.
An agent may interpret narrative and suggest product behavior; a suggestion is not an agreed
requirement until reviewed. Do not turn discovery into implementation planning.

### Minimal product record

Keep `journey.md` as the entry and source of intent; keep the existing rules, skill and decisions.
Put the product purpose, people, current scope, non-goals and shared constraints in a short preface.
Split journeys by person or scenario only when needed; qualify story references by file plus ID.
Do not add an overview, backlog, handoff store or mandatory fixed form for the first pilot.

For a story, record only what is known:

- A stable story ID and the person's need, with the reason it matters.
- Relevant starting conditions, actions and expected behavior, in ordinary language.
- Requirement disposition: draft, confirmed, deferred, or refused; refusals retain their reason.
- A short source reference or owner-confirmation note that a later session can understand without
  private chat access; unresolved questions and assumptions remain visible next to the story.
- Concrete usage examples when they help the owner explain a need. Do not require acceptance cases,
  numeric criteria, verification notes or test readiness to record a legitimate requirement.

Keep existing story IDs and readable condition/action/outcome descriptions where useful. Existing
markers may remain compatible with old journeys, but new discovery does not require them. `@then`,
when used, describes an expected outcome rather than an implemented assertion. Settle the smallest
useful status/source convention during the pilot; do not add a marker for every concern.
Do not reinterpret an old `@todo` as a rejected or deferred product need merely because it lacks
executable steps.

Owner confirmation means agreement about product intent, not that anything has been built or tested.
A qualitative need such as 'the first page should not feel overwhelming' stays valid. Ask for an
example if useful; never invent a count of buttons to make the statement look precise.

### Future reuse, not current features

Keep stable story references and explicit conditions, actions and outcomes when known. This leaves
room for future BDD use and for flow-trail to read or invoke the discovery tool if a real need arises.
Neither is a dependency, default action, release gate or promised roadmap phase. No adapters, export
formats, invocation API, handoff command or extra metadata are required now; design them only in
response to a real request. Other tools may consume the record without changing its product purpose.

### Roadmap and release gates

Version labels are proposed milestones, not a release or promised date.

| Phase | Concrete work | Exit evidence |
| --- | --- | --- |
| R1: discovery core, candidate 0.3 | Rewrite this product's journey first; align rules, README, skill and source templates around discover, record, review and answer. Allow incomplete and qualitative needs, preserve reasons/sources/open questions, and provide a core usable without npm. Stop default initialization from adding test files, a manifest or runner config. | The owner can develop a rough idea through conversation and save a useful journey without learning a syntax; a fresh agent can explain its intent, boundaries and uncertainty without a runtime. |
| R2: discovery and continuity pilot, candidate 0.3 | Use one real product discussion, including an unclear need, a disagreement or changed answer, and a qualitative goal. Start a fresh session from the saved record and continue the conversation. Add a second pilot only if a specific gap needs checking. | Review against the owner's statements: no invented commitments, no lost essential intent, explicit uncertainty, and correct answers about purpose, people, scope and exclusions. A later session asks the next useful question rather than restarting the interview. |
| R3: simplify after use | Improve questioning, record shape and entry instructions from pilot feedback. Add small optional consistency checks only if duplicate IDs or broken references repeatedly cause problems. | The record stays lightweight and useful; fewer repeated explanations or corrections, without new mandatory fields or tools. |

R1 and R2 are the minimum useful product. No implementation slice, flow-trail integration or BDD
export is needed to complete them. R3 is driven by observed discovery problems, not a platform roadmap.

### Safe migration from 0.2.0

- Preserve existing journeys, IDs, decisions and consumer-owned files. No destructive cleanup.
- Existing `compile` and `spec` can remain legacy paths during transition; do not expand them or
  advertise them as part of the discovery loop. Core use must work when those commands are absent.
- Remove Cucumber as a prerequisite for discovery; if the convenience CLI remains, isolate legacy
  imports so help/init do not resolve the runner. Do not rewrite a runner or promise a new exporter.
- Change package templates as the source; generate the consumer folder from them. Never maintain
  two independent copies. The two existing skill-template locations also need one authority.
- Check old behavior only where compatibility is promised; existing scenario counts do not prove
  the discovery product is useful. A plan-only update does not change legacy files or runtime.
- Current docs, stories and accepted historical decisions disagree in places. Reconcile those during
  R1 rather than silently treating this planning card as the implemented runtime contract.

### Success and stop conditions

- Essential intent from the reviewed conversation is represented or explicitly unresolved; proposed
  assumptions are distinguishable from owner-confirmed requirements. Check this with the owner.
- A fresh session correctly answers purpose, people, current scope, non-goals and open questions,
  and continues discovery without repeating already settled questions. Record corrections and
  repeated clarification rather than counting pages or scenarios.
- Changed answers update the relevant story and its reason without silently deleting other intent.
- Evaluate after R2. If the owner needs a second requirements document, the record hides uncertainty,
  or agents still need the original chat, improve questioning and simplify the record first.
- Replace the old red-then-green `kill_if`: better requirements discovery and agent understanding
  are sufficient product value. Completed implementation, tests or integrations are not conditions.

## Outcome

**0.4.0 — 2026-11-30.** No runtime. The repository root is the skill, `templates/` is the four files a
project receives, and installing is one pasted line that ends by printing `walkthrough 0.4.0`.

| Metric | Before (0.2.0) | After (0.4.0) | Command | Verify |
| --- | --- | --- | --- | --- |
| Languages a consumer needs | Node + npm | none | `ls package.json` in a fresh install | nothing to install |
| Files an install writes | 10, including a manifest | 5 Markdown + 2 ignore/pointer lines | `find . -path ./.git -prune -o -type f -print \| wc -l` | no `package.json`, no `cucumber.mjs`, no `tests/` |
| Install steps a person types | `npm install -g`, `init`, `skill` | one pasted `bash -c "$(curl …)"` | `scripts/bootstrap.sh --dry-run .` | plan printed, nothing written |
| Second install run | rewrites files | writes nothing | `scripts/install.sh .` twice | no `added` on the second |
| Recorded needs | 7, every one numeric | 8, one qualitative | `grep -c '^### US-' walkthrough/journey.md` | one `@then` in words, one `@todo` |
| Provenance lines | 0 | 2 `@source` | `grep -c '^@source' walkthrough/journey.md` | beside the need they explain |
| Checks | a Node suite | one `bash` script | `scripts/walkthrough-lint.sh walkthrough` | 0 error, 0 warning |
| A copied file that drifts | nothing noticed | a warning | edit a copied `AGENTS.md`, re-lint | `differs from templates/AGENTS.md` |

Earlier, 2026-11-24, after the hand compile: a person reads the journey and knows what the product
will feel like; the stories it carries are already scenarios a runner collects, and the one that is
red is the part nobody has built.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Journey files | 0 | 1 | `ls walkthrough/journey.md \| wc -l` | `= 1` |
| Stories written | 0 | 7 | `grep -c '^### US-' walkthrough/journey.md` | `>= 6` |
| Stories accounted for | n/a | 7 of 7 | `npm run spec` | the `unaccounted = 0` step passes |
| Scenarios the runner collects | 0 | 6 | `npx cucumber-js --dry-run` | 6 scenarios, 0 undefined steps |
| Scenarios that failed before they passed | 0 | 1 red, 0 recovered | `npm run spec` | `5 passed, 1 failed`, naming US-7 |
| Step phrasings a person must learn | n/a | 6 | `sed -n '/^## Step glossary/,/^## What/p' walkthrough/tech.md \| grep -c '^\| \`'` | `<= 10` |
| A consumer collects its suite after installing | n/a | 5 scenarios, 20 undefined steps | `npx cucumber-js --dry-run` in `small-talk-agents` | collected; the undefined list is the worklist |
| Change one `@then`, recompile | n/a | 2 lines, one scenario | `diff` the two specs | no other story moves |



## Contract

What must hold whenever someone reads the folder, not what was intended at the start.

1. **The journey is the source; a `.feature` is output.** Hand-editing a `.feature` is a defect — the
   next compile overwrites it, silently, and the edit was the only record of what someone meant.
2. **Every story is accounted for** — compiled, `@todo`, or `@refuse` with a reason. The report counts
   all three. A story that disappears between compiles is the failure this folder exists to prevent.
3. **IDs are assigned once.** Deleting a story leaves a gap; a number is never reused or renumbered.
   This is what makes a re-compile a diff rather than a rewrite.
4. **`@then` names a count, a comparison, or a string.** Prose is never parsed. If a step definition
   would have to guess, the line is judgement parked in a marker.
5. **Unapproved is `@draft`.** Empty `approved:` still compiles, and iteration never blocks; nothing
   counts the result until someone approves it. A runner that means to gate filters `@draft` out, and
   there is no CI here to do it.
6. **Nothing is written outside the folder.** The runner reads in; the folder writes nowhere. The
   folder is copied into a consumer as-is, and the copy is the install.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| Its own folder and vocabulary, no sddio imports | Neither layer reads the other's files, IDs or words; two `SPEC`-shaped things in one repository make a reader guess which binds | Product types added to `sddio_docs/` | `sddio_docs/adr/adr_100.md` |
| Named `walkthrough`, with a `compile` verb | The old name described a view of something that already exists, which stopped being true once the folder became where the product is written down before it is built. A walkthrough is what a person does through a product, and the word is already used for a demo path — nothing invented | `product-view` (a view of what?), `specs/` (collides with sddio's SPEC), `rehearsal` (implies the scenarios are practice rather than binding) | the folder name, and every entry point |
| `journey.md` is the source; `specs/` is compiled on command | The two drafts before this one each died the same way: a generated file a human reads rots silently, and scenarios forced out of an unconverged discussion are fiction. Now the disposable artifact is the machine's, and the person's "ok" is the gate | Compile during the discussion, or hand-write the features | `walkthrough/rules/journey.md` |
| Both gates are fields in the file — `approved:` and `@refuse` | A gate that lives in someone's memory is the failure being fixed; a field is checkable and survives a different session | Refuse to compile until approved, and keep refusals in prose | `walkthrough/rules/journey.md` |
| Four markers, and prose is never parsed | A model reading the narrative invents scenarios that read exactly like agreed ones | Let the compiler interpret the prose | `walkthrough/rules/journey.md` § Six rules |
| Five stores: journey, rules, tech, specs, decisions | Each has a different writer and a different lifetime. A sixth was proposed twice and both times it was a second spelling of one of these | Keep the earlier eight-store design | `walkthrough/AGENTS.md` admission test |
| The compiler is a skill verb, not a build script | "No build step" survives, and the only thing a person must review is a diff somebody wrote in prose | A `bin/compile.sh` with an ID map and its own tests | `walkthrough/skill/SKILL.md` |
| The specs stay in the folder; the runner is pointed at them by one line | A copy under `tests/` drifts, and a drifted test passes for behaviour nobody agreed to | Copy the features in at handoff | `cucumber.mjs` |
| The entry skill lives inside the folder, symlinked out | Both project skill locations are ignored by this repository's `.gitignore`, so a skill outside the folder dies at extraction and on a fresh clone | A skill under `.agents/skills/`, installed per machine | `walkthrough/skill/SKILL.md` |
| Two doors, one authority — `description` discovers, `/walkthrough` is the manual bypass | A model cannot type a slash command, and a person who remembers the rule is the failure the folder exists to remove | `user-invocable-only`, the mode `flow-trail` runs in | `walkthrough/skill/SKILL.md` |
| The product's home is its own repository; a consumer copies the folder | A card in another repository is a card about that repository, and every path in the folder was escaping into a consumer's tree | Submodule, npm package, or keep the card where it was | `sddio_docs/adr/adr_200.md` |
| The first journey is this product, not the consumer's | P1 asks for one scenario failing for the right reason. A journey about a product nobody has built fails seven times and teaches nothing | Keep the small-talk-agents journey here as the example | the red US-7, and a suite that reads this folder |
| Six step phrasings, and a metric vocabulary behind them | A hand compile is how we learn what a compiler must preserve; six phrasings and twelve metrics were enough for seven stories, and every extra one is a step definition nobody reuses | One step per sentence, in prose | `walkthrough/tech.md` |
| The install is a copy, three deletions and one pointer | The folder holds the product *and* this repository's instance side by side, so the copy carries both; and nothing outside the folder says the folder exists, so one section of the consumer's `AGENTS.md` has to. A `walkthrough-template/` beside it would be a second tree to keep in step, which is the drift this card exists to prevent | A template directory, or a `walkthrough init` command | the install section in the repository `README.md` |

## Lessons

- **A generated file cannot carry its own notes.** The hand compile annotated six places where the
  mapping was not obvious; the compile that replaces it will delete every one of them. P2 has to
  decide where those notes live — in the journey's markers, or in its own rules — and that is a
  decision nobody had to make while a person was writing the file by hand.
- **`@then` wants to be a comparison.** Seven stories produced exactly one line where prose wanted to
  be a check ("the ids never renumber"), and the format forced it into two metrics. Rule 2 is doing
  the work: every invented scenario starts as a sentence that felt obvious.
- **Two stories in one step share a Given**, because the Given is the step's `@state` and not the
  story's. That reads like copy-paste in a `.feature`, and it is the format working.
- **A `@refuse` story is silence in the suite.** It compiles to a `@skip` scenario whose only content
  is a reason, so the suite cannot prove the refusal — only that someone still remembers it.
- **The copy is not the product.** The install brought seven files and only four of them were the
  product; the other three were this repository's journey, its spec and its decision. Nothing in the
  consumer's run notices a stale one. `F4` has the count.
- **A fresh install ends undefined, not green.** Twenty steps in the consumer were undefined on the
  first collection, and that list — not a passing suite — is what the folder hands over.

## Residual

- **`kill_if`** — two weeks of real product work with no scenario that failed before it passed: this
  is documentation with extra steps, and the folder should be deleted rather than grown.
- **The compile verb is the product and it does not exist.** US-7 carries that as a refusal, not a
  red: no step definition can perform a skill, so the second compile is checked by a drill, recorded
  in `walkthrough/decisions/2026-11-24-the-second-compile-is-a-drill.md`. The failure mode to watch
  is hand-editing `specs/` to make a scenario pass, and the Outcome row above still records what P1
  measured while US-7 was red.
- **Every scenario is `@draft`**, so nothing counts yet. The first approved journey is the first time
  this suite is binding, and nobody has run that experiment.
- **Re-compile churn is proved once, by a person.** The drill moved one changed `@then` into two
  lines and left every other story byte-identical. That is a model following a rule, not a program
  enforcing one: three sessions writing the same story still have nothing but this rule between them.
- **A consumer's copy can drift** from this repository, and the compile diff is the only guard.
- **The skill's firing is untested.** Two symlinks exist and `SKILL.md` reads from both; whether the
  `description` starts the skill, and whether `/walkthrough` reaches it, needs a session restart to
  answer. Nothing checks either link.
- **`kill_if` needs a fortnight**, and the clock starts at the first consumer journey. As of today
  the only red-then-green candidate is US-7, and it has not gone green.
- **The consumer's journey is a draft written by the agent** from the format's own example, so
  checklist 3.3 — a person writing one *before* reading the rules — is still unproven. The owner
  overwriting `small-talk-agents/walkthrough/journey.md` is the experiment.

## Where the proof lives

| Question | Where |
| --- | --- |
| What will the product feel like? | `walkthrough/journey.md` |
| How is a journey written and compiled? | `walkthrough/rules/journey.md` |
| What does it do, in a form that runs? | `walkthrough/specs/` |
| What did we already rule out? | `walkthrough/decisions/`, and every `@refuse` story |
| Why is it a separate folder? | `sddio_docs/adr/adr_100.md` |
| Why does it live here? | `sddio_docs/adr/adr_200.md` |
| How does a session get in? | `walkthrough/skill/SKILL.md`, then `walkthrough/AGENTS.md` |
| What collects the suite? | `walkthrough/tech.md`, then `tests/steps/` |
| Did the record drift? | the suite goes red — there is no separate checker |
| What did we actually see? | [`findings.md`](./findings.md) |
