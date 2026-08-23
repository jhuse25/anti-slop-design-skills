---
name: factory-anti-slop-docs
description: "Use al redactar o revisar cualquier documento de la factory (docx, Google Docs, PDF, informe, propuesta, memo) para que NO se lea ni se vea hecho con IA. Motor de correccion de sesgo para documentos: mata la forma-ensayo-de-ChatGPT con estructura BLUF/piramide, poda el bold-bombing y los cliches conectores, fija la disciplina prosa-vs-lista, define una tipografia editorial real, exige un elemento firma y genera el DOC.md por proyecto. Cableado a los motores de la factory (docx-official docx-js/OOXML, google-docs-automation, pdf-official)."
category: design
risk: safe
source: factory-owned
origin_note: "Extension de factory-anti-slop al medio documento. Cubre dos capas que la IA delata: la ESTRUCTURA/VOZ (intro que repite el prompt, bold en todo, 'Furthermore', bullets para todo, conclusion que resume) y el DISENO EDITORIAL (Calibri 11 default, tablas de bordes-caja, cero jerarquia). Respeta el estilo de output de Juanse (sin em-dashes, comillas rectas) para el texto propio, y aplica anti-slop de voz para el texto de cliente. Sin MCP; produce con los motores ya sancionados."
date_added: "2026-08-04"
tags: [design, documents, docx, google-docs, writing, anti-slop, factory, design-system]
tools: [claude]
---

# Factory Anti-Slop Docs — que ningun documento se lea ni se vea hecho con IA

Objetivo doble: **eliminar los "AI tells" del documento generado** en sus DOS capas.
Un documento hecho con IA se delata por como esta ESCRITO (intro que repite la
pregunta, todo en **negrita**, "Furthermore/Moreover", bullets para todo, "En
conclusion" que resume lo dicho) y por como se VE (Calibri 11 a una columna, titulos
sin jerarquia, tablas de bordes-caja, cero aire). Este skill fuerza estructura, voz y
diseno editorial deterministas ANTES de escribir, y los verifica al final.

Misma filosofia que `factory-anti-slop`: correccion de sesgo + elemento firma, aqui
sobre la palabra y la pagina. Cero MCP, cero servicio externo.

## Cuando usarlo

- Al arrancar cualquier documento (propuesta, informe, memo, one-pager, whitepaper,
  contrato-borrador, caso de estudio): generar el `DOC.md` (Parte A) antes de escribir.
- Al redactar o refactorizar secciones: aplicar las directivas de voz (Parte B1) y de
  diseno editorial (Parte B2).
- En el gate de calidad antes de entregar: correr el pre-flight (Parte C).

## Cuando NO usarlo

- No sustituye la sustancia. Un documento bien maquetado sin contenido real sigue siendo
  vacio. Este skill da forma y voz que no estorban al mensaje.
- No es para texto que se PRESENTA (mucho titulo, poca prosa, proyectado): eso es un
  deck, usar `factory-anti-slop-decks`.
- Documentos legales/regulados: la VOZ anti-slop aplica, pero la estructura la manda la
  norma/plantilla legal; no imponer BLUF sobre un contrato. Coordinar con el skill/agente
  legal correspondiente.

## Dos reglas de estilo segun de quien es el texto

- **Texto propio de la factory / de Juanse** (memos internos, STATUS, notas): respeta las
  reglas de formato de Juanse (sin em-dashes, comillas rectas, sin unicode decorativo,
  conciso). Ver el CLAUDE.md global.
- **Texto del cliente / entregable publico:** aplica el anti-slop de voz (Parte B1). El
  ban de em-dash de Juanse es preferencia suya para SU output; en un entregable de cliente
  la regla real es "sin ABUSO de em-dash como muletilla de IA", no cero absoluto.

## Integracion con el stack de la factory (el COMO se ejecuta)

- **docx desde cero -> docx-js (`docx-official`).** Construir el .docx con estilos reales.
- **docx sobre plantilla / editando ajeno -> redlining/OOXML (`docx-official`).** Para
  documentos legales/negocio se usa el redlining workflow (tracked changes).
