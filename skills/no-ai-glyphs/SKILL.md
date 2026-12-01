---
name: no-ai-glyphs
description: >-
  Eliminates AI-typical typographic tics, Unicode pseudo-icons, decorative
  glyphs, and generic AI UI patterns (such as uppercase tracked eyebrow tags
  above headings) from UI code, microcopy, documentation, and prose. Enforces
  real vector icons (defaulting to Lucide from lucide.dev/icons when no icon
  library is configured) instead of Unicode arrows, bullets, or symbols, and
  bans em-dashes, middle dots, and similar AI writing artifacts. Use whenever
  writing UI components, copy, landing pages, docs, or reviewing generated
  text and interfaces for clean, human-crafted output.
---

# No AI Glyphs, Typographic Hygiene & Anti-AI UI Patterns

Regla de tolerancia cero contra los artefactos tipográficos, caracteres
Unicode usados como iconos falsos, y patrones visuales o de escritura típicos
de interfaces generadas por IA.

## Principios rectores

1. **El texto es texto; los iconos son vectores.** Nunca simules iconos,
   flechas, indicadores de estado ni separadores visuales con caracteres
   Unicode dentro de una interfaz.
2. **Lucide es la librería de iconos por defecto.** Si el proyecto no tiene una
   librería de iconos instalada o definida, usa siempre Lucide
   (`https://lucide.dev/icons/`).
3. **Puntuación humana y sobria.** Escribe con signos estándar (coma, punto,
   dos puntos, paréntesis). Evita recursos tipográficos que delaten texto
   generado automáticamente.
4. **Cero etiquetas decorativas encima de títulos.** Nunca agregues eyebrows,
   kickers, overlines ni tags pequeños en mayúsculas sobre encabezados.

---

## 1. Caracteres y glifos PROHIBIDOS

### 1.1 Guiones tipográficos (Prohibidos en prosa, UI y copy)

| Carácter | Unicode | Nombre | Reemplazo obligatorio |
| :--- | :--- | :--- | :--- |
| `—` | `U+2014` | Em-dash (guion largo) | Usar coma (`,`), punto (`.`), dos puntos (`:`), paréntesis `()` o dividir en dos oraciones. |
| `–` | `U+2013` | En-dash (guion medio) | Usar guion simple `-` o palabras ("a", "hasta") en rangos. Nunca como pausa dramática. |
| `--` | ASCII | Doble guion usado como pausa | Reescribir con puntuación estándar. |

**Regla estricta:** Jamás uses `—` para insertar aclaraciones, subtítulos ni
remates de frase (patrón típico de IA: *"Rápido, seguro — y sin fricción"*).

### 1.2 Puntos centrales y separadores inline (Prohibidos en UI y metadatos)

| Carácter | Unicode | Nombre | Reemplazo obligatorio |
| :--- | :--- | :--- | :--- |
| `·` | `U+00B7` | Middle dot (punto central) | Layout real con CSS (`gap`, `flex`, bordes sutiles, badges) o comas en texto plano. |
| `•` | `U+2022` | Bullet Unicode inline | Listas semánticas (`<ul><li>`) o separación por layout/espaciado, nunca pegado en strings. |
| `‣`, `◦`, `▪`, `▫` | Varios | Viñetas Unicode | Listas HTML/Markdown estándar o iconos vectoriales si es UI. |

**Regla estricta:** Prohibido concatenar metadatos como `"Hace 2h · Madrid · 5 min"`
o `"Plan Pro • $19"`. Usa elementos HTML independientes con espaciado o
divisores estilizados mediante CSS.

### 1.3 Flechas y chevrons Unicode (PROHIBIDOS como iconos en UI)

| Caracteres prohibidos | Categoría | Reemplazo obligatorio |
| :--- | :--- | :--- |
| `→`, `←`, `↑`, `↓`, `↗`, `↘`, `↙`, `↖`, `↔`, `↕` | Flechas Unicode | Icono vectorial de Lucide (`ArrowRight`, `ArrowUpRight`, `ArrowLeft`, etc.). |
| `➜`, `➔`, `➤`, `➢`, `➣`, `⟶`, `⟵`, `⇒`, `⇐` | Flechas gruesas/dobles | Icono vectorial de la librería del proyecto o Lucide. |
| `›`, `‹`, `»`, `«`, `▸`, `▾`, `▴`, `◂`, `▶`, `▼`, `⌃`, `⌄` | Chevrons y triángulos | Icono vectorial (`ChevronRight`, `ChevronDown`, `Play`, etc.). |

