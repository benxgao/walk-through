# Card: giving the walkthrough layer a first minute a product manager can get through

Eleven improvements to the walkthrough layer, filed as written rather than summarised: each carries the
pain it removes and the experience it buys, and where sddio's shape disagreed with the review's, the item
was replaced rather than annotated (F6, F7, F8). Evidence: [`findings.md`](./findings.md).

## Outcome

0.8.0. The record opens with four lines a person reads in thirty seconds, every open question says who
it waits on, and `@ship` names a string a later session can check. One rule page became four with a load
table; `decisions/` is one row per refusal; the six documents it held are archived in
[`archive.md`](./archive.md). `rules/reconcile.md` and the `brief` grep are named and not built.

| Metric | Before | After | Command | Verify |
| --- | --- | --- | --- | --- |
| Rules a reader gets through before writing, start-up only | 212 lines, in two files | 44 lines, in one | `wc -l < walkthrough/AGENTS.md` | `test "$(wc -l < walkthrough/AGENTS.md)" -lt 80` |
| Rules loaded only at write time | 0 | 95 lines, one page | `wc -l < walkthrough/rules/writing.md` | `test "$(wc -l < walkthrough/rules/writing.md)" -gt 20` |
| Files restating a rule or a count | 5 | 0 | `grep -lE "Six rules\|seven rules\|Five routes\|seven verbs\|## Timeline" README.md SKILL.md walkthrough/AGENTS.md templates/rules/journey.md walkthrough/rules/journey.md \| wc -l` | `test -z "$(grep -lE "Six rules\|seven rules\|Five routes\|seven verbs\|## Timeline" README.md SKILL.md walkthrough/AGENTS.md templates/rules/journey.md walkthrough/rules/journey.md)"` |
| Open questions, none sorted by who is blocking | 17 untagged | 19, every one tagged | `grep -c '^@open' walkthrough/journey.md && grep -c '^@ask' walkthrough/journey.md` | `test "$(grep -c '^@open' walkthrough/journey.md)" -eq "$(grep -c '^@ask' walkthrough/journey.md)"` |
| Summary lines at the top of `journey.md` | 0 | one block, four lines | `grep -c '^## 一眼看全' walkthrough/journey.md` | `test "$(grep -c '^## 一眼看全' walkthrough/journey.md)" -eq 1` |
| Placeholders in the template a person must fill | 8 | 0 | `grep -c 'replace this' templates/journey.md` | `test "$(grep -c 'replace this' templates/journey.md)" -eq 0` |
| Frontmatter keys a person re-answers each session | 2 (`approved`, `person`) | 1 (`person`); `cursor` is computed | `sed -n '2,/^---$/p' templates/journey.md \| grep -cE '^(approved\|person):'` | `test "$(sed -n '2,/^---$/p' templates/journey.md \| grep -cE '^(approved\|person):')" -eq 1` |
| Journal documents outside `decisions/` | 4 of 6 | 0 of 1 | `grep -L refuse walkthrough/decisions/*.md \| wc -l` | `test "$(grep -L refuse walkthrough/decisions/*.md \| wc -l \| tr -d ' ')" -eq 0` |
| P0 and P1 group headings carried by this card | 0 | 2 | `grep -cE "^## P[01] " flow-trail/*/walkthrough-ux/README.md` | `test "$(grep -cE "^## P[01] " flow-trail/*/walkthrough-ux/README.md)" -eq 2` |


## Contract

1. **These eleven items are filed here, and the ticket is where they are answered.** The text below is
   the source, not a summary of it; an item is closed in the files it names, never by editing its text
   here. Where sddio overrode a line, the override is written in the item and F6–F8 say what it
   replaced. *If broken*: a later reader cannot tell a reworded item from a dropped one.
2. **The filing keeps its priority and its numbering.** P0 stays P0, P1 stays P1, and item 7 in `## P1`
   is the item a session would have called P1.7. Borrowed ideas sit inside the item they serve, not in
   a new priority band. *If broken*: two sessions work the same item.
