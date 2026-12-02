# sddio docs

| Area                     | SPEC | ADR     | Scope                                                                          |
| ------------------------ | ---- | ------- | ------------------------------------------------------------------------------ |
| The walkthrough product  | —    | ADR-001 | Why `walkthrough/` is a separate layer, what it may read, and what keeps it copyable. |
| Why this repository      | —    | ADR-002 | Why the product's home is its own repository, and why a consumer copies the folder.   |
| Both of the above, today | —    | ADR-003 | Supersedes both: the separation stands, the paths they named are gone since 0.4.0.    |
| What dates a decision    | —    | ADR-004 | Corrects ADR-003's consequence: refusals and the record carry a date since 0.8.0.     |
| Open: the first slice    | —    | —       | DISC-001 — which came first, the journey or the rules it is written in.         |

- No SPEC yet. The folder's contract is in `templates/AGENTS.md`; its structure is reported by
  `scripts/walkthrough-lint.sh`, and a SPEC restating either would be the second copy that drifts.
- ADR-001 and ADR-002 are superseded by ADR-003. Their standing decisions still bind; their paths
  (`specs/`, `tech.md`, `walkthrough/skill/`, the compiled suite) were deleted in 0.4.0.
- Read ADR-003 before trusting a path in either of the first two entries.
- The cursor has processed nothing since this tree was created: `lastProcessedCommit` is `null`.
  Treat every entry here as older than the three releases that have shipped since.

