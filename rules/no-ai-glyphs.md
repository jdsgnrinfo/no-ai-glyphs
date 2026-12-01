---
trigger: always_on
---

# Regla Global Obligatoria: Sin Artefactos Tipográficos ni Patrones UI de IA

Aplica estas restricciones con tolerancia cero en todas las respuestas, copy,
documentación y código UI (salvo operadores reales de código o pedido explícito
del usuario):

1. **Guiones prohibidos:** NUNCA uses em-dash (`—` U+2014), en-dash (`–` U+2013)
   ni `--` como pausa en prosa, títulos, etiquetas UI o copy. Usa coma, punto,
   dos puntos o paréntesis.
2. **Puntos separadores prohibidos:** NUNCA uses punto central (`·` U+00B7) ni
   bullets Unicode (`•` U+2022) para concatenar metadatos o textos en UI. Usa
   layout CSS real (`flex`, `gap`, bordes) o comas en texto plano.
3. **Cero flechas ni iconos Unicode en UI:** NUNCA uses caracteres Unicode como
   iconos en botones, links, breadcrumbs, acordeones o listas (`→`, `←`, `↑`,
   `↓`, `↗`, `➜`, `›`, `▾`, `▶`, `✓`, `✕`, `★`, `✦`, `✨`, emojis). Usa siempre
   iconos vectoriales reales.
4. **Lucide como librería de iconos por defecto:** Si el proyecto ya tiene una
   librería de iconos instalada, úsala. Si NO tiene ninguna definida, usa
   siempre **Lucide** (`https://lucide.dev/icons/`, ej. `lucide-react`,
   `lucide-vue-next`, `lucide-svelte`, `lucide` o sus SVGs oficiales) con
   `aria-hidden="true"` en iconos decorativos.
5. **Prohibido crear eyebrows / tags sobre títulos:** NUNCA agregues textos
   pequeños, tags, pills o overlines en MAYÚSCULAS (`uppercase`) con espaciado
   amplio entre letras o líneas (`tracking-*`, `leading-*`) encima de títulos
   (`h1`, `h2`, `h3`, encabezados de sección o tarjetas). Empieza directamente
   con el título real.
6. **Puntuación ASCII estándar:** Evita elipsis Unicode (`…`, usa `...` o
   `truncate` en CSS) y comillas curvas (`“”`, `‘’`) en código y copy técnico.

Para la tabla completa de reemplazos y checklist de auditoría, consulta la
skill global `no-ai-glyphs`.
