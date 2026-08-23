---
name: factory-anti-slop-decks
description: "Use al disenar o revisar cualquier presentacion de la factory (pptx, Google Slides, HTML/reveal) para que NO se vea hecha con IA. Motor de correccion de sesgo para decks: mata la sopa de bullets con estructura asercion-evidencia, fija diales (density/motion/variance), banea los tells de deck generado, exige un elemento firma y genera el DECK.md por proyecto. Cableado a los motores de la factory (pptx-official html2pptx/OOXML, google-slides-automation, frontend-slides) y a la disciplina de factory-anti-slop."
category: design
risk: safe
source: factory-owned
origin_note: "Extension de factory-anti-slop al medio presentacion. Misma filosofia (5 palancas de correccion de sesgo + elemento firma), reescrita para el lenguaje de la diapositiva: una idea por lamina, asercion-evidencia (Alley) en vez de titulo + bullets, y data-ink en las graficas. Sin dependencias de terceros ni MCP; produce con los motores ya sancionados."
date_added: "2026-08-04"
tags: [design, presentations, decks, pptx, google-slides, anti-slop, factory, design-system]
tools: [claude]
---

# Factory Anti-Slop Decks — que ninguna presentacion se vea hecha con IA

Objetivo unico: **eliminar los "AI tells" del deck generado**. Una presentacion hecha
con IA se delata sola: cada lamina es un titulo + 4 bullets, portada con gradiente
azul y titulo centrado gigante, el mismo layout 20 veces, iconos-emoji, graficas con
la paleta arcoiris de Excel, una lamina "Gracias / Preguntas?" vacia. Funciona, pero
grita "plantilla". Este skill fuerza decisiones deterministas y premium ANTES de
generar, y las verifica al final.

No es magia de ningun vendor: son las mismas 5 palancas de `factory-anti-slop`,
traducidas al lenguaje de la diapositiva, cero MCP y cero servicio externo.

## Cuando usarlo

- Al arrancar cualquier deck (pitch, propuesta, reporte, keynote, onboarding): generar
  el `DECK.md` (Parte A) antes de tocar una lamina.
- Al construir o refactorizar laminas: aplicar las directivas (Parte B) como reglas de
  generacion, sea el motor pptx, Google Slides o HTML.
- En el gate de calidad antes de entregar: correr el pre-flight (Parte C).

## Cuando NO usarlo

- No sustituye la marca del cliente. El `DECK.md` se re-tokeniza a la paleta/tipografia
  del cliente (si el proyecto ya tiene `DESIGN.md` web, HEREDA de ahi: el deck es la
  misma marca en otro medio, no una identidad nueva).
- No reemplaza el contenido. Un deck con estructura impecable y cero sustancia sigue
  siendo malo. Este skill da la FORMA que no estorba al mensaje, no el mensaje.
- Presentacion tipo "documento leido en voz alta" (mucho texto por lamina, para enviar
  y no presentar) es un anti-patron aparte: si el entregable es para LEER, es un
  documento; usar `factory-anti-slop-docs`.

## Integracion con el stack de la factory (el COMO se ejecuta)

- **Motor pptx (default para entregable .pptx):** skill `pptx-official`, workflow
  **html2pptx** para crear desde cero (posicionamiento exacto via HTML), u OOXML/unpack
  cuando se edita una plantilla del cliente.
- **Google Slides:** skill `google-slides-automation` cuando el cliente vive en Google
  Workspace y quiere editar/colaborar.
- **HTML/scrollytelling (deck web, no archivo):** `frontend-slides` (reveal.js) o el
  stack de la factory (Next/Tailwind) si es un deck-como-pagina. Aplica ademas
  `factory-anti-slop` (web) y, si hay hero cinematico, `factory-scroll-world`.
- **Disciplina base:** hereda TODO `factory-anti-slop` en paleta, tipografia, color,
  motion y datos crebles. Lo de abajo son solo las reglas ESPECIFICAS del deck.

---

# PARTE A — Generador de DECK.md (source of truth por presentacion)

Genera un `DECK.md` en la carpeta del proyecto. Fuente unica de la identidad del deck
y de los bans. Toda lamina se genera contra este archivo.

## A.1 Diales (traducen "hazlo lindo" en reglas)

Fijar 3 valores 1-10. Baseline factory para decks: **DENSITY 3, MOTION 4, VARIANCE 6**.
El deck es mas AIROSO que la web (una idea por lamina), con menos motion (la transicion
no debe competir con quien habla) y variance media-alta (romper la plantilla unica).