**Regla estricta:** Nunca pongas flechas Unicode dentro de botones
(`"Continuar →"`), enlaces (`"Ver más ↗"`), breadcrumbs (`"Inicio › Perfil"`),
acordeones (`"Detalles ▾"`) ni paginación (`"← Anterior"`). Siempre renderiza
un componente de icono vectorial alineado con `inline-flex items-center gap-*`.

### 1.4 Símbolos de estado, estrellas y emojis decorativos (Prohibidos como UI)

| Caracteres prohibidos | Categoría | Reemplazo obligatorio |
| :--- | :--- | :--- |
| `✓`, `✔`, `✕`, `✖`, `✗`, `✘` | Checks y cruces Unicode | Icono vectorial (`Check`, `X`) con color y tamaño controlados. |
| `★`, `☆`, `✦`, `✧`, `❖`, `◆`, `◇`, `●`, `○` | Estrellas y formas | Icono vectorial (`Star`, etc.) o indicador CSS (`rounded-full`). |
| `⚠`, `ℹ`, `⚡`, `✨`, `🔥`, `🚀`, `💡`, `✅`, `❌` | Emojis como iconos UI | Iconos vectoriales consistentes. En documentación o copy profesional, omitir salvo pedido explícito del usuario. |

### 1.5 Otros artefactos tipográficos

| Carácter | Unicode | Regla |
| :--- | :--- | :--- |
| `…` | `U+2026` | Prohibido. Usar `...` en texto o `text-overflow: ellipsis` (`truncate`) en UI. |
| `“ ”`, `‘ ’` | `U+201C/D/8/9` | Prohibidas en código, JSX, JSON y copy técnico. Usar comillas rectas `"` y `'`. |
| `\u00A0` | `U+00A0` | Evitar espacios duros innecesarios inyectados en strings normales. |

---

## 2. Política obligatoria de iconos vectoriales (Lucide por defecto)

Cuando una interfaz requiera una flecha, chevron, check, cierre, estrella,
alerta o cualquier indicador visual:

1. **Verificar si el proyecto ya tiene una librería de iconos:** Revisa
   `package.json` (o archivo de dependencias del stack). Si ya existe una
   librería configurada y en uso en el proyecto (por ejemplo `@heroicons/react`,
   `@tabler/icons-react`, `phosphor-react`, `SF Symbols`, etc.), respeta y
   continúa usando esa misma librería.
2. **Librería por defecto OBLIGATORIA: Lucide (`https://lucide.dev/icons/`):**
   Si el proyecto **NO** tiene ninguna librería de iconos seleccionada o
   instalada, **siempre** se debe elegir e instalar Lucide según el framework:
   - React / Next.js: `lucide-react`
   - Vue / Nuxt: `lucide-vue-next`
   - Svelte: `lucide-svelte`
   - Angular: `lucide-angular`
   - Astro / Vanilla HTML / JS: `lucide` o `lucide-static` (o SVG oficial
     tomado de `https://lucide.dev/icons/`)
   - Flutter: `lucide_icons` / `lucide_icons_flutter`
3. **Prohibido improvisar caracteres Unicode o emojis** aunque falte instalar
   la dependencia: instala Lucide o usa sus iconos SVG oficiales.
4. **Accesibilidad:** Todo icono decorativo junto a texto debe llevar
   `aria-hidden="true"`. Todo botón de solo icono debe llevar `aria-label`.
5. **Alineación:** Usa siempre `inline-flex items-center gap-*` y tamaños
   explícitos (`size={16}` o `className="size-4"`).

---

## 3. Patrones UI típicos de IA PROHIBIDOS

### 3.1 Tags / Eyebrows / Overlines encima de títulos (PROHIBIDO SIN EXCEPCIÓN)

Está **estrictamente prohibido** crear o usar el patrón típico de IA que coloca
una pequeña etiqueta, tag, pill o texto de categoría justo encima de un título
(`<h1>`, `<h2>`, `<h3>`, encabezados de sección o tarjetas) con características
como:

