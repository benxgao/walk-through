# Install

Three ways in. All of them end with the same twelve files in `walkthrough/` — the journey pages, the
persona and roadmap pages, the rules and a generated table — and none of them needs npm, Node or a test
framework.

## 1. Let the agent do it

Paste this into your agent, with the repository open:

```text
Install walkthrough in this repository:
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/benxgao/walk-through/HEAD/scripts/bootstrap.sh)"
Show me the output, and the version it prints last.
Do not edit AGENTS.md or .gitignore yourself.
Then keep working. Record needs as the work happens; do not interview me.
```

The script reads the newest release tag, puts the checkout in `~/.walkthrough`, then installs from it.
Nothing is written outside `~/.walkthrough`, `walkthrough/`, `AGENTS.md` and one line of `.gitignore`.

```text
  clone    https://github.com/benxgao/walk-through at v0.13.0
  linked   ~/.agents/skills
  pointer  AGENTS.md (added)
  ignore   .agents/skills/ (added)
  wrote    walkthrough/AGENTS.md (added)
  wrote    walkthrough/Timeline.md (added)
  wrote    walkthrough/decisions/README.md (added)
  wrote    walkthrough/journey.md (added)
  wrote    walkthrough/persona.md (added)
  wrote    walkthrough/roadmap.md (added)
  wrote    walkthrough/rules/bootstrap.md (added)
  wrote    walkthrough/rules/checking.md (added)
  wrote    walkthrough/rules/journey.md (added)
  wrote    walkthrough/rules/persona.md (added)
  wrote    walkthrough/rules/roadmap.md (added)
  wrote    walkthrough/rules/writing.md (added)
  seek     flow-trail/ found (edge declared in walkthrough/AGENTS.md, one row in flow-trail/usage.md)

  walkthrough 0.13.0
```

The `seek` line is the handshake described below. Without a board it reads
`no flow-trail here; the pointer is the only hook`, and nothing else changes.

## 2. By hand, from a clone

```bash
git clone https://github.com/benxgao/walk-through ~/.walkthrough
bash ~/.walkthrough/scripts/install.sh .
```

Same script, same four steps plus the seek. Add `--dry-run` to see the plan without writing it,
`--relink` to replace an older copy of the skill with a link to this checkout, and a path to install
somewhere other than the current directory.

## 3. Copy only, no script, no network

The record is Markdown. If you would rather not run anything:

```bash
base=https://raw.githubusercontent.com/benxgao/walk-through/v0.13.0/templates
for f in AGENTS.md journey.md persona.md roadmap.md Timeline.md decisions/README.md \
         rules/journey.md rules/writing.md rules/checking.md rules/bootstrap.md rules/persona.md \
         rules/roadmap.md; do
  mkdir -p "walkthrough/$(dirname "$f")"
  curl -fsSL "$base/$f" -o "walkthrough/$f"
done
```

Add this to `AGENTS.md` so the next session finds it:

```markdown
## Product direction

The product as one person meets it is `walkthrough/journey.md` — what it needs, why, and what is
still undecided. `walkthrough/rules/journey.md` is the format.
Read `walkthrough/AGENTS.md` before adding a need, and after a change a person can see, update
the need it touches; change the journey, not a summary of it.
```

## What an install writes

| Path | Why |
| --- | --- |
| `walkthrough/AGENTS.md` | the start-up page: what to read, and what the folder never does |
| `walkthrough/journey.md` | one person, one question — your first need replaces it |
| `walkthrough/persona.md` | who the product serves, and how those people use it; cited by the journey, not repeated |
| `walkthrough/roadmap.md` | what each repository delivers, with which technology, in which stage; lines cite `(US-<n>)`, a ticked box means delivered |
| `walkthrough/Timeline.md` | what is built; rewritten by the roadmap, never edited |
| `walkthrough/rules/journey.md` | the format: markers, rules, the shape |
| `walkthrough/rules/writing.md` | what may be written where, and when it is read |
| `walkthrough/rules/checking.md` | what a report means, and the greps that answer without an agent |
| `walkthrough/rules/bootstrap.md` | the first pass: read the product first, ask one question if the repository cannot answer |
| `walkthrough/rules/persona.md` | the persona format and the rule for product usage prose |
| `walkthrough/rules/roadmap.md` | the roadmap format: stages, repositories, checkbox lines, triggers |
| `walkthrough/decisions/README.md` | one row per refused need |
| `AGENTS.md` | one section pointing at the folder |
| `.gitignore` | `.agents/skills/`, because the skill's source is not your code |

