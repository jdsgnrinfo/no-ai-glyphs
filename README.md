# no-ai-glyphs

Skill y regla global siempre activa (`always_on`) para agentes de IA (Antigravity, Claude Code, Cursor, Codex y herramientas compatibles con Agent Skills) que elimina con tolerancia cero los tics tipográficos y patrones visuales típicos de interfaces generadas por IA.

## Qué prohíbe y exige

1. **Cero guiones tipográficos de IA:** prohíbe `—` (em-dash), `–` (en-dash) y `--` usados como pausa en prosa, títulos, copy o etiquetas UI. Exige puntuación natural (coma, punto, dos puntos o paréntesis).
2. **Cero puntos centrales y bullets inline:** prohíbe `·` y `•` para concatenar metadatos en UI. Exige layout CSS real (`flex`, `gap`, bordes) o comas en texto plano.
3. **Cero flechas ni iconos Unicode en UI:** prohíbe caracteres Unicode como iconos en botones, enlaces, breadcrumbs, acordeones o listas (`→`, `←`, `↗`, `›`, `▾`, `✓`, `✕`, `★`, `✨`, emojis).
4. **Lucide como librería de iconos por defecto:** si el proyecto ya usa una librería de iconos, la respeta. Si no hay ninguna definida, exige usar siempre [Lucide](https://lucide.dev/icons/) (`lucide-react`, `lucide-vue-next`, `lucide-svelte`, `lucide`, etc.) con `aria-hidden="true"` en iconos decorativos.
5. **Prohibición total de eyebrows o tags en mayúsculas sobre títulos:** evita que la IA agregue textos pequeños, pills o overlines en `uppercase` con `tracking-*` o `leading-*` excesivo encima de `h1`, `h2`, `h3` o encabezados de sección.
6. **Puntuación ASCII estándar:** normaliza elipsis Unicode (`…`) a `...` o `truncate` en CSS, y reemplaza comillas curvas en código y copy técnico.

## Instalación rápida

### Opción 1: Antigravity (Skill + Regla global siempre activa)

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/jdsgnrinfo/no-ai-glyphs/main/install.ps1 | iex
```

**macOS / Linux (Bash):**

```bash
curl -fsSL https://raw.githubusercontent.com/jdsgnrinfo/no-ai-glyphs/main/install.sh | bash
```

Esto instala automáticamente:
- La skill completa en `~/.gemini/config/skills/no-ai-glyphs/SKILL.md`
- La regla global siempre activa (`trigger: always_on`) en `~/.gemini/config/rules/no-ai-glyphs.md`

### Opción 2: Como Plugin de Antigravity

Clona el repositorio directamente en tu carpeta global de plugins de Antigravity:

```bash
git clone https://github.com/jdsgnrinfo/no-ai-glyphs.git ~/.gemini/config/plugins/no-ai-glyphs
```

### Opción 3: Agent Skills CLI (Claude Code, Cursor, Codex, Antigravity, etc.)

```bash
npx skills add jdsgnrinfo/no-ai-glyphs
```

## Estructura del repositorio

```text
no-ai-glyphs/
├── plugin.json                    # Manifiesto de plugin para Antigravity
├── skills/
│   └── no-ai-glyphs/
│       └── SKILL.md               # Skill completa con tablas Unicode y checklist
├── rules/
│   ├── AGENTS.md                  # Regla siempre activa para el modo plugin
│   └── no-ai-glyphs.md            # Regla global always_on independiente
├── install.ps1                    # Instalador global para Windows
├── install.sh                     # Instalador global para macOS / Linux
├── LICENSE
└── README.md
```

## Licencia

MIT
