---
name: factory-anti-slop
description: "Use al construir o revisar cualquier UI de la factory para que NO se vea hecha con IA. Motor de correccion de sesgo (bans de AI-tells, diales de variance/motion/density, estados obligatorios, guardrails de performance) + generador de DESIGN.md por proyecto. Cableado al stack de la factory (Next/Tailwind/shadcn/react-bits), sin dependencias de terceros ni MCP."
category: frontend
risk: safe
source: factory-owned
origin_note: "Reescritura propia. Ingenieria inversa del enfoque anti-slop de google-labs-code/stitch-skills (que a su vez envuelve Leonxlnx/taste-skill). Descartamos Stitch, el Stitch MCP, la cuenta Google y su techo de 350 gen/mes. Nos quedamos solo con la disciplina de diseno, reescrita a nuestro stack y nuestras puertas."
date_added: "2026-07-13"
tags: [frontend, design, ui, anti-slop, factory, design-system]
tools: [claude]
---

# Factory Anti-Slop — que ningun entregable se vea hecho con IA

Objetivo unico: **eliminar los "AI tells"** que delatan una UI generada. El problema
del vibecoding no es que no funcione, es que se ve genérico (fuente Inter, morado
neón, 3 cards iguales, "Elevate your workflow", John Doe). Este skill fuerza
decisiones deterministas y premium ANTES de generar, y las verifica al final.

No es magia de ningun vendor: son 5 palancas de correccion de sesgo, todas nativas
de nuestro stack, cero MCP y cero servicio externo.

## Cuando usarlo

- Al iniciar la fase de diseno (Fase 2-3 del WORKFLOW) de cualquier proyecto web:
  generar el `DESIGN.md` del cliente (Parte A) antes de escribir componentes.
- Al construir o refactorizar cualquier pantalla/seccion: aplicar las directivas
  (Parte B) como reglas de generacion.
- En el gate de calidad/a11y antes de commit: correr el pre-flight (Parte C).

## Cuando NO usarlo

- No sustituye al design system del cliente. El `DESIGN.md` que genera se re-tokeniza
  a la paleta/tipografia del CLIENTE con `design-system-pro` / `ui-ux-pro-max`. Este
  skill da la DISCIPLINA (que banear, que forzar); el cliente da la MARCA.
- No reemplaza los gates. Complementa el gate a11y, `security-review`/`code-review`
  antes de commit, y el manifiesto de tech-requirements.

## Integracion con el stack de la factory (el COMO se ejecuta)

Este skill asume y respeta lo ya sancionado en `design-resources.md`:

- **Animacion por tiers (mas liviano que logre el efecto):** `tw-animate-css` (default,
  0 JS) -> scroll-reveal nativo (`animation-timeline: view()`) -> `framer-motion`
  (skill `motion-framer`) -> `gsap-scrolltrigger` -> `react-bits` (por-proyecto) ->
  `three`/`@react-three/fiber`. No sumar una libreria que duplique un tier.
- **Componentes:** shadcn/ui customizado (nunca default) + react-bits para movimiento
  puntual (regla MIT+Commons Clause: ingrediente, no producto).
- **Iconos:** `@phosphor-icons/react` o `@radix-ui/react-icons`. Nunca emojis. Nunca
  el "egg" SVG ni el user-icon genérico como avatar.
- **Extraccion/auditoria de tokens:** `designlang` (`grade <url>`) y `premium-web-design`.
- **Re-tokenizacion obligatoria:** todo output se lleva a la marca del cliente. El
  cliente nunca debe poder rastrear su sitio a un template o a un default reconocible.

---

# PARTE A — Generador de DESIGN.md (source of truth por proyecto)

Genera un `DESIGN.md` en la raiz del proyecto. Es la fuente unica de verdad de la
identidad visual y de los bans. Todo componente se genera contra este archivo.

## A.1 Diales (traducen "hazlo lindo" en reglas)

Fijar 3 valores 1-10. Baseline de la factory: **VARIANCE 7, MOTION 5, DENSITY 4**
(mas conservador que el 8/6/4 original: priorizamos conversion y a11y sobre lucimiento).
Ajustar segun el brief del cliente, no al reves.

