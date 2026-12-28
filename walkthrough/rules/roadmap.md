# roadmap.md — the delivery plan beside the journey

Read this page only when someone asks to create or update the delivery roadmap. It defines the shape
of `walkthrough/roadmap.md`; it does not define journey markers and it costs nothing for ordinary
journey work.

## The home

When walkthrough is installed, the roadmap lives at `walkthrough/roadmap.md`. Create or update that
file. It is a peer of `walkthrough/persona.md`, not a copy of `Timeline.md`.

- `persona.md` says who the product serves.
- `roadmap.md` says which features and which technology each repository delivers, and in which stage.
- `journey.md` and `Timeline.md` stay what they are: the product as one person meets it, and the
  generated status of each need.

`templates/roadmap.md` is the reusable starting shape. The consumer fills its wording with the
product's actual repositories, features and technology; the headings stay recognisable so another
session can find them.

## The shape

Keep the compact roadmap structure:

1. `# Roadmap — <product name>` and one short explanation of what the page covers.
2. `## Stage` — `MVP`, `Next`, `Later` in that order. Each stage opens with one line saying what the
   stage is for and when to stop.
3. Under each stage, one `## Repo — <repository name>` per repository that has work in that stage.
   Skip a repository that has nothing in the stage.
4. Under each repository, a checkbox list. One line is one feature or one technology item:
   `- [ ] **Feature or item** — the technology it uses, in a short clause.` A line that comes from
   a journey need cites it as `(US-<n>)`.
5. `## Deferred` — items deliberately not built, each with its reason or the condition that would
   bring it back.

Do not add a frontmatter block, stable IDs, status fields, priority scores, owner fields, dates per
line, or a second schema unless this rule is deliberately changed.

## Stage meanings

- **MVP** — the smallest thing that proves the parts fit together. The services are wired and the
  skeleton holds; stop as soon as one call per hop works end to end. No real product line, no
  incremental business features. A mock API server stands in for a product line when the product line
  itself is not part of the MVP.
- **Next** — the first real product line built on the proven skeleton, and platform pieces built when
  a named trigger fires. A trigger is written on the line: `trigger: <condition>`.
- **Later** — the full upgrade target and items that wait for evidence. A line here says what would
  justify building it: `evidence: <condition>`.
- **Deferred** — rejected or out of scope. Each line says why, or what would reopen it.

A feature has exactly one stage. It does not appear in two stages under two names. When a feature grows
from a skeleton to a real product line, the skeleton line stays in MVP and the business line appears
in Next.

## A ticked box

`- [x]` means the repository delivers the item today; `- [ ]` means it does not yet. The box is the
only status a line carries: do not add a status word, date or owner beside it. A delivered item stays
in the stage it was built in.

## Writing rules

- Keep the page short enough to read in one pass.
- One checkbox is one capability the repository delivers, not a task and not a sprint item.
- Name the technology on every line. If a choice is not made yet, say `technology open` rather than
  inventing one.
- Write concrete repository names and concrete items; no filler.
- Every `Next` line carries its trigger; every `Later` line carries its evidence condition; every
  `Deferred` line carries its reason.
- Do not copy a journey need or a persona into the roadmap; cite `walkthrough/journey.md` as
  `(US-<n>)` or `walkthrough/persona.md` when an item comes from one.
- Do not write estimates, schedules, or owners. The roadmap says what and in which stage, not when.
- Do not keep a second copy of the roadmap in a project document tree. If a project already has one
  under `docs/`, change this page first and bring the copy in line in the same session.