3. **The seven borrowed shapes live in one of two places, and nowhere else.** Shapes an agent follows
   go in a rules file; shapes a person reads go in this repository, not in `templates/`. The two shapes
   that save a command cost a script, so they are named and unbuilt (P1.11). *If broken*: a borrowed
   idea quietly adds a runtime, which is the one thing this product refuses.
4. **No npm, no runner, no valid tool from sddio goes in unmodified.** sddio's admission test says a
   rule a command can check names the command, and one it cannot says it is judgement. A rule here that
   cannot say which is dropped, not softened.
5. **The board's own check runs.** The board's one error predates this card: the `usage.md` row
   `test:walkthrough/rules/journey.md` is a path, not a token (E12). It stays, and nothing here turns
   it into a second one. *If broken*: the card is unreadable to the linter and to whoever follows.

## Decisions

| Decision | Why | Rejected alternative | Enforced by |
| --- | --- | --- | --- |
| The five P0 and five P1 items are kept, and a borrowed idea is folded into the item it serves | The ticket is what a later session reads; a paraphrase loses the two lines that say why anyone wanted it, and a second plan beside it is the second copy this repository keeps deleting | File one card per item, ten folders, and a third "sddio" card | `## Contract` item 1 |
| When the review's plan and sddio's shape disagree, sddio wins | sddio is the mature instance of the same idea, and its admission test, its two-part start and its timeline have each survived a release; the review's version existed for an hour | Keep the review's text and note sddio as a footnote | F6, F7, F8; `## Borrowed from sddio` |
| A borrowed shape that costs a command is named and not built | sddio ships `reconcile`. Copying it means a third script that parses Markdown, and the install promise is four files and a paste | Write the parser now, call it optional | P1.11; `## Residual` |
| `decisions/` holds only refusals; the pass journal is already the board | A folder named decisions that holds diaries is how "why did we turn this down" became 219 lines, and flow-trail already keeps a dated log per card | Keep the journals and add a `kind:` field to tell them apart | P0.4; F4 |
| The board's E12 stays | The row is another card's evidence, and a lint that is green because its evidence was rewritten is the failure `done/walkthrough-trigger` F8 records | Repair the row so both lints pass | `## Residual` item 3 |
| `verify-outcome.sh` stayed green in `doing/` | The After cells said `planned` until the work landed, and the checker skips that in `doing/`: a number never measured must not read as measured | Fill the After cells with target numbers at filing time | this card, `## Outcome` |
| `## Roadmap` is retired; `Timeline.md` is the only status table | Two statuses kept by hand disagree by the second release, and F8's own rule says a fact that can be regenerated is a second copy — a *generated* table is the exception it allows | Keep `## Roadmap` and add `Timeline.md` beside it | P3.3; `walkthrough/rules/journey.md` § Roadmap |
| A brand-new need is not a "silent change" | Adding a need is the normal result of a pass; the rule exists to catch a promise that moved without a word, and a check that fired on every addition is one people learn to skip | Warn on every added heading, as 0.5.0 did | `scripts/walkthrough-lint.sh` :: `moved` versus `is gone` |
| `decisions/` holds one index file, not one file per refusal | The folder must exist — install creates it and the lint checks it — and a table answers "what was turned down" in one screen; per-file documents are the shape that grew to 219 lines | One `decisions/<need>.md` per refusal | P2.2; `walkthrough/decisions/README.md` |
| The six displaced documents live beside this card | They hold the two arguments two rules still rest on, and a `git log` keeps the bytes but not the reading order; `findings.md` cannot hold them — the board's own lint rejects a heading that is not a finding | Delete them and rely on git | P2.2; [`archive.md`](./archive.md); F12 |
| The two stale history rows are repaired, not left to rot | A `-eq 3` and a `-eq 22` were true on the day they closed and false by 0.8.0; a checker that reads drift on healthy cards is the noise F4 of `story-driven-agents` describes | Leave them and explain the drift in this card | `## Lessons`; `verify-outcome.sh --run` |

## P0 · 一周内能落地，全部是 Markdown 或 bash