- **VARIANCE** (simetria 1 <-> caos artistico 10): controla layout. >4 banea heroes
  centrados (fuerza split/asimetrico).
- **MOTION** (estatico 1 <-> coreografia cinematica 10): >5 habilita micro-interacciones
  perpetuas y fisica de resorte. Siempre bajo `prefers-reduced-motion`.
- **DENSITY** (galeria airosa 1 <-> cabina de datos 10): >7 banea cards genericas
  (usar `border-t`/`divide-y`/espacio negativo) y fuerza `font-mono` en numeros.

## A.2 Paleta (bans de color)

Cada color: **Nombre descriptivo + Hex + Rol funcional**.

- Maximo 1 acento. Saturacion < 80%.
- BAN "AI Purple/Blue neon": nada de glows morados ni gradientes neon.
- Bases neutras absolutas (Zinc/Slate) + un acento singular de alto contraste
  (Emerald, Electric Blue, Deep Rose, etc.). Una sola paleta; no fluctuar warm/cool.
- Nunca `#000000` puro: usar off-black / Zinc-950 / charcoal.

## A.3 Tipografia (bans de fuente)

- Display: track-tight, escala controlada; jerarquia por peso y color, no por tamano
  gigante. Sin H1 que "gritan".
- Body: leading relajado, max 65ch.
- BAN `Inter` para contextos premium/creativos. Forzar caracter: `Geist`, `Outfit`,
  `Cabinet Grotesk`, `Satoshi`.
- Serif: prohibida en dashboards/software UI. Si es editorial y hace falta, solo
  serifs modernas distintivas (`Fraunces`, `Instrument Serif`, `Editorial New`).
- Dashboard: solo pares sans (`Geist` + `Geist Mono`, o `Satoshi` + `JetBrains Mono`).
- DENSITY > 7: todos los numeros en monospace.

## A.4 Componentes (estados y materialidad)

- Botones: feedback tactil en `:active` (`-translate-y-[1px]` o `scale-[0.98]`).
  Sin glow externo. Sin cursores custom.
- Cards: solo cuando la elevacion comunica jerarquia; sombra tintada al fondo. En
  alta densidad, reemplazar por divisores `border-t` o espacio negativo.
- Inputs: label ARRIBA, helper opcional en markup, error DEBAJO. `gap-2`. Focus ring
  en acento. Sin floating labels.
- Loaders: skeleton con las dimensiones reales del layout. Nunca spinner circular
  generico.
- Empty states: composicion que indica como poblar los datos, no "No data".
- Error states: reporte inline claro.

## A.5 Layout

- Sin elementos superpuestos: cada uno en su zona limpia. Sin stacking absoluto.
- VARIANCE > 4: hero centrado BANEADO -> split 50/50, left-aligned + asset, o
  whitespace asimetrico.
- BAN "3 cards iguales en fila": usar zig-zag 2 columnas, grid asimetrico, o scroll
  horizontal.
- CSS Grid sobre flex-math (`w-[calc(33%-1rem)]` prohibido). Contener con
  `max-w-[1400px] mx-auto` o `max-w-7xl`.
- Full-height: `min-h-[100dvh]`, NUNCA `h-screen` (salto catastrofico en iOS Safari).

## A.6 Responsive (no negociable)

- Mobile-first collapse < 768px: todo multi-columna colapsa a una sola. Cero
  scroll horizontal (fallo critico).
- Headlines con `clamp()`. Body min `1rem`. Tap targets min 44px.
- Gaps de seccion proporcionales: `clamp(3rem, 8vw, 6rem)`.

## A.7 Motion (bajo el tier correcto)

- Elegir el tier mas liviano de `design-resources.md`. Fisica de resorte por defecto
  cuando aplique framer (`type:"spring", stiffness:100, damping:20`); sin easing lineal.
- Animar SOLO `transform` y `opacity`. Nunca `top/left/width/height`. Grano/ruido solo
  en pseudo-elementos `fixed pointer-events-none`.