No `package.json`, no `cucumber.mjs`, no `tests/`. A second install writes nothing and says
`(already there)` for every path; a page whose bytes still equal a released template is replaced
and reported as `updated`. A record past about twenty needs may add `walkthrough/journey-2.md`
itself; the check reads both volumes as one ID space.

When the project already has product code, the skill runs its `bootstrap` route in the same
session, so the folder does not end as the ten-line template. An empty repository gets one line
saying the first need comes from the first conversation.

## Installed next to flow-trail

Two products, one handshake, no dependency in either direction. Whichever is installed second looks
for the first and joins the pair; whichever is alone says so and stays complete on its own.

| Step | walkthrough finds `flow-trail/` | walkthrough alone |
| --- | --- | --- |
| What it does | uncomments the `card.close` edge in `walkthrough/AGENTS.md`, logs one `usage.md` row | writes its own pointer and nothing else |
| What it prints | `seek flow-trail/ found (edge declared …)` | `seek no flow-trail here; the pointer is the only hook` |
| What it creates | nothing new: the edge and the board were already there | no pending file, no queue, no placeholder |

The mirror runs from flow-trail's installer, which calls `scripts/seek-walkthrough.sh` when it finds
`walkthrough/journey.md`. That script logs the same row with a different ref, so the two directions
never count each other as a duplicate. Installing flow-trail into a project that already has the record
is therefore enough; you never edit the edge by hand.

Both directions are idempotent: a second run reports `already declared` and adds no row.

## Native hooks are optional

`scripts/install.sh` writes no `settings.json`, for any harness. A session-start hook can make the
record harder to miss, but it is per-CLI syntax that changes between releases, and a project that
pasted one line to install should not inherit a file it cannot read. If you want one, add it yourself
and keep `compact` in the matcher so a long session does not forget after the context is compressed.

## Upgrade

The same paste. It reads the newest tag, moves `~/.walkthrough` to it, and keeps your needs: a page
that exists is replaced only when its bytes still equal a template for that path at some release
tag — an untouched copy from an older release — and reported as `updated`. A page you edited is
kept as it is and reported as `kept — differs from the template`. A page the release added, or one
your copy never had, is written on that run; `walkthrough/roadmap.md` and
`walkthrough/rules/roadmap.md` arrived that way in 0.11.0.

The rule pages are the part that used to stay behind: a `walkthrough/AGENTS.md` or
`walkthrough/rules/*.md` copied from an older release kept the older rule until someone replaced it
by hand. An untouched copy is now replaced on the next install, and a joined `flow-trail` edge in
`AGENTS.md` is re-joined after the replacement. Run the lint on a copy that still differs and it
names the release your copy holds:

```text
warning walkthrough/rules/journey.md differs from templates/rules/journey.md; a consumer's copy is
drifting; it is the v0.5.0 text and templates/rules/journey.md has changed since
```

The needs in `journey.md`, a written `persona.md` and a written `roadmap.md` are never touched.

### 0.10.0 plan-marker migration

0.10.0 replaces the ambiguous `@plan` marker with two explicit choices:

```text
@plan_next <description>    # accepted for the next planning pass
@plan_later <description>   # a valid future direction, not the next commitment
```

After replacing the rule pages, search each existing `walkthrough/journey.md` and choose one marker for
every old `@plan` line. Do not turn `@open` or `@todo` into a plan marker: an open question waits for a
decision or verification, and a todo explains why the record is incomplete. If the horizon is unknown,
leave the need without a plan marker until someone decides. A bare `@plan` is an unknown marker after this
upgrade, so the lint reports it.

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
