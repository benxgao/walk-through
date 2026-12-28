# checking — read this when a report needs explaining

The lint reads structure. Whether a need is true, and whether a qualitative outcome was met, is what
`review` is for. Nothing here is a gate: a failing line is a question for the owner, not a patch, and
a repository without the script is still installed.

## What it reads

| Report | Means |
| --- | --- |
| two needs share an id, or an id comes after a larger one | the ID space broke; IDs are assigned once |
| a need has no `@when`, `@then`, `@todo` or `@refuse` | a draft; fine to keep, worth one question |
| an unknown marker | a typo, or a marker from a newer release than this copy |
| `refused N` | needs whose block carries `@refuse`, not lines that begin with it |
| a broken anchor | the string a `@ship` names is gone from the file it points at |
| a promise changed under an unchanged heading | `@then` or `@ship` moved without a card, a decision, or `[need:US-<n>]` in the commit message |
| the summary's counts disagree | the block at the top of a journey volume was not recomputed |
| a copy differs from `templates/` | this project's rule page is older or newer than the release it came from |
| `note` that the record holds no need | the record is still the template; the `bootstrap` route or `rules/bootstrap.md` writes the first one |
| a need exists but `cursor:` is empty | the record was not dated at the end of the pass; set `cursor:` to the date, release and commit |

Reasons the counts are counted that way:

- **A refusal is counted on the need.** One need with a reason on its own line is still one refusal;
  counting marker lines made a well-written refusal read as a draft.
- **An anchor is matched by string, not by line.** A line number is false after the next commit.
- **A gap in the IDs is information.** It is what a deleted need leaves behind, and it is not an
  error.
- **The plan count includes both horizons.** `planned` means a need carries `@plan_next` or
  `@plan_later`; the two markers answer which horizon without changing what `@open` or `@todo` means.
- **An open question is not a plan horizon.** `@open` waits on a decision or a verification, while
  `@todo` records an incomplete need. Either may explain why a planned need is blocked, but neither moves it.
- **`roadmap.md` is not checked by the lint.** It is a hand-written delivery plan by repository; the
  lint checks the journey, the generated `Timeline.md` and the rule pages, not the roadmap's wording.

## Fetching one answer without the agent

Three commands a person runs, none of them shipped by this product:

```bash
grep -n 'scripts/install.sh' walkthrough/journey*.md   # which needs name this path
awk '/^### US-/{id=$2} /^@(plan_next|plan_later)/{print id, $0}' walkthrough/journey*.md   # future horizons
grep -c '^@plan_next[[:space:]]' walkthrough/journey*.md   # how many are next
grep -c '^@plan_later[[:space:]]' walkthrough/journey*.md   # how many are later
grep -c '^@ask[[:space:]]*decide' walkthrough/journey*.md   # how many wait on a person
```

The third used to be the hard one: an open question carried no owner, so every open question looked
like the owner's. Now `@ask` names what would settle it, and the count of `decide` is the list to put
in front of them.

## When the record is behind the code

`cursor:` in the frontmatter says which release and commit the record was last checked against.
When it is older than the code, the record is behind, and reconciliation is judgement, not a diff:
`rules/reconcile.md` is named and not written. Until it is, read the cursor, ask which passes are
missing, and write those needs.

## The delivery roadmap is not in this report

`walkthrough/roadmap.md` is a hand-written plan by stage and repository, with its own shape in
`rules/roadmap.md`. The lint does not read its lines; a missing `roadmap.md` or `rules/roadmap.md`
is the only thing it warns about. Change the roadmap by editing the page, not by regenerating it.