| # | 改进 | 解决什么（痛点） | 体验提升（预期） |
| --- | --- | --- | --- |
| 1 | **在 `journey.md` 顶部加 10 行的 `## 一眼看全` 区块**：person 一行、`已上线 N / 计划 N / 未验证 N / 待决 N`、最该先答的 3 个 `@open`（ID + 半句）。由 agent 每次收尾时重算覆盖，lint 只校验它存在且 ID 能对上。**（sddio 改法：这三条「最该先答」就是它 `start` 打印的条目，所以这块和 frontmatter 里的 `cursor:` 一起推导，不手填，见 P1.11；块的正文照旧是英文，只有小标题留中文。）** | 读 476 行不知道从哪进 | 30 秒看懂"这产品是什么、卡在哪"，不用翻全文 |
| 2 | **`@open` 拆成两类**：`@open 决定`（该产品经理拍板，会写进 decisions）和 `@open 验证`（该工程去跑）。同一条语法加一个词，lint 各报一个数。**（sddio 改法：一个标点不留，两类都写成 `@open <问题>` 加一行 `@ask  决定｜验证`，`@ask` 是 sddio 分类表里"只有人能被告诉为什么"与"命令可以证伪"的落点；一个需求的多个 `@open` 各自带 `@ask`，可混排。）** | 17 个未决问题分不清谁的活 | `review` 能只说"这 6 个等你，那 11 个等代码"，一次只问对的人 |
| 3 | **模板占位符减到 3 行**：`@source`（必填）、`@then`（必填）、`@open`（选填），其余写进"什么时候才需要"的注释里。`@ship`/`@plan`/`@todo` 三个改成由 agent 在录入时自动判定，不让手写。**（sddio 改法：`replace this` 占位符全部不要。空 `journey.md` 只留问题、人、入口三行，`start` 看到没有真实需求就加载 `rules/bootstrap.md`，里面每个字段配一句模板示例；自动判定那一半照旧。）** | 开头就是八选一 | 第一次写需求 3 分钟能交出一条 |
| 4 | **修掉 `@refuse` 的计数 bug**：让 lint 只数行首标记，或把规则改成"理由写在下一行"。顺手规定 `decisions/` 一行的字段：`日期 · 需求ID · 谁否决 · 理由一句 · 什么情况下会重新考虑`。**（sddio 改法 / 本条冲突已按 sddio 统一：①`@refuse` 与理由同写，`@refuse <理由>`，不加四字段行；"什么情况下会重新考虑"另开一行 `@reopen <条件>`，写清才算数，或干脆不写。②计数落在需求行，不落标记——lint 数 `### US-` 标题下出现过 `@refuse` 的需求数，同一个需求写两次理由不会算成两次。③`decisions/` 只放被否决的决定，理由一句话，零历史；sddio 自己的 `dead-branches/` 有理由、没有记录。被否决的需求里已经写着理由，文件夹再抄一遍就是被删掉的那种第二份拷贝；录音和过场日记搬去 flow-trail 卡片。④sddio 原文"升进 SPEC/ADR 后删除、不留历史"与 US-22、规则 5「编号永不重用」冲突，本卡不采用：sddio 删掉的是条目本身，本卡删掉的是理由的副本，编号仍留一个空洞，这就是两边的分工。）** | 检查器和规则互相打架；decisions 变成日记本 | "为什么不做这个"能一句话回答，不用读 219 行 |
| 5 | **收口成一份**：`rules/journey.md` 是唯一规则，`AGENTS.md` 只留入口和三条禁止，`SKILL.md` 只留路由；数字（五个/七个、六条/七条）统一。**（sddio 改法 / 本条冲突已按 sddio 统一：拆成四层，谁草稿时也只读一层。①`AGENTS.md`＝启动层：一句入口、三条禁止、一张按需加载表，不写任何规则正文。②`rules/journey.md`＝格式层：标记、规则、Roadmap、给新人的示例，正文里不再出现"十个标记""六条规则"这类计数，只按标题指过去。③`rules/writing.md`＝动笔层，只在要创建或修改需求时加载，开头两句说明"不需要时读它等于白读"；`@when` 留空、删除需求、`@ship` 锚点三件只在这里写一次。④`rules/checking.md`＝核对层，只在跑 `record`、`review` 或 lint 解释结果时加载。`README.md` 与 `docs/install.md` 不再列格式清单，只写一句"格式在 `walkthrough/rules/journey.md`，start 会按需加载"。）** | 四处解释同一件事，措辞不一致 | 新人和新会话都只读一份，不会读出两个版本 |

