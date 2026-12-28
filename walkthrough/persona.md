# Persona — walkthrough

Who this deployment serves: one person with a product idea, a coding agent, and the Markdown record
they keep together in a repository.

## Model in one line

One owner keeps a Markdown record in their repository and a coding agent reads and writes it with
them; nothing runs and nothing is installed beyond the files.

## Primary persona — Product owner

A person with a product idea, a coding agent, and no requirement anyone can read. They work inside a
repository, usually alone, and they enter the product when they install walkthrough or ask a session
to write down what the product is.

- On first use they install walkthrough into the repository and answer three questions, one need at a
  time, in their own words.
- During normal use they talk about the product with a coding agent; the agent writes needs, outcomes,
  sources and open questions into `walkthrough/journey.md`, and the owner corrects them.
- They come back when a new idea arrives, when a release ships with nothing saying so, or when a later
  session with a different agent has to re-derive the product from the folder.
- They are responsible for what the product is for, what it refuses, and whether the record matches
  what the product actually does today.
- They work in a repository with a coding agent, may never have written a specification, and want the
  record to outlive the conversation.

What they need from the product or service:

- A record the next session can read to know why a need exists, without the chat.
- A clear line between what is shipped today, what is planned, what is refused and what nobody has
  decided.
- A way to check a shipped claim against the file that proves it, and to see when the record is older
  than the code.
- An answer for what happens when something is turned down: the reason and what would reopen it.

What they do not want:

- A form that demands every field before the idea is clear.
- Fake numbers or checkable-sounding criteria for a feeling that only has words.
- A second workflow that plans, schedules or tests work inside the record folder.
- Re-litigating a need every session because its reason was lost.

## Secondary persona — Coding agent

An agent that reads the record at the start of a session and writes to it while working.

- It reads `walkthrough/AGENTS.md` first, then only the rule page its task needs.
- It records needs, outcomes, sources and open questions in the owner's words, with the markers the
  check reads, and keeps what is undecided visible.
- It does not present a desired function as shipped, does not invent behaviour to fill a gap, and does
  not ask the owner what the product does when it can read the repository.

## Secondary persona — Later session

A fresh session, possibly a different agent, that finds the folder after the original conversation
has ended.

- It reads `journey.md`, `persona.md`, `roadmap.md` and `Timeline.md`, and continues from them.
- It can tell what was turned down and why, and which questions are still waiting on a person.
- It must not have to read the earlier transcript to understand the record.

## Not our persona

- A team that wants a shared requirements database or a project-management tool.
- A person who wants a task board, estimates or a release schedule from this folder.
- A project with no repository and no coding agent to keep the record.

## Out of scope for this persona

- Planning, estimating, scheduling and tracking work in flight.
- Building the product, running tests or executing the needs.
- Keeping every version of a need, or the argument behind a refusal.
- A second persona or roadmap page outside `walkthrough/`.