- **DENSITY** (una idea por lamina 1 <-> cabina de datos 10): en deck presentado, casi
  siempre <= 4. >6 solo en deck-para-leer (y ahi cuestionar si no es un documento).
  Gobierna el techo de palabras (A.4).
- **MOTION** (estatico 1 <-> build cinematico 10): >5 habilita builds por fragmento
  (aparecer punto a punto) y transiciones de continuidad. Nunca transiciones de vendor
  (cube, morph gratuito, page-curl). Siempre respeta `prefers-reduced-motion` en HTML.
- **VARIANCE** (una plantilla 1 <-> cada lamina distinta 10): >4 BANEA el layout unico
  repetido; fuerza rotar entre los arquetipos de A.5. >7 empieza a costar coherencia:
  subir solo en decks editoriales/keynote.

## A.2 Estructura narrativa (la palanca #1 del deck, la que no tiene la web)

El tell mayor NO es visual, es estructural: **titulo generico + lista de bullets**. Se
mata con una decision de arquitectura, no de color.

- **Asercion-evidencia (Alley), obligatorio:** el titulo de la lamina es una FRASE
  COMPLETA que afirma el punto ("Las ventas cayeron 18% por el corte de inventario"),
  no una etiqueta ("Ventas"). El cuerpo es la EVIDENCIA VISUAL de esa frase (una
  grafica, una imagen, un dato grande), no la misma frase troceada en bullets.
- **Una idea por lamina.** Si una lamina tiene dos aserciones, son dos laminas.
- **Arco, no pila:** el deck cuenta algo (situacion -> tension -> resolucion / pregunta
  -> respuesta -> implicacion). No es un volcado de secciones. La secuencia de titulos,
  leida sola, ya debe contar la historia (test del "titulo-solo").
- **BAN bullet soup:** listas de bullets como contenido primario de la lamina. Un bullet
  se permite solo cuando son items GENUINAMENTE paralelos y escaneables (3-5 max), nunca
  como parrafo troceado ni como relleno.
- **BAN laminas-cascaron:** "Agenda" que solo lista lo que viene, "Gracias/Preguntas?"
  vacia, "Introduccion" que no afirma nada. El cierre lleva UNA accion concreta (A.5).

## A.3 Color, tipografia, materialidad (heredado, con matices de deck)

- **Hereda `factory-anti-slop`:** 1 acento (sat < 80%), bases neutras, sin morado/neon,
  nunca `#000` puro, sin emojis, sin `Inter` en contexto premium, jerarquia por peso y
  color. Si hay `DESIGN.md` del cliente, el deck usa ESA paleta y tipografia.
- **Escala de deck:** el texto se lee a 3 metros. Titulo de lamina grande de verdad;
  cuerpo minimo generoso (nunca 12pt de relleno). Jerarquia por tamano AQUI si es
  legitima (a diferencia de la web): titulo >> subtitulo >> nota.
- **Contraste AA sobre el fondo real de proyeccion.** Texto sobre foto full-bleed solo
  con velo/scrim solido que garantice contraste; nunca texto claro flotando sobre imagen
  con zonas claras.
- **Iconos:** phosphor/radix con stroke consistente, o ninguno. Nunca emojis como
  vinetas. Nunca clipart ni el set de iconos default del vendor.

## A.4 Techo de contenido por lamina (regla dura)

- DENSITY <= 4: maximo ~1 asercion (titulo) + 1 elemento de evidencia. Si el titulo pasa
  de ~15 palabras, es dos ideas.
- Nada de parrafos en la lamina presentada. El detalle va a las NOTAS DEL ORADOR
  (speaker notes), no a la diapositiva. Los motores soportan notas: usarlas.
- Numeros como protagonista: un dato grande (`font-mono`, alto contraste) vale mas que
  una frase que lo describe. Cifras organicas y reales (heredado: nada de 99.9%).

## A.5 Arquetipos de lamina (romper la plantilla unica)

Definir un sistema de 5-8 arquetipos y ROTAR entre ellos. Un deck de un solo molde es
el tell de VARIANCE 1. Arquetipos base:

- **Cover:** titulo afirmativo + una sub-linea real (no "Presentado por" generico), un
  ancla visual propia. Sin gradiente de vendor.