## P1 · 一到两周

6. **`@ship 0.7.0` 改成一个可验证的锚**：`@ship 0.7.0 :: scripts/install.sh` 这种"版本 + 文件或命令"，让 `record` 下次能自动复查，而不是靠人记得。US-17 里已经写着"没人读过警告"，这一步是把"声称"变成"能查"。**（sddio 改法：锚用它的 `refs` 写法 `path :: 仍在该文件里的字符串`，永远不带行号——行号在下一个提交上方就会失效，而没有任何检查能分辨"挪走了"和"没了"；留了口子 `@ship 0.7.0 (anchor pending)`，锚还没写时门禁仍要看到 `::`，否则这行就是一句没兑现的承诺。）**
7. **给 lint 补一条正文规则**：同一提交里 `### US-n` 标题没变、但 `@then` 或 `@ship` 变了，也要打一行警告。这是现有 silent-change 规则最明显的缺口。**（sddio 改法：规则只警告前面有 `### US-`、且和上一次核对相比正文变了的行；提交信息里写了 `[need:US-7]` 或 `[need:none]` 就闭嘴——不是让写者跑命令，而是让它多打几个自己其实已经知道的字。）**
8. **加 `walkthrough/STATUS.md` 一个文件**：`roadmap` 路由的产物落到文件，三张表（已上线 / 计划 / 否决），每行 = ID + 一句行为 + 锚点。可以直接发给领导，不用拉 agent 现场读。这也是唯一一个"给人看的对外产物"，其它文件都可以保持给 agent 看。**（sddio 改法：换个文件、换张表、换个生成时机。文件名 `walkthrough/Timeline.md`，由 `roadmap` 在收尾时整份重写，不是新建一个永远对不上号的 Markdown；表头照 `sddio_docs/README.md`：`Need｜Status｜Release｜Anchor｜Since`，`Since` 是最后一次变动日期；行只写结论和锚点，不抄 `@then` 原文，抄一遍就是被 lint 抓到的第二份拷贝；文件自带一行"generated，不手改"，改节点去 `journey.md`。）**
9. **给 `@when` 留空加明确提示**：现在"没写 `@when`"是合法的，但 `review` 会把它列成"有散文没动作"。在文件里用 `@todo 尚未想清用户什么时候触发` 显式标出，比默默合法更不容易漏。**（sddio 改法：`@when` 一直可空，只在 `writing.md` 写一句"空着的 `@when` 是给下一次提问的线索，不是失败"，并在 `bootstrap.md` 的示例里留一个空 `@when` 让读者看见它合法——写一句规矩比多一个状态行便宜；真要记"为什么还空着"，用一句 `@todo 原因`。）**
10. **文档说清"删除需求"的规矩**：现在只有"不重新编号"，没说删除后 ID 留空还是补一句 `@refuse 不再需要`。后者更符合"需求永不消失"的原则。**（sddio 改法：删掉就是删掉，多出来的那句 `@refuse 不再需要` 就是 sddio 明令不许的可再造/重复知识；写进 `writing.md` 的一句话是"编号删了就是删了，不重新编号、不复用，空洞即是你删过它的证据"，`checking.md` 补一句"编号不连续只是信息，不算错误"——lint 今天已经这样。）**
11. **（sddio 引入，新增）给 `journey.md` 的 frontmatter 记一个时间点**：`cursor: <日期> · <当前版本> · <提交>`，每次收尾时重算；配套 `rules/bootstrap.md`（首次为空时怎么起笔）和 `rules/reconcile.md`（记录落后于代码时怎么对账，**已命名、未实现**）。这条是 P0.1、P0.3、P1.6 共同的地基：`@ship` 的锚能不能被复查、`## 一眼看全` 的 `已上线 / 计划 / 未验证` 三个数字准不准，都取决于有没有"上次核到哪"这个值。不装任何东西——值是一个字段，对账是人做的，`record` 只是从它读起点。

## Lessons

