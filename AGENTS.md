## Work tracking

Work larger than one commit is tracked in `flow-trail/` as a board: `backlog/`, `doing/`, `done/`.
Read `flow-trail/README.md` first.
Resume a card from `flow-trail/doing/<card>/progress.md`.
Deciding not to track a change is also a decision: one line in `flow-trail/skips.md`.

## Product direction

The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is still
undecided. Read `walkthrough/AGENTS.md` before adding a need, and after a change a person can see,
update the need it touches; change the journey rather than a summary of it. Discovery needs no
runtime: `@then` may be words, and a need may stay incomplete.

## This repository

This is the home of `walkthrough`, and the repository root **is** the skill: `SKILL.md` here is what
`~/.agents/skills/walkthrough` points at.

- `templates/` is the only copy of what a consumer receives. `walkthrough/` is this repository's own
  instance of it, plus its journey, and `scripts/walkthrough-lint.sh` warns when the two disagree.
- `scripts/install.sh` does the install: link the skill, append the pointer, ignore `.agents/skills/`,
  copy the record. `scripts/bootstrap.sh` is the pasteable version that fetches the newest tag first.
- There is no package, no build and no test runner. Do not add one; `walkthrough-lint.sh` is the whole
  check, and it is `bash`.

```bash
bash scripts/install.sh --dry-run .          # the plan, written nowhere
bash scripts/walkthrough-lint.sh walkthrough # 0 error, 0 warning
```

<!-- sddio:begin -->
This project uses sddio: the repository keeps what the code cannot say.
Run `npx sddio start` before changing code — it prints the entries that constrain this work.
Read only what it names. No command? Read `.sddio/context/instructions.md` instead.
<!-- sddio:end -->

## Public repository boundary

This repository is public. Do not copy private consumer names, paths, domains, transcripts, or
requirements into its docs, examples, cards, or product record. Use generic descriptions or public
project links instead.