- **Google Docs -> `google-docs-automation`** cuando el cliente colabora en Workspace.
- **PDF final -> `pdf-official`** para el entregable de solo-lectura.
- **Voz (capa texto):** apoyarse en `avoid-ai-writing`, `humanizer`, `professional-proofreader`
  o `beautiful-prose` como el "como" de la redaccion; este skill da la disciplina (que
  podar, que forzar).
- **Disciplina base:** hereda de `factory-anti-slop` la paleta, el ban de emojis, los
  datos crebles y la re-tokenizacion a la marca del cliente.

---

# PARTE A — Generador de DOC.md (source of truth por documento)

Genera un `DOC.md` en la carpeta del proyecto. Fuente unica de la estructura, la voz y
el diseno del documento.

## A.1 Diales (traducen "que se vea profesional" en reglas)

Fijar 3 valores 1-10. Baseline factory para docs: **FORMALIDAD 6, DENSITY 5, ORNAMENTO 2**.

- **FORMALIDAD** (conversacional 1 <-> institucional 10): gobierna la voz. Un memo
  interno vive en 4; un whitepaper regulatorio en 8. No confundir formal con acartonado.
- **DENSITY** (one-pager airoso 1 <-> informe tecnico denso 10): gobierna cuanta prosa
  por pagina y cuantas figuras. >7 fuerza sumario ejecutivo y navegacion (indice, headers).
- **ORNAMENTO** (editorial sobrio 1 <-> revista con recursos 10): casi siempre <= 3 en
  documento de negocio. Alto ORNAMENTO sin justificacion es un tell (plantilla de Canva).

## A.2 Estructura (la palanca #1 del documento)

El tell mayor es la **forma-ensayo-de-modelo**: intro que reformula el encargo, N
secciones con lead-in en negrita, "Conclusion" que repite. Se mata con arquitectura.

- **BLUF / piramide (Minto), por defecto:** la conclusion y la recomendacion VAN PRIMERO.
  El lector ocupado entiende el que y el "y que" en el primer parrafo; el detalle sostiene
  despues. No se hace esperar la tesis hasta el final.
- **BAN intro-que-repite-el-prompt:** nada de "En el mundo actual...", "Este documento
  tiene como objetivo...". Primera frase = la afirmacion mas importante.
- **BAN conclusion-resumen:** el cierre aporta implicacion o proxima accion, no reempaqueta
  lo ya dicho.