- **A count in prose is a copy, and five copies disagreed** — the review said seven rules, the file said
  six, `AGENTS.md` said five routes and `SKILL.md` wrote seven verbs. No number was wrong on its own.
  Next time: when two files state the same count, delete every count and point at one file.
- **The anchor broke on its own author inside the hour** — renaming one lint message invalidated US-17's
  anchor, and the next run said so. That is the feature working on the person who wrote it.
- **F8 of `walkthrough-trigger` was already in the repository, and the same bug was written again** —
  `git show HEAD:journey.md` resolves from the repository root, not from `-C "$ROOT"`, so the promise
  rule read nothing and stayed silent. Every new rule was then proved by breaking the record in a
  scratch copy; a rule nobody has seen fire is a rule nobody knows is there.
- **An empty install is a legitimate state, and the checker called it an error** — a fresh record holds
  no needs, so a missing summary cannot be a defect. The rule waits for one real need now.


## Borrowed from sddio

Seven shapes, none of them requiring an install: a file an agent reads at four depths, a one-line
admission test, a dated cursor, an anchor that names a string instead of a line, a status that is
recomputed rather than written twice, one decision shape, and a prompt for whichever field is empty.
sddio's rule for which of them is enforceable came with them: a rule a command can check names the
command, and one it cannot says it is judgement.

Each landed inside the item it serves, not in a band of its own — the router and the load table in P0.5,
the empty file in P0.3, the summary in P0.1, the cursor in P1.11, anchors in P1.6 and P1.8, the
admission line in P2.4, `@ask` in P0.2, the second volume in P4.1, and the unbuilt `grep` in P1.12. The
longer table that mapped sddio's file names to these items was cut at close: four of its rows restated
the item beside them, and the rest are readable from the items.


## Residual

- **The two commands are named, not built** — `rules/reconcile.md` is in the load table and does not
  exist, and the `brief` grep is a command a person runs. Either one means a third script that parses
  Markdown, which is the decision this card rejects.
- **No consumer copy has taken 0.8.0.** The install writes the pages a copy lacks; nobody has watched a
  0.7.0 copy become 0.8.0. A copy that never adds a `## 一眼看全` block sees one intended error.
- **The second volume is allowed, checked, and unused here.** 41 needs still fit one file; splitting is a
  decision nobody has taken, and `journey-2.md` has only been exercised in a scratch repository.
- **`Timeline.md` takes `Since` from the dates a need's own lines name**, falling back to the generation
  date. It is not git-accurate.
- **The summary's counts are checked by string equality**, so a reworded count line reads as stale even
  when the numbers are right; the message prints the line to paste.
- **The board keeps one error older than this card** — E12 on a `usage.md` ref. It stays as filed, and
  `verify-outcome.sh --run` reports it as the only drift, which is also the evidence that the other rows
  were repaired rather than deleted.
- **The journey grew from 30 needs to 41.** US-31 to US-41 are this card's; the Outcome table measures
  the pages, because size is not what the card set out to change.
- **This card closes over two board warnings, and both are the shape it chose.** The README is 144
  lines against a 120 cap because Contract item 1 files eleven items verbatim and forbids trimming
  them; `findings.md` is 244 against a 200 cap because twelve findings at six fields each do not fit.
  Paying either cap means deleting the filing this card exists to preserve.


## Where the proof lives

| Question | Where |
| --- | --- |
| Do the ten items, plus one, still exist as filed? | `## P0`, `## P1`, and item 11's note in `## Borrowed from sddio` |
| Which line did sddio replace? | the bolded **(sddio 改法 …)** inside each item; F6, F7, F8 |
| What was measured before? | [`findings.md`](./findings.md) § Reference, and the Before cells above |
| Which page did each item land in? | the After cells above; `walkthrough/journey.md` US-31 to US-41 |
| Where did the six `decisions/` documents go? | [`archive.md`](./archive.md) |
| What did the work learn that the card did not expect? | [`findings.md`](./findings.md) § F9 to F12 |
| Why is item 4 about a count that looks right? | [`findings.md`](./findings.md) § F2 |
| Why does item 7 matter more than item 1? | [`findings.md`](./findings.md) § F3 |
| What does the record say today? | `bash scripts/walkthrough-lint.sh walkthrough` |
