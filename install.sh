#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/jdsgnrinfo/no-ai-glyphs/main"
CONFIG_DIR="${HOME}/.gemini/config"
SKILL_DIR="${CONFIG_DIR}/skills/no-ai-glyphs"
RULES_DIR="${CONFIG_DIR}/rules"

mkdir -p "${SKILL_DIR}" "${RULES_DIR}"

curl -fsSL "${REPO_RAW}/skills/no-ai-glyphs/SKILL.md" -o "${SKILL_DIR}/SKILL.md"
curl -fsSL "${REPO_RAW}/rules/no-ai-glyphs.md" -o "${RULES_DIR}/no-ai-glyphs.md"

echo "Instalacion completada."
echo "Skill: ${SKILL_DIR}/SKILL.md"
echo "Regla global (always_on): ${RULES_DIR}/no-ai-glyphs.md"
echo "Abre una nueva sesion de Antigravity para que la regla global este activa."
