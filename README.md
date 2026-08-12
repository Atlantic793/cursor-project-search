# project-search（Cursor Skill）

开题或做计划前，帮你在**全网**找可借鉴的类似技术/项目/文章，以 **GitHub 开源仓库为主**，文档、论文、模型枢纽、博客、问答站按需补充。结果在对话里交付：链接 + 权威信号 + 可借鉴点，**不生成调研 Markdown 文件**。

## 特性

- **GitHub 为主**，官方文档 / 论文 / Hugging Face / 博客 / 问答站按需补充
- **硬性链接规则**：每条候选必带完整可点开的 URL，禁止编造
- **权威信号**：stars、维护活跃度、License 等，每条附一句人话解读，不写空话
- **结构化汇报**：先结论再候选；稳定编号 `GH-xx` / `DOC-xx` / `PAPER-xx` / `HF-xx` / `WEB-xx`，方便你点名追问
- **增量再搜**：`深入 xx-xx` / `排除 xx-xx` / `采纳 xx-xx` / `需求改成…再搜`，保留已做的决定

## 安装

> 需要 Cursor 2.4+。

把这个文件夹复制到 Cursor 的 skills 目录：

| 平台 | 全局路径 | 项目路径 |
|------|----------|----------|
| Windows | `%USERPROFILE%\.cursor\skills\project-search\` | `.cursor\skills\project-search\` |
| macOS / Linux | `~/.cursor/skills/project-search/` | `.cursor/skills/project-search/` |

要求：

- 文件夹名必须是 `project-search`，与 `SKILL.md` frontmatter 里的 `name` 一致
- 本 Skill 设置了 `disable-model-invocation: true`：Agent **不会自动调用**，需要你显式触发（说口令或用 `@project-search`）

## 用法

在 Cursor 对话里说：

| 你说 | Skill 做什么 |
|------|--------------|
| `开调研` / `技术调研` / `全网搜类似` / `先搜开源` / `找类似项目` | 走完整调研流程，结果只在对话里交付 |
| `/project_search` / `@project-search` | 同上（显式触发） |
| `深入 GH-02` | 再打开该链接，补强简介和可借鉴点，状态改为"关注" |
| `排除 WEB-01` | 状态改为"排除"，后续排序靠后 |
| `采纳 GH-01` | 状态改为"采纳"，必要时更新建议 |
| `需求改成…再搜` / `再搜…` | 增量再搜，保留已采纳/排除项 |
| `只留 GitHub` / `偏论文` / `只要中文博客` | 本轮收窄来源 |

## 汇报示例

```text
## 需求摘要
（一两句）

## 我的建议
（先看哪 2–3 个 ID，一句话为什么）

## 候选
### GH-01 · owner/repo
- 链接：https://github.com/owner/repo
- 状态：候选
- 权威信号：12.4k stars · 2.1k forks · 近 1 月有提交 — 当主参考更稳
- 这是啥：……
- 为啥值得你看：……
- 建议你抄什么：……
- 别整份照搬：……

## 你可接着说
深入 GH-xx / 排除 WEB-xx / 需求改成…再搜
```

## 与其它 Skill 的边界

| 本 Skill 管 | 不管 |
|-------------|------|
| 全网类似技术调研（GitHub 为主） | 原理课、`LEARNING.md`（教学类 skill 管） |
| 候选筛选、权威信号、借鉴点（对话交付） | 用时预估（进度类 skill 管） |

## 维护

- 版本记录见 [CHANGELOG.md](./CHANGELOG.md)
- 有问题欢迎提 [issue](https://github.com/Atlantic793/cursor-project-search/issues)，也欢迎 PR

## License

[MIT](./LICENSE)