- **Section divider:** cambio de color/lamina que marca capitulo; corto, respira.
- **Asercion-evidencia:** titulo-frase + 1 grafica/imagen/diagrama. El caballo de batalla.
- **Big number / stat:** un dato dominante a pantalla, con su fuente en pie pequeno.
- **Quote / testimonio:** cita real atribuida a persona real. Sin comillas gigantes decorativas.
- **Comparacion:** antes/despues, A vs B, en dos zonas limpias (no "3 cards iguales").
- **Diagrama / flujo:** hecho a mano con cajas y conectores propios; NUNCA SmartArt.
- **Cierre con accion:** UNA proxima accion concreta (que hace la audiencia ahora), no
  "Gracias". Datos de contacto reales si aplica.

## A.6 Graficas y tablas (data-ink, el tell tecnico del deck)

- **Sin chartjunk:** nada de 3D, sombras, pie 3D, degradados en barras, gridlines
  gruesas, leyendas cuando se puede etiquetar directo la serie.
- **Paleta de datos = la del deck** (secuencial/categorica derivada del acento), NO el
  arcoiris default de Excel/Sheets/Chart.js.
- **Etiquetado directo** sobre la serie/barra; el ojo no debe saltar a una leyenda.
- **Una grafica dice una cosa:** el titulo de la lamina ya dice QUE ver en la grafica.
- **Tablas:** sin bordes-caja por celda; usar `border-t`/divisores, alinear numeros a la
  derecha en mono, resaltar solo la fila/celda que importa.

## A.7 Motion (bajo el tier correcto)

- Transicion default: corte o fundido corto. Builds por fragmento solo para revelar en
  el orden del discurso (aparece el punto cuando el orador lo dice), no por adorno.
- Sin transiciones de vendor (cube, morph automatico, page-curl, "sparkle").
- En deck HTML: heredar A.7 de `factory-anti-slop` (solo `transform`/`opacity`,
  `prefers-reduced-motion`, tier mas liviano).

## A.8 Anti-patrones (los AI tells del deck — codificar como "NUNCA" en el DECK.md)

Sin titulo + 4 bullets como molde. Sin bullet soup. Sin la misma lamina repetida. Sin
portada de gradiente azul con titulo centrado gigante. Sin "Agenda"/"Gracias"/"Preguntas?"
vacias. Sin emojis de vineta. Sin SmartArt ni clipart. Sin graficas 3D ni paleta arcoiris.
Sin stock foto generica con texto ilegible encima. Sin parrafos en la lamina (van a
notas). Sin `Inter`/Calibri/Arial default. Sin numeros redondos falsos. Sin cliches de
copy IA ("Elevate", "Seamless", "Unlock", "Next-Gen", "En el mundo actual"). Sin la
plantilla default del vendor sin transformar. Sin lamina de "Team" con avatares stock y
"John Doe".

## A.9 Elemento firma (la unica regla AFIRMATIVA — obligatoria)

Igual que en web: pasar todos los bans evita que el deck se vea generado, pero no lo hace
memorable. **Cada deck declara UN elemento firma**: el recurso por el que se recuerda la
presentacion. Uno solo. Dos firmas = ninguna.

Criterios (los tres): **memorable** (se describe de memoria una semana despues), **propio**
(nace del contenido/negocio, no de un catalogo de efectos) y **sostenido** (aparece de
forma coherente a lo largo del deck, no un fuego artificial en la portada).

Puede vivir en cualquier capa:
- **Dato:** una cifra real del negocio presentada como no la presenta nadie del sector
  (el mejor tipo: no se copia sin el negocio).
- **Sistema visual:** un tratamiento de lamina, un motivo grafico o una rejilla propia
  que hilvana todo el deck.
- **Tipografia:** una display con caracter usada estructuralmente en cada divider.
- **Secuencia:** un recurso narrativo que vuelve (un contador, un mapa que se completa,
  un "antes" que se va resolviendo lamina a lamina).

Guardia: se declara en el `DECK.md` ANTES de construir y se verifica en el pre-flight. Si
no se nombra en una frase, no existe.

## A.10 Plantilla de salida (DECK.md)

