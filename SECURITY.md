# Security

## What runs here

Three `bash` scripts and a set of Markdown files. There is no service, no network call during normal
use, no credential, and no dependency to install.

- `scripts/install.sh` writes symlinks into `~/.*/skills`, appends to `AGENTS.md`, appends one line to
  `.gitignore`, and copies `templates/` into `walkthrough/`. It does not remove a folder unless
  `--relink` is given, and then only when the folder's `SKILL.md` names this skill.
- `scripts/bootstrap.sh` runs `git ls-remote` and `git clone` against
  `https://github.com/benxgao/walk-through`, then the installer above. It is the only script that
  touches the network, and it writes only to `~/.walkthrough` and the paths listed above.
- `scripts/walkthrough-lint.sh` reads files and prints. It writes nothing.

The attack surface is therefore the two scripts and the checkout they fetch. There is no runner and no
step definition to execute.

## Supported versions

| Version | Supported |
| --- | --- |
| `0.4.x` | yes — the current install |
| `0.3.x` and earlier | no — the npm package was removed in 0.4.0 and was never published |

## Reporting

Report privately, not in an issue: use GitHub's [private vulnerability
reporting](https://github.com/benxgao/walk-through/security/advisories/new), or email
<hi@benxgao.com> if that is unavailable.

- What to include: the version or commit, what you ran, and what happened instead.
- Expect a first reply within a week. This is a one-person project with no on-call.
- If the report is about a script, say which one and paste the output.