- Letra pequeña (`text-xs`, `text-[10px]`, `text-[11px]`, `font-size: 0.75rem`).
- Texto en MAYÚSCULAS (`uppercase`, `text-transform: uppercase`).
- Espaciado amplio entre letras (`tracking-widest`, `tracking-wider`,
  `tracking-[0.15em]`, `letter-spacing` elevado) o separación excesiva entre
  líneas (`leading-loose`, `leading-relaxed` forzado).
- Ejemplos PROHIBIDOS que NUNCA deben generarse:
  - `<span className="text-xs uppercase tracking-widest text-muted-foreground">CARACTERÍSTICAS</span>` seguido de `<h2>...</h2>`
  - `<div className="inline-flex rounded-full text-xs uppercase tracking-wider">NUEVA VERSIÓN 2.0</div>` encima del título hero.
  - Cualquier overline/kicker decorativo en mayúsculas colocado sobre el
    título principal o sobre encabezados de sección.

**Cómo hacerlo correctamente:**
- Empieza la sección directamente con el título real (`<h1>`, `<h2>`, `<h3>`),
  apoyándote en jerarquía tipográfica clara (tamaño, peso, contraste y
  espaciado del layout) en lugar de agregar etiquetas decorativas arriba.
- Solo se permite texto o metadata superior si el usuario lo solicita de forma
  explícita (y aun en ese caso, evitar el estilo genérico en mayúsculas con
  tracking exagerado).

### 3.2 Clichés de redacción con símbolos

- **Prohibido:** `✨ **Velocidad** — Tu sitio carga en milisegundos.`
- **Correcto:** `Velocidad: tu sitio carga en milisegundos.` (o título y
  descripción separados en el componente UI con icono de Lucide).
- **Prohibido:** `Diseño limpio · Código modular · Listo para producción`
- **Correcto:** Lista estructurada o elementos separados con `gap`.
- **Prohibido:** `Comenzar ahora →`
- **Correcto:** `<button className="inline-flex items-center gap-2">Comenzar ahora <ArrowRight className="size-4" aria-hidden="true" /></button>`

---

## 4. Excepciones permitidas (Cero falsos positivos)

Estas reglas **NO** deben romper sintaxis válida ni requerimientos explícitos:

1. **Operadores de lenguaje:** `=>`, `->`, `!=`, `--flag`, `/* ... */` en
   código fuente, CLI o consultas SQL.
2. **Notación matemática o científica real:** Cuando el usuario pida fórmulas
   matemáticas, lógica formal o diagramas técnicos en texto puro.
3. **Pedido explícito del usuario:** Si el usuario pide expresamente incluir un
   carácter específico, un emoji concreto o un elemento de UI particular.
4. **Archivos de terceros / `node_modules` / lockfiles:** Nunca modificar ni
   auditar dependencias externas.

---

## 5. Protocolo de verificación obligatoria (Antes de entregar)

Antes de finalizar cualquier respuesta que genere texto, copy o código UI,
ejecuta esta verificación sobre los archivos creados o modificados:

1. **Escaneo de guiones:** ¿Hay algún `—` (`U+2014`) o `–` (`U+2013`) en prosa,
   strings JSX, labels o documentación? Si existe, elimínalo y reescribe.
2. **Escaneo de puntos centrales:** ¿Hay algún `·` (`U+00B7`) o `•` (`U+2022`)
   usado como separador inline? Si existe, reemplázalo por layout CSS o texto
   natural.
3. **Escaneo de flechas y glifos Unicode:** ¿Hay algún `→`, `←`, `↗`, `›`, `▾`,
   `✓`, `✕`, `★`, `✨` dentro de componentes UI, botones, links o listas? Si
   existe, reemplázalo por un icono vectorial de la librería del proyecto o de
   Lucide (`https://lucide.dev/icons/`).
4. **Escaneo de eyebrows/tags sobre títulos:** ¿Se creó algún texto pequeño en
   mayúsculas (`uppercase`) con mucho espaciado (`tracking-*` / `leading-*`)
   encima de un título o encabezado? Si existe, elimínalo por completo.
5. **Escaneo de puntuación:** ¿Hay `…` Unicode o comillas curvas `“”` en código
   o copy? Si existe, normaliza a ASCII estándar (`...`, `"`).
6. **Revisión de naturalidad:** Lee el copy final; debe sonar directo, humano y
   libre de adornos artificiales.
