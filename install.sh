#!/usr/bin/env bash
# 把 project-search 安装到当前用户所有支持 Agent Skills 的目录
# 用法：bash install.sh
# 支持：Cursor (.cursor/skills)、Claude Code (.claude/skills)、
#       Codex (.codex/skills)、GitHub Copilot (.github/skills 项目级)

set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="project-search"

log() { printf '[install] %s\n' "$*"; }

install_into() {
  local target="$1"
  mkdir -p "$target/$SKILL_NAME"
  cp "$SRC_DIR/SKILL.md" "$target/$SKILL_NAME/SKILL.md"
  log "installed -> $target/$SKILL_NAME"
}

# 全局目录（按当前用户主目录）
HOME_DIR="${HOME:-$HOME}"
for d in "$HOME_DIR/.cursor/skills" "$HOME_DIR/.claude/skills" "$HOME_DIR/.codex/skills"; do
  if [[ -d "$d" || "$(basename "$d")" == ".cursor"* ]]; then
    # 目标目录不存在时也创建，让用户在任何 agent 里都能直接用
    install_into "$d"
  fi
done

# 若在项目里运行，也装到项目级 .github/skills（GitHub Copilot 支持）
if [[ -d .git ]]; then
  install_into ".github/skills"
fi

log "done. 在各自的 agent 里说 \"开调研\" 或 \"技术调研\" 即可触发。"
