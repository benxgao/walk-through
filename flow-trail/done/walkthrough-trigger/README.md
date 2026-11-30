# Card: a trigger that fires without a package, and a record of what ships

A session reads `walkthrough/` only if something asks it to. The ask is a handshake: whichever of
walkthrough and flow-trail is installed second hooks onto the one already there, and neither needs
the other. Recorded, the handshake is a lint rule, one edge and a harness pointer.

The record is not an interrogation. It says what the product does and what it plans — not a second
GrillMe that makes the owner defend every sentence.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

Five phases closed, none pending. Every number below is what the command printed after the work, not
a target.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Needs stating shipped or planned | 0 of 8 | 7 `@ship` at v0.5.0 | `git show v0.5.0:walkthrough/journey.md \| grep -c '^@ship'` | `test "$(git show v0.5.0:walkthrough/journey.md \| grep -c '^@ship')" -eq 7` |
| Installers that seek the partner | 0 of 2 | 2 | `grep -c 'seek_flow_trail' scripts/install.sh` | `test "$(grep -c 'seek_flow_trail' scripts/install.sh)" -eq 2 && test -f scripts/seek-walkthrough.sh` |
| Lint rules reading `journey.md` against HEAD | 0 | 1 | `grep -c 'diff --unified=0 HEAD' scripts/walkthrough-lint.sh` | `test "$(grep -c 'diff --unified=0 HEAD' scripts/walkthrough-lint.sh)" -eq 1` |
| Pointer files the install can write | 3 | 4 | `grep -oE 'AGENTS\.md\|CLAUDE\.md\|GEMINI\.md\|copilot-instructions\.md' scripts/install.sh \| sort -u \| wc -l` | `test "$(grep -oE 'AGENTS\.md\|CLAUDE\.md\|GEMINI\.md\|copilot-instructions\.md' scripts/install.sh \| sort -u \| wc -l \| tr -d ' ')" -eq 4` |
| Packages or hook configs the install adds | 0 | 0 | `git ls-files \| grep -cE 'package(-lock)?\.json\|settings\.json' \|\| true` | `test -z "$(git ls-files \| grep -E 'package(-lock)?\.json\|settings\.json')"` |
| Both lints | — | `0 error, 0 warning` from each | `bash scripts/walkthrough-lint.sh walkthrough && bash ~/.workbuddy-ai/skills/flow-trail/scripts/flow-trail-lint.sh flow-trail` | `bash scripts/walkthrough-lint.sh walkthrough >/dev/null && bash ~/.workbuddy-ai/skills/flow-trail/scripts/flow-trail-lint.sh flow-trail >/dev/null` |

Each row is a command that still runs. Three of them were written as prose — `… → 2, and the mirror
is …` — and exited `2`, `127` and `1` the first time the checker re-ran them, which is finding F4 of
`doing/story-driven-agents`.

The record is now written unobserved: `rules/journey.md` § Unobserved by default is the rule, and the
install's last line tells a session to keep working instead of interviewing.

## Contract

1. **A trigger is a handshake, not a dependency.** `git ls-files | grep -cE 'package(-lock)?\.json'`
   stays `0`, and `scripts/install.sh` writes no `settings.json`.
   *If broken*: the record stops being installable by paste, which is all 0.4.0 bought.
2. **Each side seeks the other, and absence is an answer.** With `flow-trail/` present, the install
   writes the edge and a usage row; without it, it prints that it looked and creates no file naming
   the absent product. Gate: `install.sh --dry-run . | grep -c 'flow-trail'` is `1` with the folder,
   and the line says `looked` without it.
3. **Neither side requires the other.** A repository with only one folder lints `0 error` on the
   folder it has.
4. **The lint rule reports and never rewrites.** `scripts/walkthrough-lint.sh walkthrough` exits `0`
   whatever it finds, and a `nogit` tree skips the rule instead of guessing.
5. **The record states shipped or planned, per need.** 7 needs carry `@ship`, 1 is refused, and
   `## Roadmap` names all 8. A need without either marker lints without error.
6. **Nothing asks the person a question they did not invite.** `rules/journey.md` § Unobserved by
   default; the install's last line says `keep working — needs are recorded as the work happens`.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| The record says what ships and what is planned | A reader after a release needs to know which sentences are true today | A roadmap document beside the journey | this card, P0 |
| The trigger is a handshake between the two installs | Whoever arrives second knows the first exists, so the hook is written where it is read | A configured edge edited by hand | this card, P2 |
| An absent partner is not a waiting state | A missing product is a report line; the other hooks are handled first | A pending-hooks folder for later | `## Contract` item 2 |
| The lint rule comes before any agent-facing gate | It is the only trigger a machine can check | Start with the card wording, where a miss is silent | this card, P1 |
| Native harness hooks stay in a doc | Their syntax differs per CLI and breaks between releases | Write `settings.json` from `install.sh` | `docs/install.md` |
| A declared edge, not an invocation | sddio's own rule keeps the two layers separable | A subcommand that flow-trail calls | `sddio_docs/adr/adr_100.md` |

## Lessons

- **F1 in `done/walkthrough` still holds**: the `description` is the only trigger that works with no
  wiring. Every mechanism here is added on top of it, not instead of it.
- **An install step that edits a section must find it first** (F5, F6). Appending is only safe for
  files the script owns; for a file the project owns, the difference between before and after should
  be the smallest one that can be described — here, two comment characters.
- **A check that cannot fail reads as a check** (F8). The silent-change rule was present and green
  for three wrong reasons before it ever warned. The test that mattered was the failing one.

## Residual

- **The flow-trail side is outside this repository.** P2.2 is written here and lands in that
  checkout, so this card cannot verify it by running anything.
- **No harness has been observed firing on the pointer.** The count is a property of the files, not
  of a session.
- **The silent-change rule needs git.** A tarball checkout gets `nogit` and no answer.
- **No fresh install into an empty repository was run.** Paste behaviour is checked with
  `bootstrap.sh --dry-run`, which prints the plan; it does not clone. Absence was tested on copies that had never
  held a `flow-trail/` folder, not on a repository that has never had one at all.

## Where the proof lives

| Question | Where |
| --- | --- |
| Does a need say whether it ships? | `walkthrough/journey.md`, `## Roadmap`; `templates/rules/journey.md` § the ten markers |
| Does the install find the other product? | `scripts/install.sh`, `seek_flow_trail()`; the mirror is `scripts/seek-walkthrough.sh` |
| Does a second install double the edge? | F6 — the marker is the uncommented line, so it cannot |
| Does the lint rule name a silent change? | `scripts/walkthrough-lint.sh`; F8 records the three times it did not |
| Why no native hook? | `docs/install.md` § Native hooks are optional |
| Why does nothing ask me anything? | `walkthrough/rules/journey.md` § Unobserved by default; `decisions/2026-11-30-unobserved-by-default.md` |

The seven behaviours were each exercised in a throwaway repository under `/tmp` rather than in this
tree, because a paired install here would edit the files this card is describing. What was run, and
what it printed, is in F5 to F8.