```markdown
# Deck: [Titulo] — Cliente [X] — [proposito: pitch/propuesta/reporte]

## 0. Diales
DENSITY: n | MOTION: n | VARIANCE: n   (baseline deck 3/4/6)

## 1. Formato y motor
Aspecto: 16:9 | Motor: pptx (html2pptx) / Google Slides / HTML(reveal)
Hereda marca de: [DESIGN.md del cliente | identidad nueva declarada abajo]

## 2. Arco narrativo (test titulo-solo)
[La secuencia de titulos-frase, leida sola, cuenta la historia. Listar los titulos.]

## 3. Elemento firma (obligatorio, uno solo)
**[Nombre en una frase]** — [que es, en que capa vive, por que nace de este contenido.]
Se sostiene en: [donde reaparece a lo largo del deck].

## 4. Paleta y tipografia
- Acento (#XXXXXX) + neutras | Display: [fuente] | Body: [fuente] | Mono: [fuente]
- Paleta de datos derivada del acento (no arcoiris)

## 5. Sistema de arquetipos
[Los 5-8 arquetipos que se usaran y cuando; regla de rotacion]

## 6. Graficas
[Tipo por dato, etiquetado directo, sin chartjunk, paleta de datos]

## 7. Anti-patrones (BANEADOS)
[Lista del A.8 adaptada a este deck]
```

---

# PARTE B — Directivas de produccion (por motor)

Reglas al generar el deck real. Elegir motor segun el entregable pedido.

1. **pptx desde cero -> html2pptx (`pptx-official`).** Maquetar cada lamina en HTML con
   posicionamiento exacto y convertir. Declarar el approach de diseno ANTES de codear
   (lo pide el propio skill). 16:9, margenes de seguridad, contenido dentro del area util.
2. **pptx sobre plantilla del cliente -> OOXML/unpack (`pptx-official`).** Leer
   `ppt/theme/theme1.xml` (colores/fuentes) y respetar la marca; nunca encima un tema
   ajeno. Editar el XML, no rehacer.
3. **Google Slides -> `google-slides-automation`.** Cuando el cliente colabora en
   Workspace. Mismas reglas A.2-A.9; cuidar que la fuente exista en Google Fonts.
4. **HTML/reveal -> `frontend-slides` + `factory-anti-slop`.** Deck-como-pagina o para
   proyectar desde navegador. Solo `transform`/`opacity`, `prefers-reduced-motion`.
5. **Speaker notes SIEMPRE:** el detalle que no cabe en la lamina va a notas del orador,
   no a la diapositiva. Los tres motores lo soportan.
6. **Verificar fuentes/deps antes de usar** (heredado): si la fuente no esta embebida o
   disponible en el motor, cae a la de sistema y rompe la marca. Confirmar disponibilidad.
7. **Datos crebles** (heredado): cifras organicas, nombres reales, fuentes citadas en pie.
8. **Re-tokenizacion:** si existe `DESIGN.md` del cliente, el deck usa esa paleta,
   tipografia y elemento firma en clave-deck. El cliente no debe poder rastrear su deck a
   una plantilla ni a un default reconocible del vendor.

---

# PARTE C — Pre-flight (gate de calidad antes de entregar)

Cualquier fallo = no apto hasta corregir.

- [ ] **Test titulo-solo:** leidos en fila, los titulos-frase cuentan la historia (A.2).
- [ ] Cero titulo + bullets como molde; cero bullet soup; una idea por lamina.
- [ ] Cero laminas-cascaron (Agenda vacia, Gracias/Preguntas, Intro sin asercion).
- [ ] **Elemento firma (A.9) presente, unico y sostenido.** Nombrarlo en una frase.
- [ ] VARIANCE cumplida: se rota entre arquetipos, no hay una plantilla repetida.
- [ ] Techo de contenido por lamina respetado; el detalle esta en speaker notes.
- [ ] Graficas sin chartjunk, con paleta de datos del deck y etiquetado directo (A.6).
- [ ] Contraste AA sobre el fondo real; texto sobre foto con scrim; nunca ilegible.
- [ ] Cero AI tells del A.8 (portada, iconos, SmartArt, copy, stock, numeros).
- [ ] Cerrar con UNA accion concreta, no "Gracias".
- [ ] Todo re-tokenizado a la marca del cliente (no default del vendor).

## Limitaciones

- Da disciplina de forma, no garantiza que el argumento convenza: el contenido manda.
- Una idea por lamina puede subir el conteo de laminas; esta bien, un deck denso de leer
  no es un buen deck de presentar. Si el entregable es para LEER, es un documento.
- Los defaults (arquetipos, tiers) son 2026; revisar contra la marca y la accesibilidad
  del proyecto antes de fijarlos.
