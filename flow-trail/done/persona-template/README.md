# Card: a reusable persona page in the walkthrough folder

A consumer product already has a compact persona format: one product model, one primary persona,
secondary personas, product usage expressed as clear bullets, and explicit exclusions. A walkthrough
consumer should receive that format in `walkthrough/persona.md`, not be told to create a second product
record under `docs/product/`.

The change is a template and a rule, not a new persona data model. It keeps the compact shape readable
and lets a later journey cite the persona page as its product context.

Detail behind these conclusions: [`findings.md`](./findings.md).

## Outcome

Published 2026-12-24 as `v0.9.0` at
https://github.com/benxgao/walk-through/releases/tag/v0.9.0.

- Fresh install created `walkthrough/persona.md` and `walkthrough/rules/persona.md`.
- A second install kept both files and wrote nothing new.
- The repository lint reported `43 needs · 30 shipped · 2 planned · 0 error, 0 warning`.
- The persona template and its local copy matched byte-for-byte.


## Contract

1. **Every install receives `walkthrough/persona.md`.** It is copied from `templates/persona.md`, just
   like the other record pages.
2. **The persona keeps the compact shape.** The template uses `Model in one line`, `Primary persona`,
   `Secondary persona`, `Not our persona`, and `Out of scope for this persona`; it does not introduce
   IDs, metadata, event tables, or a second schema.
3. **Usage belongs in the persona prose and bullets.** A persona may say when someone enters the
   product, what they do, what they need, and what they do not want, while detailed product journeys
   remain in `journey.md`.
4. **The skill names the new home.** When a person asks for a persona, the agent reads the installed
   `walkthrough/persona.md` template and writes there rather than creating `docs/product/persona.md`.
5. **The template is the only authority.** The repository's own `walkthrough/persona.md` is copied from
   `templates/persona.md`; the install list and docs name the same path.

## Decisions

| Decision | Why | Rejected alternative |
| --- | --- | --- |
| Add `walkthrough/persona.md` as a copied template | Persona is product context and should travel with the walkthrough record | Keep persona only under `docs/product/` |
| Keep the compact Markdown shape | It is short, readable, and already carries product usage through its bullets | Introduce a new event schema or metadata model |
| Keep detail in `journey.md` | Persona explains the audience and typical use; journey records observable needs and outcomes | Put full user journeys into persona.md |

## Lessons

- Adding a page under `templates/` is enough for the installer to copy it, but the startup table and
  skill route must name the page or a session will keep writing the old document path.
- Persona wording is consumer-owned after the copy lands, so lint checks the presence of the page and
  the rule-page copy, not byte equality for `persona.md` itself.
- The compact shape carries product usage without a new event schema: use the existing role
  prose and bullets for when people enter, what they do, what they need, and what they do not want.


## Residual

- Consumer projects that already keep `docs/product/persona.md` will not be migrated or overwritten.
- Existing consumer copies gain the new file on upgrade because the installer is add-only; their agent
  instructions may need the new rule page copied manually if they keep an older `walkthrough/AGENTS.md`.

## Where the proof lives

| Question | Where |
| --- | --- |
| What format lands in a consumer? | `templates/persona.md` |
| When should the agent read it? | `SKILL.md` and `templates/AGENTS.md` |
| Does a fresh install copy it? | `scripts/install.sh --dry-run` and `scripts/install.sh` |
| Does the repository copy match the template? | `walkthrough/persona.md` and `cmp` |
| What release contains it? | `.claude-plugin/plugin.json`, `CHANGELOG.md`, release tag |
