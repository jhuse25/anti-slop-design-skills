# Anti-Slop Design Skills installer (Windows PowerShell)
# Copies skills\ and agents\ into your Claude Code config dir (~\.claude by default).
# Override the target with:  .\install.ps1 -ClaudeHome "C:\path\to\.claude"
param(
  [string]$ClaudeHome = (Join-Path $HOME ".claude")
)
$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsDst = Join-Path $ClaudeHome "skills"
$AgentsDst = Join-Path $ClaudeHome "agents"

Write-Host "Anti-Slop Design Skills -> $ClaudeHome"
New-Item -ItemType Directory -Force -Path $SkillsDst, $AgentsDst | Out-Null

$copied = 0
Get-ChildItem -Directory (Join-Path $ScriptDir "skills") | ForEach-Object {
  $name = $_.Name
  $dest = Join-Path $SkillsDst $name
  if (Test-Path $dest) { Write-Host "  overwrite skill: $name" } else { Write-Host "  install   skill: $name" }
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse $_.FullName $dest
  $copied++
}

Get-ChildItem -File -Filter *.md (Join-Path $ScriptDir "agents") | ForEach-Object {
  $name = $_.Name
  $dest = Join-Path $AgentsDst $name
  if (Test-Path $dest) { Write-Host "  overwrite agent: $name" } else { Write-Host "  install   agent: $name" }
  Copy-Item -Force $_.FullName $dest
  $copied++
}

Write-Host ""
Write-Host "Done. Installed/updated $copied item(s)."
Write-Host "Skills are available now. Agents become dispatchable on your next Claude Code session."
Write-Host "Optional: paste docs\claude-md-snippet.md into your CLAUDE.md to wire the workflow."
