# Card: record current and desired product functions

The first priority is for walkthrough to be a product-function recorder: capture as much as can be
established about what a product actually does and what the owner wants it to do later. This card is
rescoped in place; story-to-implementation and autonomous sub-agent work are deferred, not refused.

Product needs: [`walkthrough/journey.md`](../../../walkthrough/journey.md) US-14, US-15, US-16 and
US-17. The first recording pass added US-18, US-19, US-20, US-21 and US-22 for functions 0.5.0 shipped
with nothing in the record saying so (F1). Earlier ideas remain at US-9, US-10, US-11, US-12 and US-13.
Detail behind the conclusions: [`findings.md`](./findings.md).

## Outcome

A bounded pass over this repository found five functions in use that the record did not contain, four
of them from 0.5.0. They are now needs with sources, the admission test admits a described behavior,
and a `record` route exists for the next pass. Coverage is not claimed: one repository was inspected.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Needs recording 0.5.0 behavior | 0 of 7 shipped needs | 4 (`@ship 0.5.0`) | `grep -o '@ship [0-9.]*' walkthrough/journey.md \| sort \| uniq -c` | `test "$(grep -c '@ship 0.5.0' walkthrough/journey.md)" -ge 4` |
| Recorded needs | 17, 0.5.0 unrecorded | 22 at close; 41 today | `grep -c '^### US-' walkthrough/journey.md` | `test "$(grep -c '^### US-' walkthrough/journey.md)" -ge 22` |
| Journey structural check | 0 error, 1 warning before the new needs were named | 0 error, 0 warning | `bash scripts/walkthrough-lint.sh walkthrough` | `bash scripts/walkthrough-lint.sh walkthrough \| grep -q '0 error, 0 warning'` |
| Routes that can start a recording pass | 0 of 5 | 1 (`record`) | `grep -c 'record what this actually does today' walkthrough/AGENTS.md` | `test "$(grep -c 'record what this actually does today' walkthrough/AGENTS.md)" -eq 1` |
| Install still idempotent | second run writes nothing | unchanged | `bash scripts/install.sh --dry-run .` | `bash scripts/install.sh --dry-run . \| grep -q 'already there'` |

`verify-outcome.sh --run` reported `18 rows: 18 ok, 0 loose, 0 planned, 0 drifted, 0 command failures`
after the two closed cards were repaired. It is not a row above, on purpose: a row whose command runs
the checker makes the checker re-enter itself, which the first version of this table did.

## Contract

1. **Describe product behavior, not an implementation listing.** Record what a person can actually do;
   source it to code, tests, documents or observation as appropriate, without equating code existence
   with an available feature.
2. **Keep statuses honest.** Separate confirmed current behavior, future wishes and unverified or
   conflicting claims. Never claim that a partial inspection found every function.
3. **Keep future needs lightweight.** Incomplete and qualitative descriptions are valid; recording a
   desire does not require a schedule, executable test or approval gate.
4. **Keep the record useful as things change.** Preserve relevant sources and context when a function
   is added, changed, removed or remains uncertain.
5. **Keep the core lightweight.** Do not assume a package, runner, workflow engine, mandatory
   integration, extra metadata or a second authoritative product inventory.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| Prioritize the product-function recorder | The 2026-11-30 product direction is to first record actual and desired functions | Continue the prior story-to-implementation pilot as the immediate objective | `walkthrough/journey.md` US-14–US-17 |
| Preserve earlier agent-execution goals as deferred | The product direction set earlier optimizations aside, not discarded them | Mark autonomous execution refused or represent it as part of this milestone | `walkthrough/journey.md` US-9–US-13 |
| Use evidence and expose uncertainty | Existing code, planned behavior and confirmed availability are not the same thing | Declare every code path shipped or guarantee complete discovery | `walkthrough/journey.md` US-14 and US-16 |
| Work through the existing product record first | A user-facing function can be recorded without creating a parallel source of truth | Require an `answers/` directory, `ready.md` gate or separate inventory before a need is established | `walkthrough/journey.md` US-10 and US-17 |
| Admit a described behavior with a source | A recorder must be able to write what a person can do, or the best-evidenced functions are the ones it skips (F2) | Keep "a restatement of the code is a defect", which loses every verifiable function | `templates/AGENTS.md` § The admission test |
| Add a `record` route instead of widening `discover` | Recording reads the product; discovery reads a half-formed idea. One route with both jobs would ask questions during an inventory | Extend `discover` with an inspection branch, or build a `record` command that reintroduces a runtime | `SKILL.md` § record; `walkthrough/AGENTS.md` § Five routes |
| Pin a closed card's number to its release tag | The journey grows, so `-eq 8` turns red on a healthy card; `git show v0.5.0:…` answers the question the row actually asked | Leave the row counting today's tree | `flow-trail/done/walkthrough-trigger/README.md` § Outcome |

## Lessons

- **A release can ship with nothing recording it** — 0.5.0 added four capabilities, the journey kept
  saying 0.4.0, and no check said so: the lint counts needs, never which releases they cover. Next
  time: run the recording pass against the changelog after every tag, before announcing it.
- **A metric row written as prose reads as a measurement and is not one** — three rows in
  `walkthrough-trigger` exited `2`, `127` and `1` the first time the checker re-ran them. Next time:
  the Command cell holds the command, and its printed output goes in the After cell.
- **A checker cannot measure itself** — the first version of this card's Outcome held
  `verify-outcome.sh --run` as a row, so running the checker ran the checker, and the process died at
  `SIGTERM`. Next time: keep the checker's own result in prose and point at `findings.md`.

## Residual

- **The route has not fired on its own trigger.** `record` is written in `SKILL.md`; no session has
  started from "record what this actually does", so P3 is written (`[x]`) and unverified (`[ ]`).
- **One repository only.** The pass read this product. A consumer copy has not been upgraded, and its
  `walkthrough/` folder may be joined to a board, which changes what "already there" means.
- **A fresh session has not read the new moment.** Whether US-18–US-22 are enough for another session
  to answer "does this product warn me when the record changes silently" is untested.
- **Evidence and availability** — US-14 and US-16 ask what proves a function is available today.
- **Changes and coverage** — US-17 asks how updates are found and reviewed without claiming completeness.
- **Existing non-walkthrough product documents** — US-10 remains open; no migration is assumed.
- **Story-to-implementation and sub-agent autonomy** — US-11–US-13 remain future possibilities, not
  deliverables of this card or demonstrated behavior.
- **External pilot** — not selected; no website, cloud account or other project is to be modified
  without the owner's agreement.

## Where the proof lives

| Question | Where |
| --- | --- |
| What is the product direction? | `walkthrough/journey.md` US-14–US-17, and US-18–US-22 for what shipped |
| What did the recording pass show? | [`findings.md`](./findings.md) F1–F3 |
| Does the record have a valid structure? | `scripts/walkthrough-lint.sh walkthrough` |
| Why did the priority change? | `## Decisions` above |
