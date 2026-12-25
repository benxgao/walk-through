# Card: a reusable delivery roadmap page in the walkthrough folder

A consumer product already has a compact delivery roadmap format: stages `MVP`, `Next` and `Later`,
then `Deferred`; one heading per repository under each stage; one checkbox per feature with the
technology it uses. A walkthrough consumer should receive that format in the predefined
`walkthrough/roadmap.md` page, beside `walkthrough/persona.md`, not be told to keep it only in a
project document tree.

The change is a template and a rule, not a new roadmap data model. It keeps the compact shape readable
and lets a later journey or persona cite the roadmap page as the delivery plan.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

Prepared 2026-12-25 for `v0.11.0`; the working tree is ready to commit, tag and publish at
https://github.com/benxgao/walk-through/releases/tag/v0.11.0. The files are in place and the local checks
pass; publishing is the owner's step.

- Fresh install created `walkthrough/roadmap.md` and `walkthrough/rules/roadmap.md` and no `.DS_Store`.
- A second install kept both files and wrote nothing new.
- The repository lint reported `45 needs · 32 shipped · 2 planned · 0 error, 0 warning`.
- A fresh install's lint reported `0 error, 0 warning`; removing `roadmap.md` or `rules/roadmap.md` from
  it produced the expected warning for each.
- The installed `roadmap.md` and `rules/roadmap.md` matched `templates/` byte-for-byte; the repository's
  own `walkthrough/roadmap.md` is its filled-in roadmap, as intended.

## Contract

1. **Every install receives `walkthrough/roadmap.md`.** It is copied from `templates/roadmap.md`, just
   like the other record pages.
2. **The roadmap keeps the compact shape.** The template uses `## Stage` for `MVP`, `Next`, `Later`,
   then `## Repo — <repository name>`, then a checkbox list `- [ ] **Feature or item** — the technology
   it uses`, and `## Deferred`; it does not introduce IDs, metadata, dates, estimates or owners.
3. **Each stage means one thing.** `MVP` proves the parts fit together and stops at one call per hop;
   `Next` items carry a `trigger:`; `Later` items carry an `evidence:`; `Deferred` items carry a reason.
4. **The skill names the new home.** When a person asks for a roadmap, the agent reads the installed
   `walkthrough/roadmap.md` template and writes to that predefined page.
5. **The template is the only authority.** The repository's own `walkthrough/roadmap.md` is copied from
   `templates/roadmap.md`; the install list and docs name the same path.

## Decisions

| Decision | Why | Rejected alternative |
| --- | --- | --- |
| Add `walkthrough/roadmap.md` as a copied template | Roadmap is delivery context and should travel with the walkthrough record, as a peer of persona | Keep roadmap only in a separate product-document tree |
| Keep the compact Markdown shape | It is short, readable, and names technology on every line | Introduce a new status or metadata schema |
| Keep `Timeline.md` generated | The timeline answers where each journey need stands; the roadmap answers which repository builds what | Replace `Timeline.md` with the hand-written roadmap |

## Lessons

- Adding a page under `templates/` is enough for the installer to copy it, but the startup table and
  skill route must name the page or a session will keep writing the old document path.
- Roadmap wording is consumer-owned after the copy lands, so lint checks the presence of the page and
  the rule-page copy, not byte equality for `roadmap.md` itself.
- A template file named `.DS_Store` on macOS was being copied by the installer; the installer now skips
  dotfiles of that name.

## Residual

- Existing consumer roadmap pages will not be migrated or overwritten.
- Existing consumer copies gain the new file on upgrade because the installer is add-only; their agent
  instructions may need the new rule page copied manually if they keep an older `walkthrough/AGENTS.md`.

## Where the proof lives

| Question | Where |
| --- | --- |
| What format lands in a consumer? | `templates/roadmap.md` |
| When should the agent read it? | `SKILL.md` and `templates/AGENTS.md` |
| Does a fresh install copy it? | `scripts/install.sh --dry-run` and `scripts/install.sh` |
| Does the repository copy match the template? | `walkthrough/roadmap.md` and `cmp` |
| What release contains it? | `.claude-plugin/plugin.json`, `CHANGELOG.md`, release tag |
