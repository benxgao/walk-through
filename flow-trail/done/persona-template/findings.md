# Findings: persona-template

## F1 — A consumer persona is a one-page product-context record

- **Saw** — An existing consumer persona page uses a title, one-line model, one primary persona,
  several secondary personas, `Not our persona`, and `Out of scope for this persona`.
- **Means** — the reusable contract is a Markdown shape, not a database schema. Product usage is already
  expressed in the role paragraphs and bullets: setup, invitation, membership, branch access, and
  operator actions.
- **Cost if unknown** — a new project invents a larger persona form or puts the persona in a second
  product-document tree, so the agent and the owner have two competing homes.
- **Cited by** — card contract items 1–3.

## F2 — The consumer's record home is `walkthrough/`

- **Saw** — ADR-002 and ADR-003 say `templates/` is the only copy received by a consumer, and
  `scripts/install.sh` is the one flow that writes into a project.
- **Means** — `persona.md` must be a template under `templates/`, copied into `walkthrough/`, and named in
  the startup page and skill route.
- **Cost if unknown** — the template exists but sessions still create a second persona page, which is
  exactly the duplicate home the walkthrough rules avoid for the journey.
- **Cited by** — card contract items 4–5.

## F3 — A new template is automatically installed, but rules must name it

- **Saw** — `scripts/install.sh` reads every file under `templates/` and copies missing files. The current
  startup table, install docs, and skill prose still enumerate only the journey pages.
- **Means** — adding `templates/persona.md` is enough for the file copy, but not enough for an agent to
  choose it. The load table, skill route, README and install docs must state the new purpose and path.
- **Cost if unknown** — a fresh install receives an unexplained blank page, while existing skill behavior
  still points to an arbitrary external persona page.
- **Cited by** — implementation checklist and release notes.

## F4 — Existing consumer persona files must not be migrated automatically

- **Saw** — the installer is intentionally add-only: an existing file is kept, and the upgrade section
  says consumer wording is never touched.
- **Means** — the new release adds `walkthrough/persona.md` to projects that do not have it, but does not
  move or delete an existing consumer persona page.
- **Cost if unknown** — an upgrade could destroy a project's own persona source or create an unwanted
  migration outside the install contract.
- **Cited by** — card residual and `scripts/install.sh` behavior.
