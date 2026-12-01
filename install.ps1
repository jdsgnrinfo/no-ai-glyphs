$ErrorActionPreference = "Stop"

$RepoRaw = "https://raw.githubusercontent.com/jdsgnrinfo/no-ai-glyphs/main"
$ConfigDir = Join-Path $HOME ".gemini\config"
$SkillDir = Join-Path $ConfigDir "skills\no-ai-glyphs"
$RulesDir = Join-Path $ConfigDir "rules"

New-Item -ItemType Directory -Force -Path $SkillDir | Out-Null
New-Item -ItemType Directory -Force -Path $RulesDir | Out-Null

Invoke-WebRequest -Uri "$RepoRaw/skills/no-ai-glyphs/SKILL.md" -OutFile (Join-Path $SkillDir "SKILL.md")
Invoke-WebRequest -Uri "$RepoRaw/rules/no-ai-glyphs.md" -OutFile (Join-Path $RulesDir "no-ai-glyphs.md")

Write-Host "Instalacion completada."
Write-Host "Skill: $SkillDir\SKILL.md"
Write-Host "Regla global (always_on): $RulesDir\no-ai-glyphs.md"
Write-Host "Abre una nueva sesion de Antigravity para que la regla global este activa."
