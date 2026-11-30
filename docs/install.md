# Install

Three ways in. All of them end with the same four files in `walkthrough/`, and none of them needs npm,
Node or a test framework.

## 1. Let the agent do it

Paste this into your agent, with the repository open:

```text
Install walkthrough in this repository:
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/benxgao/walk-through/HEAD/scripts/bootstrap.sh)"
Show me the output, and the version it prints last.
Do not edit AGENTS.md or .gitignore yourself.
Then ask me what this product should do, one moment at a time.
```

The script reads the newest release tag, puts the checkout in `~/.walkthrough`, then installs from it.
Nothing is written outside `~/.walkthrough`, `walkthrough/`, `AGENTS.md` and one line of `.gitignore`.

```text
  clone    https://github.com/benxgao/walk-through at v0.4.0
  linked   ~/.agents/skills
  pointer  AGENTS.md (added)
  ignore   .agents/skills/ (added)
  wrote    walkthrough/AGENTS.md (added)
  wrote    walkthrough/journey.md (added)
  wrote    walkthrough/rules/journey.md (added)

  walkthrough 0.4.0
```

## 2. By hand, from a clone

```bash
git clone https://github.com/benxgao/walk-through ~/.walkthrough
bash ~/.walkthrough/scripts/install.sh .
```

Same script, same four steps. Add `--dry-run` to see the plan without writing it, `--relink` to replace
an older copy of the skill with a link to this checkout, and a path to install somewhere other than the
current directory.

## 3. Copy only, no script, no network

The record is four files. If you would rather not run anything:

```bash
mkdir -p walkthrough/rules walkthrough/decisions
base=https://raw.githubusercontent.com/benxgao/walk-through/v0.4.0/templates
curl -fsSL "$base/AGENTS.md"        -o walkthrough/AGENTS.md
curl -fsSL "$base/journey.md"       -o walkthrough/journey.md
curl -fsSL "$base/rules/journey.md" -o walkthrough/rules/journey.md
```

Add this to `AGENTS.md` so the next session finds it:

```markdown
## Product direction

The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is
still undecided. `walkthrough/rules/journey.md` is the format.
Read `walkthrough/AGENTS.md` before adding a need; change the journey, not a summary of it.
```

## What an install writes

| Path | Why |
| --- | --- |
| `walkthrough/AGENTS.md` | the rule a session reads before it writes |
| `walkthrough/journey.md` | a placeholder your conversation replaces |
| `walkthrough/rules/journey.md` | the format: eight markers, six rules |
| `walkthrough/decisions/` | where a refusal lands |
| `AGENTS.md` | one section pointing at the folder |
| `.gitignore` | `.agents/skills/`, because the skill's source is not your code |

No `package.json`, no `cucumber.mjs`, no `tests/`. A second install writes nothing and says
`(already there)` for every path.

## Upgrade

The same paste. It reads the newest tag, moves `~/.walkthrough` to it, and leaves your `walkthrough/`
alone — your needs are yours, and the installer only writes a file that is missing.

A harness link that points at another checkout is left alone with a note. Replace it deliberately:

```bash
bash ~/.walkthrough/scripts/install.sh --relink .
```

## Uninstall

```bash
rm -rf walkthrough ~/.walkthrough
```

Then delete the `## Product direction` section from `AGENTS.md`, and the `.agents/skills/` line from
`.gitignore` if nothing else needs it. The skills folders hold links named `walkthrough`; remove those
too if you want the verb gone.

## When it cannot find a release

`bootstrap.sh` follows `main` and prints `note no release tag found; following main`. That is what a
fork or an untagged clone gets; it is not an error, and the version line still names what landed.
