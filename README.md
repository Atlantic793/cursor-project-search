# project-search（Agent Skill）

开题或做计划前，帮你在**全网**找可借鉴的类似技术/项目/文章，以 **GitHub 开源仓库为主**，文档、论文、模型枢纽、博客、问答站按需补充。结果在对话里交付：链接 + 权威程度 + 可借鉴点，**不生成调研 Markdown 文件**。

## 特性

- **GitHub 为主**，官方文档 / 论文 / Hugging Face / 博客 / 问答站按需补充
- **硬性链接规则**：每条候选必带完整可点开的 URL，禁止编造
- **权威程度**：stars、维护活跃度、License 等，每条附一句人话解读，不写空话
- **结构化汇报**：按关注等级从高到低排序（`最推荐关注` → `推荐关注` → `可关注` → `不推荐关注`）；稳定编号 `GH-xx` / `DOC-xx` / `PAPER-xx` / `HF-xx` / `WEB-xx`，方便你点名追问
- **增量再搜**：`深入 xx-xx` / `排除 xx-xx` / `采纳 xx-xx` / `需求改成…再搜`，保留已做的决定

## 兼容性

遵循 [Agent Skills 开放标准](https://agentskills.io)，支持 Cursor、Claude Code、Codex、Gemini CLI 等遵守该标准的 agent，**同一个 `SKILL.md` 无需改动**。只有一处行为差异：

- **Cursor**：`disable-model-invocation: true` 生效，仅显式口令 / `@project-search` 触发，agent 不会自动调用
- **Claude Code / Codex 等**：忽略该字段，可能按描述自动触发；不想自动触发时用各 agent 自己的配置控制

工具按平台自动适配：GitHub 搜索优先 `gh search repos`（已装 GitHub CLI 时），联网搜索用各平台自带工具（Cursor/Claude Code 的 WebSearch、Codex 的 web_search 等）。

## 安装

### 一键脚本

```bash
# macOS / Linux
bash install.sh

# Windows（PowerShell）
.\install.ps1
```

脚本会复制到当前用户的所有 skills 目录：`~/.cursor/skills`、`~/.claude/skills`、`~/.codex/skills`（在项目里运行还会装到 `.github/skills`）。

### 手动复制

| Agent | 全局路径 | 项目路径 |
|-------|----------|----------|
| Cursor | `~/.cursor/skills/project-search/` | `.cursor/skills/project-search/` |
| Claude Code | `~/.claude/skills/project-search/` | `.claude/skills/project-search/` |
| Codex | `~/.codex/skills/project-search/` | `.codex/skills/project-search/` |
| GitHub Copilot | `~/.copilot/skills/project-search/` | `.github/skills/project-search/` |

要求：

- 文件夹名必须是 `project-search`，与 `SKILL.md` frontmatter 里的 `name` 一致
- 需要网络访问 GitHub 等外部网站；有 `gh` CLI 时 GitHub 搜索更准，没有也不影响

## 用法

在任意 agent 的对话里说：

| 你说 | Skill 做什么 |
|------|--------------|
| `开调研` / `技术调研` / `全网搜类似` / `先搜开源` / `找类似项目` | 走完整调研流程，结果只在对话里交付 |
| `/project_search` / `@project-search` | 同上（显式触发） |
| `深入 GH-02` | 再打开该链接，补强简介和可借鉴点，关注等级提升为"推荐关注" |
| `排除 WEB-01` | 关注等级改为"不推荐关注"，后续排序靠后 |
| `采纳 GH-01` | 关注等级提升为"最推荐关注"，必要时更新建议 |
| `需求改成…再搜` / `再搜…` | 增量再搜，保留已定的关注等级 |
| `只留 GitHub` / `偏论文` / `只要中文博客` | 本轮收窄来源 |

## 汇报示例

```text
## 需求摘要
（一两句）

## 我的建议
（先看哪 2–3 个 ID，一句话为什么）

## 候选
### GH-01 · owner/repo（最推荐关注）
- 链接：https://github.com/owner/repo
- 关注等级：最推荐关注
- 权威程度：12.4k stars · 2.1k forks · 近 1 月有提交 — 当主参考更稳
- 这是啥：……
- 为啥值得你看：……
- 你可以借鉴的部分：……
- 不太值得你借鉴的部分：……

## 你可接着说
深入 GH-xx / 排除 WEB-xx / 需求改成…再搜
```

## 与其它 Skill 的边界

| 本 Skill 管 | 不管 |
|-------------|------|
| 全网类似技术调研（GitHub 为主） | 原理课、`LEARNING.md`（教学类 skill 管） |
| 候选筛选、权威程度、借鉴点（对话交付） | 用时预估（进度类 skill 管） |

## 维护

- 版本记录见 [CHANGELOG.md](./CHANGELOG.md)
- 有问题欢迎提 [issue](https://github.com/Atlantic793/cursor-project-search/issues)，也欢迎 PR

## License

[MIT](./LICENSE)
