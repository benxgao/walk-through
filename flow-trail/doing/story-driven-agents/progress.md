---
card: story-driven-agents
status: open
phases:
  - { id: P1, name: "Inspect current recording gaps", code: "[x]", verified: "[x]" }
  - { id: P2, name: "Align the consumer record", code: "[x]", verified: "[x]" }
  - { id: P3, name: "Guide agents to record functions", code: "[x]", verified: "[ ]" }
  - { id: P4, name: "Demonstrate and review the record", code: "[x]", verified: "[x]" }
  - { id: CL, name: "Close", code: "[ ]", verified: "[ ]" }
next: "Review with the owner — close on this evidence, or keep the card open for a consumer pilot"
---

# Progress: story-driven agents

This card was rescoped on 2026-11-30. Product-function recording comes first; the earlier
story-to-implementation pilot and autonomous sub-agent optimizations are deferred. The folder name
stays unchanged so existing references remain valid.

## Baseline

The first two rows were measured before the card was created. The rescope row was measured after
updating the journey and before changing this card. The new stories describe desired behavior, not
proof that the recorder works.

| Metric | Before | Command | Output |
| --- | --- | --- | --- |
| Original journey structure | 13 needs, 7 shipped, 7 open | `bash scripts/walkthrough-lint.sh walkthrough` | `needs 13 · shipped 7 · planned 0 · open 7 · sources 7 · todo 6 · refused 1 · decisions 4`; `0 error, 1 warning` |
| Original working tree | journey and skip entry already modified | `git status --short` | ` M flow-trail/skips.md`; ` M walkthrough/journey.md` |
| Rescoped journey structure | 17 needs, 7 shipped, 4 planned, 10 open | `bash scripts/walkthrough-lint.sh walkthrough` | `needs 17 · shipped 7 · planned 4 · open 10 · sources 11 · todo 7 · refused 1 · decisions 4`; `0 error, 1 warning` because US-14–US-17 were not yet named in this card |
| Real fresh-session continuation pilot | No receipt found in the closed card; not measured by a command | `flow-trail/done/walkthrough/README.md` § Residual | `no first journey in a foreign repository has been read by a fresh session yet` — quoted from the card |

## Phases

One phase touches one layer. Changes to another project, a website, a corpus, a deployment or a cloud
account require the owner's agreement. Do not invent an implementation or make a pilot a release gate
before its scope is understood.

### P1 — Inspect current recording gaps

**Goal**: Compare a bounded sample of this product's actual functions and stated future needs with the current recording guidance.

**Files**: `findings.md` — evidence and gaps; `progress.md` — progress and the selected scope. Use `SKILL.md`, `templates/`, `walkthrough/journey.md`, `scripts/` and existing decisions as source material.

**Verify**: Record the selected functions, sources and inspection limits. For each sample, say whether
availability was actually observed, inferred from code or documentation, or still unknown. Show at
least one future desire separately and identify any mismatch with the current journey or guidance.

**Checklist**:

- [x] **1.1 — Inspect current behavior**: Sample install, discovery/review and shipped/planned reporting without assuming a code path is available to a user.
- [x] **1.2 — Inspect future behavior**: Compare the owner's recorder direction with existing future stories without presenting them as shipped.
- [x] **1.3 — Identify guidance conflicts**: Examine the current admission test's ban on code restatement and the discovery-only skill description; distinguish a product-function description from an implementation listing.

### P2 — Align the consumer record

**Goal**: Adjust the product record and consumer guidance only as needed to hold actual and desired functions honestly.

**Files**: `walkthrough/journey.md`, `templates/AGENTS.md`, `templates/rules/journey.md`, `templates/journey.md` and matching local copies, as justified by P1.

**Verify**: Run `bash scripts/walkthrough-lint.sh walkthrough`; review a sampled current function, a
future desire and an unverified claim against their sources. Confirm incomplete qualitative needs
remain valid and template drift is reported, not silently accepted.

**Checklist**:

- [x] **2.1 — Preserve status and context**: Record confirmed current behavior separately from desired and unverified behavior, using existing markers where they suffice.
- [x] **2.2 — Change only necessary guidance**: Keep `templates/` authoritative and synchronize affected local copies; avoid a parallel product inventory or mandatory new fields.

### P3 — Guide agents to record functions

**Goal**: Update agent-facing guidance for discovering and maintaining product functions from available evidence.

**Files**: `SKILL.md` (modify as justified by P1 and P2); `findings.md` for durable observations.

**Verify**: Review the revised guidance against the sampled evidence, including code that exists but
may not be available to a person; run `bash scripts/walkthrough-lint.sh walkthrough` and record the
actual output. A clean lint alone does not prove agent behavior.

**Checklist**:

- [x] **3.1 — Describe a bounded inspection**: Prefer available evidence and preserve sources, uncertainty and limitations rather than promising exhaustive coverage.
- [x] **3.2 — Keep the record current**: Describe how to update changed or removed functions and future wishes without turning guesses into facts.
- [x] **3.3 — Leave implementation automation aside**: Do not introduce a sub-agent workflow, execution engine or handoff for this milestone.

### P4 — Demonstrate and review the record

**Goal**: Exercise the recorder against a bounded real product and check whether another session can understand the result.

**Files**: `findings.md` — evidence, selected scope and outcomes; `walkthrough/journey.md` — product status only if evidence supports it. An external project's files are chosen with the owner.

