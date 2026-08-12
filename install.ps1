# 把 project-search 安装到当前用户所有支持 Agent Skills 的目录（Windows PowerShell）
# 用法：.\install.ps1
# 支持：Cursor (.cursor\skills)、Claude Code (.claude\skills)、Codex (.codex\skills)

$ErrorActionPreference = "Stop"

$Src = $PSScriptRoot
$SkillName = "project-search"
$Home = $env:USERPROFILE

function Install-Into {
    param([string]$Target)
    $Dest = Join-Path $Target $SkillName
    New-Item -ItemType Directory -Path $Dest -Force | Out-Null
    Copy-Item -Force (Join-Path $Src "SKILL.md") (Join-Path $Dest "SKILL.md")
    Write-Host "[install] -> $Dest"
}

foreach ($d in @(
    (Join-Path $Home ".cursor\skills"),
    (Join-Path $Home ".claude\skills"),
    (Join-Path $Home ".codex\skills")
)) {
    Install-Into $d
}

Write-Host "[install] done. 在各自的 agent 里说 `"开调研`" 或 `"技术调研`" 即可触发。"
