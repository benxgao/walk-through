# journey.md — the one file a person reads and an agent keeps

One person, one pass, in order. Prose is for the reader. Eight markers are for a machine, and a need
without them is still a need. Nothing else is parsed.

## Shape

````markdown
---
approved:            # a date, or empty. Empty means this need is still a draft.
person: 第一次来的人
---

# 第一次来的人

## 1 · 打开就停住了

输入框是空的，他没有准备好的第一句话。

@state 已注册，未开始任何对话

### US-1 · 想马上有个开头

@source 2026-11-30，和 owner 的第一次对话

@when 打开对话页
@then 可选话题数 = 3
@then 第一眼不要像一张空表格

### US-2 · 想先看看别人怎么聊

@when 点开任一话题的示例
@then 返回一段对话，至少 4 轮
@open 示例对话要不要标出是虚构的？
````

## The eight markers

| Marker | Where | Means |
| --- | --- | --- |
| `## N · <moment>` | journey | one moment in the person's pass, in order |
| `### US-<n> · <need>` | story | one need; the ID is fixed for life |
| `@person` | once per step, or on a story | whose need it is; recorded, never compiled |
| `@state` | once per step | what is already true when the moment starts; optional |
| `@when` | inside a story | what the person does; optional while the need is still forming |
| `@then` | inside a story | an expected outcome, in words; optional, and not necessarily a number |
| `@source` | inside a story | where this came from — a conversation, a document, an observation |
| `@open` | inside a story | what is still undecided, in the words it was asked in |

Two more are status rather than content: `@todo <reason>` for behavior nobody has pinned down yet, and
`@refuse <reason>` for a need decided against. Both stay in the file with their reason.

## Six rules

1. **One person, one pass.** "The admin can also" is a second journey file, not a second voice here.
2. **A need may be incomplete.** Record what is known and leave the rest as `@open`. A missing `@then`
   is not a defect, and a session never waits for a complete story before saving a useful one.
3. **An outcome is words, not necessarily a number.** A count or comparison is welcome when someone
   knows it. "第一眼不要像一张空表格" is a real outcome; inventing `buttons <= 3` so it looks checkable
   is the failure this rule exists to stop.
4. **Prose is never parsed.** If a machine needs it, it moves into a marker. A model may read prose to
   understand the product and may propose behavior, but a proposal becomes a need only when the owner
   says so.
5. **IDs are assigned once.** Delete a need and the number is gone — never renumber, never reuse.
6. **Every need keeps a visible status.** Draft, `@todo` or `@refuse`. A need that quietly disappears
   between sessions is the one outcome this folder exists to prevent.

## What a session does with this file

- **discover** — ask about one moment at a time, write the answer in the owner's words, then add the
  marker only for what they actually said.
- **review** — read the whole file and name what is still `@open` or `@todo`; never fill a gap with
  plausible behavior.
- **answer** — quote the need, its `@source` and the decision that shaped it. Do not summarize the
  folder back at the person.

## Checking the record

`scripts/walkthrough-lint.sh walkthrough` reports what a reader would otherwise have to hunt for:
two needs sharing a number, numbers that fell out of order, a need with no status and no content, an
unknown marker, and a copy that drifted from `templates/`.

- It reads; it never rewrites. A failing line is a question for the owner, not a patch.
- It checks structure only. Whether a need is true, and whether a qualitative outcome was met, is
  what `review` is for.
- Nothing in this folder is gated on it, and a repository without the script is still installed.

## Why this shape and not BDD's own

`As a / I want / so that` is a sentence for a meeting, not a source language: nothing in it is
observable, so every scenario has to be invented afterwards. Here the readable half is prose you can
rewrite freely, and the recorded half is the small set of markers a machine may read. The cost is one
rule — "prose is never parsed" — and it buys the thing that matters: a re-read is a diff, not a rewrite.
