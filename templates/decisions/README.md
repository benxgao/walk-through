# decisions — what was turned down, one row each

A refusal is written twice, and neither copy is allowed to be longer than a line:

- on the need, `@refuse <reason>` and, if something specific would bring it back, `@reopen <condition>`;
- here, one row. The table is the index a person reads instead of walking thirty needs.

| Date | Need | Reason, in one clause | Reopen |
| --- | --- | --- | --- |

- One row per refused need, updated in place. No history: what was tried is a commit, and the
  argument belongs to the card that closed, not to this folder.
- A deleted need is not a refusal. It leaves a gap in the IDs and no row here.
- The reason is the same clause as `@refuse`. Rewording it in one place and not the other is how a
  folder named `decisions` grew to 219 lines of diary.
