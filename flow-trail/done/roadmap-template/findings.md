# Findings: roadmap-template

## F1 — A consumer delivery roadmap is a one-page plan by stage and repository

- **Saw** — A consumer product roadmap uses a title, `MVP`, `Next` and `Later` stages, one heading per
  repository under each stage, one checkbox per feature with the technology it uses, and `Deferred`.
- **Means** — the reusable contract is a Markdown shape, not a project schedule. Each line names the
  technology, and each `Next`, `Later` and `Deferred` line names its trigger, evidence or reason.
- **Cost if unknown** — a new project invents a task board or a dated plan, and the roadmap drifts from
  the journey and persona.
- **Cited by** — card contract items 1–3.

## F2 — The consumer's record home is `walkthrough/`

- **Saw** — ADR-002 and ADR-003 say `templates/` is the only copy received by a consumer, and
  `scripts/install.sh` is the one flow that writes into a project.
- **Means** — `roadmap.md` must be a template under `templates/`, copied into `walkthrough/`, and named
  in the startup page and skill route, as a peer of `persona.md`.
- **Cost if unknown** — the template exists but sessions still create a second roadmap page, which is
  exactly the duplicate home the walkthrough rules avoid for the journey and persona.
- **Cited by** — card contract items 4–5.

## F3 — A new template is automatically installed, but rules must name it

- **Saw** — `scripts/install.sh` reads every file under `templates/` and copies missing files. The
  startup table, install docs, and skill prose enumerate the journey, persona and rule pages.
- **Means** — adding `templates/roadmap.md` is enough for the file copy, but not enough for an agent to
  choose it. The load table, skill route, README and install docs must state the new purpose and path.
- **Cost if unknown** — a fresh install receives an unexplained blank page, while existing skill
  behavior points sessions at another document path.
- **Cited by** — card contract items 1, 4, 5.

## F4 — A stray macOS metadata file was being copied as a template

- **Saw** — `scripts/install.sh --dry-run` listed `walkthrough/.DS_Store (would add)` because
  `templates/` contains a `.DS_Store` ignored by git.
- **Means** — the template walk skips `.DS_Store` so a fresh install receives only Markdown pages.
- **Cost if unknown** — every consumer install carries a binary macOS metadata file in its record.
- **Cited by** — card outcome.