**Verify**: Compare the recorded functions against a documented sample of product sources, including
one known current behavior, one future desire and one uncertain or conflicting claim. If possible,
observe a fresh session reading the record. Note missed functions and inspection limits rather than
claiming full coverage; report any unperformed part.

**Checklist**:

- [x] **4.1 — Demonstrate**: Use this repository or an agreed project and preserve evidence for each sampled outcome.
- [x] **4.2 — Review maintenance**: Exercise a change to the record from new information and report what remains uncertain.
- [x] **4.3 — Record residuals**: Leave sub-agent autonomy, execution permission and other deferred questions open unless separately addressed.

### CL — Close

- [ ] Durable evidence moved to `findings.md`
- [ ] `## Outcome` carries Before, After and Command where meaningful; manual evidence is identified as such
- [ ] Every decision has a `## Decisions` row with its rejected alternative
- [ ] `## Residual` written; "nothing" is valid, silence is not
- [ ] Every earlier card this work used has a `usage.md` row with a resolving reference; "none" is valid
- [ ] `git rm flow-trail/doing/story-driven-agents/progress.md`
- [ ] `git mv flow-trail/doing/story-driven-agents flow-trail/done/story-driven-agents`

## Session notes

Append-only, newest last. One entry when work stops.

### 2026-11-30 16:45 — Card opened

- Did: Created a ticket for US-9–US-13; the journey and skip entry were already changed in the previous session.
- Verified by: Baseline commands above; after the card was written, flow-trail and walkthrough lints both reported `0 error, 0 warning`. No implementation pilot yet.
- Used: Read `done/walkthrough` and `done/walkthrough-trigger`; no finding applied to an implementation yet.
- Tried and dropped: No `answers/` directory or mandatory readiness gate; the owner can update the story itself and the start boundary is undecided.
- Next: Choose an agreed real pilot project and observe the existing behavior.
- Blocked on: Pilot project and permission to change it, if outside this repository.

### 2026-11-30 16:51 — Recorder-first rescope

- Did: Added US-14–US-17 to the journey and rescoped the existing card around current and desired product functions. Preserved earlier US-9–US-13 as future possibilities.
- Verified by: Rescope baseline above; after the card named US-14–US-17, walkthrough and flow-trail lints both reported `0 error, 0 warning`. No recorder implementation or demonstration yet.
- Used: Current `walkthrough/AGENTS.md`, rules and `SKILL.md` to identify guidance that must be reviewed; no previous finding applied to implementation.
- Tried and dropped: Put the story-to-implementation pilot and sub-agent work aside for now; did not refuse them.
- Next: Compare this product's observable functions with its record and guidance.
- Blocked on: None for the initial inspection; ask before changing any external project.

### 2026-11-30 16:55 — P1 to P4 executed in this repository

- Did: Inspected the product's own functions and found 0.5.0 shipped with no need recording it (F1).
  Recorded it as US-18–US-22 in a new journey moment, verified against `install.sh --dry-run .` and
  `grep`. Changed the admission test to admit a described behavior with a source (F2), added a fifth
  route `record` to `walkthrough/AGENTS.md` and `templates/AGENTS.md`, added
  `rules/journey.md` § Recording what already exists to both copies, added `## record` to `SKILL.md`,
  and corrected the trigger, the verb count, two `Use it` rows and one `What it will not do` bullet
  in `README.md` (F3).
- Verified by: `bash scripts/walkthrough-lint.sh walkthrough` → `needs 22 · shipped 12 · planned 4 ·
  open 10 · sources 16 · todo 7 · refused 1 · decisions 4`, `0 error, 0 warning`;
  `flow-trail-lint.sh` `0 error, 0 warning`; `install.sh --dry-run .` printed `pointer AGENTS.md
  (already there)`, `kept` for three record files, `seek flow-trail/ found (edge already declared, no
  second row)` and `walkthrough 0.5.0`; `grep -c 'walkthrough/journey.md' AGENTS.md` → `1`;
  `grep -o '@ship [0-9.]*' | sort | uniq -c` → `8 @ship 0.4.0`, `4 @ship 0.5.0`.
- Used: `done/walkthrough` F9 (discovery-only scope was the thing being extended, not ignored) and its
  § Lessons (a clean lint is not proof of behavior).
- Tried and dropped: Adding a separate `answers/` directory or a `ready.md` gate; the existing story
  absorbs both. A `record` subcommand was not built — the route is prose an agent follows, and a
  command would reintroduce the runtime 0.4.0 removed.
- Next: P4.3 — decide what stays residual, then either close or open a card for consumer-copy and
  fresh-session evidence.
- Blocked on: A session that starts from the phrase "record what this actually does" has not been
  observed; P3 stays `[x]` written, `[ ]` verified.

### 2026-11-30 17:02 — P4.3 residuals settled

- Did: Left four residuals rather than claiming completion: the new route has not fired from its own
  trigger phrases, no consumer copy was upgraded, a fresh session has not read the new moment, and the
  recorder has only been exercised on this repository.
- Verified by: The two lint commands above, unchanged since the checklists were ticked.
- Used: none.
- Tried and dropped: Closing the card now. The card's own Contract item 2 says a capability is shipped
  only when observed with evidence, and one route firing is not enough to call the recorder finished.
- Next: Review with the owner whether to close on this evidence or keep the card open for a consumer
  pilot.
- Blocked on: Owner's call between closing now and piloting the route in another repository.