- **Titulos que informan:** un titulo dice el punto de la seccion ("La migracion recupera
  costo en 7 meses"), no una etiqueta ("Analisis de costos"). Sentence case, no Title Case
  en todo, no ALL CAPS.
- **Cada seccion gana su lugar:** si una seccion no cambia la decision del lector, se corta.

## A.3 Voz (anti-slop de redaccion) — el tell que se LEE

- **BAN bold-bombing:** negrita solo para senalizacion real y escasa (un termino clave la
  primera vez, una cifra critica). Si media pagina esta en negrita, nada esta en negrita.
- **BAN cliches conectores de IA:** "Furthermore", "Moreover", "Additionally", "It is
  important to note", "In today's fast-paced world", "Delve", "Leverage", "Robust",
  "Seamless", "Elevate". Frases concretas con sujeto-verbo-objeto.
- **Prosa como default, lista como excepcion (A.4).**
- **Concreto sobre vago:** nombres, cifras, fechas y ejemplos reales. Cero relleno
  ("varios", "diversos beneficios", "numerosas ventajas") sin el dato detras.
- **Ritmo de frase variado:** no todas las frases del mismo largo y molde. La monotonia
  sintactica es un tell.
- **Sin em-dash como muletilla** (abuso), sin emojis, sin unicode decorativo. Comillas y
  guiones consistentes con la config del documento.

## A.4 Prosa vs lista (disciplina, el tell estructural)

- **La prosa es el default.** Un argumento, una explicacion o una narrativa van en
  parrafos, no en bullets. La IA trocea todo en listas porque es facil; se lee como notas.
- **La lista se gana su lugar** solo cuando los items son genuinamente paralelos y
  escaneables (pasos, requisitos, criterios). 3-7 items; si son 12, es una tabla o dos
  grupos.
- **BAN bullets de una sola linea encadenados como parrafo troceado.** Si los bullets
  forman una frase corrida, era un parrafo.
- **Listas paralelas en forma:** todos los items misma estructura gramatical (todos
  empiezan por verbo, o todos por sustantivo). Mezclar es tell.

## A.5 Diseno editorial (el tell que se VE)

- **Tipografia real, no default.** Par serif/sans con caracter (heredar del `DESIGN.md`
  del cliente si existe). BAN Calibri 11 / Times New Roman 12 sin decision. Cuerpo con
  leading generoso (1.4-1.5), medida de linea 60-75 caracteres (no ancho de pagina full).
- **Jerarquia por escala Y peso, consistente.** H1/H2/H3 con saltos claros y espaciado
  superior mayor que el inferior (el titulo pertenece al texto que sigue). No jerarquia
  por subrayado ni por ALL CAPS.
- **Margenes y aire:** margenes generosos; el texto pegado al borde es tell de plantilla
  default. Interlineado y espacio entre parrafos que respiren.
- **Tablas y figuras disenadas:** sin bordes-caja por celda; usar reglas horizontales
  (`border-t`) y alineacion (numeros a la derecha, en mono si son datos). Toda figura con
  numero, titulo afirmativo y fuente. Nunca screenshot pixelado.
- **Portada/cabecera con marca del cliente,** no la portada default del vendor. Pie con
  paginacion y metadato discreto.
- **Sin emojis, sin clipart, sin iconos de vineta decorativos** (heredado).

## A.6 Datos, citas y credibilidad (heredado + doc)

- Cifras organicas y reales (nada de 99.9% de relleno). Toda afirmacion factual con su
  fuente; sin inventar citas ni numeros. Nombres y ejemplos contextuales, no "Acme"/"John Doe".

## A.7 Anti-patrones (los AI tells del documento — codificar como "NUNCA" en el DOC.md)

Sin intro que reformula el encargo. Sin "En conclusion" que resume. Sin bold-bombing. Sin
"Furthermore/Moreover/It is important to note". Sin bullets para todo. Sin bullets-parrafo
troceado. Sin Title Case ni ALL CAPS en headers. Sin Calibri/Times default. Sin tablas de
bordes-caja. Sin emojis ni clipart. Sin relleno vago sin dato. Sin frases todas del mismo
largo. Sin cliches de copy IA. Sin numeros redondos falsos. Sin portada default del vendor.

## A.8 Elemento firma (la unica regla AFIRMATIVA — obligatoria)

Pasar todos los bans hace un documento correcto pero olvidable. **Cada documento declara
UN elemento firma**: el recurso por el que se recuerda. Uno solo.

Criterios (los tres): **memorable**, **propio** (nace del contenido/negocio, no de una
plantilla) y **sostenido** (coherente a lo largo del documento). Puede vivir en:

- **Dato/estructura:** una forma propia de abrir cada documento del cliente (un tablero de
  cifras clave arriba, un "estado en una frase") que nadie del sector usa.
- **Sistema tipografico:** una display con caracter en los headers, una nota al margen
  recurrente, un tratamiento de callout propio.
- **Voz:** una claridad radical (frases cortas, cero jerga) sostenida como marca de casa.
- **Figura:** un tipo de grafico o diagrama propio que se repite y se vuelve reconocible.

Guardia: se declara en el `DOC.md` ANTES de escribir y se verifica en el pre-flight. Si no
se nombra en una frase, no existe.

## A.9 Plantilla de salida (DOC.md)

```markdown
# Doc: [Titulo] — Cliente [X] — [tipo: propuesta/informe/memo/whitepaper]

## 0. Diales
FORMALIDAD: n | DENSITY: n | ORNAMENTO: n   (baseline doc 6/5/2)

## 1. Formato y motor
Entregable: docx / Google Docs / PDF | Motor: docx-js / google-docs-automation / pdf-official
Hereda marca de: [DESIGN.md del cliente | identidad declarada abajo]
Texto: [propio-factory (reglas Juanse) | cliente (anti-slop de voz)]

## 2. Estructura (BLUF)
[La tesis/recomendacion en una frase (va primero). Luego el esqueleto de secciones,
cada una con su titulo-que-informa. Marcar si lleva sumario ejecutivo e indice.]

## 3. Elemento firma (obligatorio, uno solo)
**[Nombre en una frase]** — [que es, en que capa vive, por que nace de este contenido.]
Se sostiene en: [donde reaparece].

## 4. Voz
FORMALIDAD n; prosa por defecto; bans de conectores/bold; lista solo para [casos].

## 5. Tipografia y maqueta
Display: [fuente] | Body: [fuente] serif/sans | Mono: [datos]
Medida 60-75ch, leading 1.4-1.5, margenes generosos, tablas con reglas H.

## 6. Figuras y datos
[Tipo de figura, numeracion, fuente citada, paleta derivada del acento]

## 7. Anti-patrones (BANEADOS)
[Lista del A.7 adaptada a este documento]
```

---

# PARTE B — Directivas de produccion

## B1. Voz (al redactar)

1. Primera frase = la afirmacion mas importante (BLUF). Nunca windup.
2. Prosa por defecto; lista solo si los items son paralelos y escaneables.
3. Negrita rara y deliberada; cero bold-bombing.
4. Podar conectores-cliche y relleno vago; cada frase aporta o se borra.
5. Variar largo y molde de frase. Leer en voz alta caza la monotonia.
6. Apoyo de redaccion: `avoid-ai-writing` / `humanizer` / `professional-proofreader`
   como el "como"; este skill fija el "que".

## B2. Maqueta (al construir el archivo)

1. **docx desde cero -> docx-js (`docx-official`):** definir ESTILOS reales (heading 1/2/3,
   body, caption, quote) una vez y aplicarlos; no formatear a mano cada parrafo. Fuente,
   leading, medida y margenes segun el `DOC.md`.
2. **docx editando ajeno o legal/negocio -> redlining (`docx-official`):** tracked changes;
   no rehacer el documento del cliente, proponer cambios.
3. **Google Docs -> `google-docs-automation`:** estilos de parrafo nativos; fuente
   disponible en Google Fonts.
4. **PDF -> `pdf-official`** para el entregable final de solo lectura.
5. **Verificar fuente disponible** antes de fijarla (heredado): si no esta, cae a default y
   rompe la marca.
6. **Re-tokenizacion:** si existe `DESIGN.md` del cliente, heredar su tipografia, acento y
   elemento firma en clave-documento. El cliente no debe rastrear su doc a una plantilla.

---

# PARTE C — Pre-flight (gate de calidad antes de entregar)

Cualquier fallo = no apto hasta corregir.

- [ ] **BLUF:** la tesis/recomendacion esta en el primer parrafo, no al final (A.2).
- [ ] Sin intro-que-repite-el-encargo; sin conclusion-resumen.
- [ ] Titulos que informan, en sentence case (no Title Case/ALL CAPS por todo).
- [ ] Prosa por defecto; listas solo donde se ganan el lugar y son paralelas (A.4).
- [ ] Sin bold-bombing; negrita escasa y deliberada (A.3).
- [ ] Sin cliches conectores de IA ni relleno vago sin dato.
- [ ] Ritmo de frase variado (leer en voz alta un parrafo al azar).
- [ ] Tipografia real (no Calibri/Times default), medida 60-75ch, leading generoso (A.5).
- [ ] Jerarquia de headers consistente; margenes y aire; tablas con reglas H, no cajas.
- [ ] Figuras numeradas con titulo afirmativo y fuente; datos organicos y citados.
- [ ] **Elemento firma (A.8) presente, unico y sostenido.** Nombrarlo en una frase.
- [ ] Sin emojis/clipart; portada con marca del cliente, no default del vendor.
- [ ] Texto propio-factory respeta reglas de Juanse; texto de cliente pasa anti-slop de voz.

## Limitaciones

- Da estructura, voz y maqueta; no garantiza que el argumento sea correcto: la sustancia
  manda.
- En documentos legales/regulados la estructura la fija la norma; aplicar solo la capa de
  voz y maqueta que no contradiga el requisito legal.
- Los defaults (diales, tipografia) son 2026; revisar contra la marca y la accesibilidad
  del proyecto antes de fijarlos.