- Reveals en cascada (stagger), no montar listas de golpe. Todo envuelto en
  `prefers-reduced-motion: no-preference` con contenido visible por defecto.

## A.8 Anti-patrones (los AI tells — codificar como "NUNCA" en el DESIGN.md)

Sin emojis. Sin `Inter`. Sin serif generica. Sin `#000`. Sin glows/neon. Sin acentos
sobresaturados. Sin gradiente de texto en headers grandes. Sin cursores custom. Sin
overlaps. Sin 3 cards iguales. Sin nombres genericos ("John Doe", "Acme", "Nexus").
Sin numeros falsos redondos (`99.99%`, `50%`) -> datos organicos (`47.2%`,
`+57 312 847 1928`). Sin cliches de copy IA ("Elevate", "Seamless", "Unleash",
"Next-Gen") -> verbos concretos. Sin Unsplash roto -> `picsum.photos/seed/<str>/800/600`
o avatares SVG. Sin filler ("Scroll to explore", chevrons que rebotan).

## A.9 Elemento firma (la unica regla AFIRMATIVA — obligatoria)

Todo lo anterior es prohibicion: evita que la UI se vea generada. Pero una pagina puede
pasar TODOS los bans y seguir siendo olvidable. Ausencia de tells != presencia de caracter.

**Cada proyecto declara UN elemento firma**: la cosa por la que se recuerda la pagina, y
por la que un visitante la describe sin decir "una landing". Uno solo. Dos firmas = ninguna.

Criterios (los tres, o no es firma):
- **Memorable:** el visitante lo puede describir de memoria una semana despues.
- **Propio:** nace de la marca/negocio del cliente, no de un catalogo de efectos. Un
  `spotlight-border` puesto porque estaba en la lista NO es firma; es decoracion.
- **Sostenido:** aparece de forma coherente (no un fuego artificial en el hero y nada mas).

Puede vivir en cualquier capa — no tiene que ser movimiento:
- **Movimiento/escena:** hero scroll-scrub (`factory-scroll-world`), kinetic type, reveal fisico.
- **Materialidad:** un tratamiento de foto propio, grano/impresion, un borde o radio anomalo.
- **Tipografia:** una display con caracter usada de forma estructural, no decorativa.
- **Dato/contenido:** una pieza de informacion real del negocio presentada como no la
  presenta nadie mas del sector (el mejor tipo de firma: no se puede copiar sin el negocio).
- **Interaccion:** un gesto unico que hace algo util, no un truco.

Guardia: la firma se declara ANTES de construir (va en el `DESIGN.md`) y se verifica en el
pre-flight. Si no se puede nombrar en una frase, no existe. Si contradice el brief (un
producto que pide sobriedad), la firma es la sobriedad ejecutada con rigor — decirlo explicito.

## A.10 Plantilla de salida (DESIGN.md)

```markdown
# Design System: [Proyecto] — Cliente [X]

## 0. Diales
VARIANCE: n | MOTION: n | DENSITY: n   (baseline factory 7/5/4)

## 1. Atmosfera
[Mood, densidad, variance y motion en lenguaje evocativo pero preciso.]

## 1b. Elemento firma (obligatorio, uno solo)
**[Nombre en una frase]** — [que es, en que capa vive (movimiento/materialidad/tipografia/
dato/interaccion), y POR QUE nace de este negocio y no de un catalogo de efectos.]
Se sostiene en: [donde aparece a lo largo del sitio].

## 2. Paleta y roles
- **[Nombre]** (#XXXXXX) — [rol]   (max 1 acento, sat < 80%, sin neon, sin #000)

## 3. Tipografia
- Display: [fuente] — track-tight, jerarquia por peso
- Body: [fuente] — leading relajado, 65ch
- Mono: [fuente] — numeros/metadata
- Baneadas: Inter (premium), serif en dashboards

## 4. Componentes
[Botones / cards / inputs / loaders / empty / error — shape, sombra, estados]

## 5. Layout
[Grid-first, splits asimetricos, collapse < 768px, max-width, min-h-[100dvh]]

## 6. Motion
[Tier elegido, spring, stagger, prefers-reduced-motion, transform/opacity only]

## 7. Anti-patrones (BANEADOS)
[Lista explicita del A.8, adaptada al cliente]
```

