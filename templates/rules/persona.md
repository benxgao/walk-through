# persona.md — the product context behind the journey

Read this page only when someone asks to create or update a persona. It defines the shape of
`walkthrough/persona.md`; it does not define journey markers and it costs nothing for ordinary journey
work.

## The home

When walkthrough is installed, the persona lives at `walkthrough/persona.md`. Create or update that file.
Do not create `docs/product/persona.md` for a walkthrough persona, and do not create a second persona
page beside it.

`templates/persona.md` is the reusable starting shape. The consumer fills its wording with the product's
actual audience and usage; the headings stay recognisable so another session can find them.

## The shape

Keep the compact persona structure:

1. `# Persona — <product name>` and one short explanation of who the deployment serves.
2. `## Model in one line` for the product's operating model and boundary.
3. One `## Primary persona — <role name>` with a short description, usage bullets, `What they need
   from the product or service`, and `What they do not want`.
4. Repeatable `## Secondary persona — <role name>` sections for other people, systems, or operators.
5. `## Not our persona` for users the product deliberately does not serve.
6. `## Out of scope for this persona` for capabilities the product deliberately does not promise.

Do not add a frontmatter block, stable IDs, status fields, priority scores, evidence fields, event tables,
or a second schema unless this rule is deliberately changed.

## Product usage belongs in the existing prose and bullets

A persona is useful when it says when the person enters the product and what they do there. Put that
information in the existing role paragraph and bullets:

- what brings the person to the product;
- what they do during normal use;
- what change or problem brings them back;
- what the product must make clear;
- what the person should not have to understand.

Do not turn the page into a step-by-step journey. A detailed use case belongs in `journey.md`, where it
can become a need with `@when`, `@then`, `@source` and an open question.

## Writing rules

- Keep the page short enough to read in one pass.
- Use concrete roles and product actions, not demographic filler.
- Keep one primary persona; add secondary personas only when they change a product decision.
- Include system actors or platform operators as secondary personas when their needs shape the API or
  product boundary, but do not confuse them with human users.
- Preserve explicit exclusions. `Not our persona` and `Out of scope for this persona` are part of the
  contract, not optional summaries.
- Do not copy the whole persona into `journey.md`; cite `walkthrough/persona.md` when a need comes from
  it.
