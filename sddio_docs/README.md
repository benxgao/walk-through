# sddio docs

| Area                     | SPEC | ADR     | Scope                                                                          |
| ------------------------ | ---- | ------- | ------------------------------------------------------------------------------ |
| The walkthrough product  | —    | ADR-001 | Why `walkthrough/` is a separate layer, what it may read, and what keeps it copyable. |
| Why this repository      | —    | ADR-002 | Why the product's home is its own repository, and why a consumer copies the folder.   |
| Open: the first slice    | —    | —       | DISC-001 — which came first, the journey or the rules it is written in.         |

- No SPEC yet. The folder's contract is in `templates/AGENTS.md`; its structure is reported by
  `scripts/walkthrough-lint.sh`, and a SPEC restating either would be the second copy that drifts.
- The ADRs predate 0.4.0. They still explain why the folder exists and why it lives here; what changed
  is that a consumer now receives `templates/` through `scripts/install.sh` rather than a copied folder.