---

# PARTE B — Directivas de ingenieria (bias correction al generar codigo)

Reglas al escribir componentes reales. Complementan `design-vocabulary.md` (el COMO
Tailwind) y `ui-ux-pro-max` (el QUE por tipo de producto).

1. **Verificar dependencias [obligatorio]:** antes de importar cualquier lib
   (`framer-motion`, iconos, etc.) revisar `package.json`. Si falta, emitir el comando
   de instalacion. Nunca asumir que existe. Respetar el TAILWIND VERSION LOCK (no
   sintaxis v4 en proyecto v3; en v4 usar `@tailwindcss/postcss`, no el plugin viejo).
2. **RSC por defecto, interactividad aislada:** Server Components para layout estatico.
   Toda animacion/estado global vive en un Client Component leaf con `'use client'`
   arriba. Estado global solo para evitar prop-drilling profundo, no arbitrario.
3. **Tipografia determinista:** display `text-4xl md:text-6xl tracking-tighter
   leading-none`; body `text-base leading-relaxed max-w-[65ch]` en color secundario.
4. **Performance:** animar solo `transform`/`opacity`; `will-change` con moderacion;
   z-index solo para contextos sistemicos (navbars sticky, modales, overlays), no
   spam de `z-50`. Animaciones perpetuas memoizadas (`React.memo`) y aisladas en su
   propio Client Component microscopico; nunca re-render del padre.
5. **Datos crebles (efecto anti "Jane Doe"):** nombres realistas y contextuales,
   avatares crebles (foto placeholder estable o styling propio), numeros organicos.
6. **Recursos externos:** shadcn/ui SIEMPRE customizado (radii, colores, sombras);
   `picsum.photos` o SVG en vez de Unsplash; iconos phosphor/radix con `strokeWidth`
   global consistente (1.5 o 2.0).
7. **Arsenal creativo (evitar el default generico):** cuando el brief pide caracter,
   tirar de patrones premium — hero asimetrico con fade de imagen, bento 2.0, magnetic
   button, split-screen scroll, kinetic type, spotlight-border card, sticky scroll
   stack. Regla dura: nunca mezclar GSAP/Three con framer en el mismo arbol de
   componente; framer para UI/bento, GSAP/Three aislado para scrolltelling/canvas con
   cleanup estricto en `useEffect`.

---

# PARTE C — Pre-flight (engancha al gate de calidad/a11y antes de commit)

Antes de dar una UI por lista, verificar. Cualquier fallo = no apto hasta corregir.

- [ ] Cero AI tells del A.8 (fuente, color, layout, copy, datos, imagenes).
- [ ] **Elemento firma (A.9) presente, unico y sostenido.** Nombrarlo en una frase sin
      mirar el codigo. Si no sale, o si salen dos, no apto: la UI es correcta pero olvidable.
- [ ] Collapse mobile garantizado (`w-full px-4`, `max-w-7xl mx-auto`); cero scroll H.
- [ ] Full-height con `min-h-[100dvh]`, no `h-screen`.
- [ ] Estados loading / empty / error presentes.
- [ ] Animaciones bajo `prefers-reduced-motion`, contenido visible por defecto,
      solo `transform`/`opacity`, y en el tier mas liviano posible.
- [ ] `useEffect` de animacion con cleanup; perpetuas aisladas y memoizadas.
- [ ] Todo re-tokenizado a la marca del CLIENTE (no default de shadcn/react-bits).
- [ ] Fuente/licencia de cualquier template o componente registrada en el
      01-spec.md / ADR del feature.

## Limitaciones

- Da disciplina de diseno, no garantiza conversion: el brief y el contenido del
  cliente mandan. "Premium" mal aplicado a un producto que pide sobriedad tambien
  es un tell.
- Los valores (fuentes, patrones) son defaults 2026; revisar contra la marca y la
  a11y del proyecto antes de fijarlos.
