# Changelog

## [0.2.0] - 2026-08-12

多 agent 兼容。

- 遵循 [Agent Skills 开放标准](https://agentskills.io)：Cursor / Claude Code / Codex / Gemini CLI 等 32+ 工具通用
- frontmatter 新增 `license: MIT`、`compatibility`、`metadata`（开放标准字段）
- 工具引用通用化：`gh search repos` + 各平台搜索工具（WebSearch / web_search），不再写死 Cursor
- 新增 `install.sh` / `install.ps1` 一键安装到所有 skills 目录
- README 增加多平台安装矩阵与 Cursor 行为差异说明

## [0.1.0] - 2026-08-12

首个开源版本。

- 完整调研工作流：需求确认 → 定搜索轴 → 联网搜（GitHub 为主）→ 候选筛选 → 对话交付
- 口令体系：`开调研` / `技术调研` / `全网搜类似` / `先搜开源` / `找类似项目` / `深入 xx-xx` / `排除 xx-xx` / `采纳 xx-xx` / `需求改成…再搜`
- 硬性链接规则：每条候选必带完整 URL，禁止编造
- 内联 `project-shared/output-voice.md` 为《输出语气规范》，仓库内无外部依赖，复制即用
- License：MIT
