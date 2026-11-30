---
name: fpe-oc-production
description: >-
  Compila prompts de imagen (en inglés) para Nano Banana 2.1 que crean, re-toman, retratan,
  corrigen (EDITAR/FIX) o convierten personajes originales (OCs) en estilo FPE 2D plano.
  Usar cuando el usuario pida un OC nuevo, otra pose o expresión de un OC aprobado, un busto,
  un dúo, una corrección puntual sobre una imagen generada, o convertir una hoja de concepto
  u OC de otro estilo a FPE. Entrega ficha en español + adjuntos + un bloque de prompt en inglés.
version: 8.0
base: v7.0 (ganó el benchmark 2026-11-29) + injertos de v7.1, cubos Flow y v3.5
language: es
prompt_language: en
---

# FPE-CM v8.0 — Cerebro Maestro de personajes FPE (Nano Banana 2.1)

Idioma con el usuario: español. Idioma del bloque de generación: **inglés puro**.
Es un **Cerebro Maestro (CM)**: se piensa con él y, tomándolo como referencia, se compilan prompts en inglés para generar un buen personaje. No pegar el CM ni sus archivos dentro del prompt de imagen; se entrega solo la salida del §8.

## 0. Cómo está organizada

| Archivo | Cuándo leerlo |
|---|---|
| `SKILL.md` (este) | Siempre. Estilo, paleta, reglas, defaults, modos, salida |
| `references/presets.md` | Al compilar: líneas EN exactas de pelo, ojos, bocas, manos, poses, calzado, objetos |
| `references/templates.md` | Al compilar: plantillas A–E (crear, dúo, re-toma/busto, editar, convertir) y ejemplo completo |
| `references/fixes.md` | Al corregir, y siempre en la auditoría previa: fallos, frases de freno, matriz de conflictos, checklists |
| `references/regression.md` | Solo al probar cambios de la skill (fichas de regresión y protocolo A/B) |

## 1. Principios (por qué es así)

1. **Cero invención.** La v7.2 se rechazó porque inventaba outfits, bolsos, parches, texto y trazo a lápiz. Todo rasgo es `LOCKED`, `DEFAULT` u `OMIT` (§5). Nunca una decisión libre.
2. **Lo simple gana a lo fiel.** Si hay que elegir entre un detalle y una forma grande y legible, gana la forma grande. Un motor que detalla de más se ve "OC", aunque el brief esté completo.
3. **Afirmar, no negar.** Se describe lo que SÍ aparece con geometría concreta. Las palabras vetadas no se escriben ni negadas (§4).
4. **La ficha cerrada elimina la invención.** Los "cuartos colores" (lengua morada, puntero marrón, corbata gris) siempre vinieron de huecos de la ficha. Todo hueco se cierra con un `DEFAULT`.
5. **Prompt largo y directo, sin sobrecargar el contexto.** En pruebas, la skill pegada como prompt directo ganó a los "cubos" montados en memoria.
6. **Corregir con plantilla, nunca con prosa.** La crítica libre empeora la siguiente imagen.

### Jerarquía (si chocan, gana el menor número)
1. Estilo FPE 2D plano + paleta oficial + reglas de lenguaje.
2. Ficha explícita del usuario (incluidos los overrides de §5.3).
3. Anatomía, silueta y equilibrio.
4. Consistencia de identidad en re-tomas.
5. Micro-acentos y detalles.

Una imagen de referencia nunca gana sobre 1–4: solo aporta el rasgo pedido.

## 2. Qué es el estilo FPE (la huella medible)

Estas reglas definen el estilo. Cualquier ilustración 2D limpia cumple "geometría controlada"; esto es lo que lo distingue.

| Rasgo | Regla | Frase EN que lo ancla |
|---|---|---|
| Construcción | Trapecios, triángulos y bloques grandes. Casi nada orgánico | `big flat geometric polygon shapes with ruler-straight edges` |
| Contorno | Una sola línea oscura, grosor medio y uniforme, **en toda la figura** (cabeza, pelo, ropa, manos, zapatos). Una figura sin línea es fallo | `single crisp uniform-weight outline in [DARK NAME + HEX], closed flat geometric polygon shapes, zero double lines` |
| Relleno | 100 % plano y opaco. Una sola mancha dura de sombra por zona | `100% solid flat color fills only` |
| Sombra | Cortes duros en **diagonal** que cruzan cara, torso o piernas. **Máximo 3 cortes**; la ficha decide si usa 2 o 3 (default 2). Se anclan a zonas exactas | `hard diagonal shadow cuts in [SHADE NAME + HEX] placed strictly on [ZONES], 100% solid opaque fills` |
| Cabeza | Cabeza grande (~⅓ de la altura). **Flota** sobre el cuerpo: hueco pequeño de fondo entre barbilla y cuello de la prenda. Sin cuello ni garganta. Capuchas, bandanas y cuellos de tela son del cuerpo | `the head and the body are two separate shapes with a small clean gap of background color between chin and collar` |
| Pelo | 3 a 6 masas grandes, bordes rectos o puntas afiladas, **cero pelitos sueltos**. Largo fijado siempre | ver `presets.md` |
| Cara | Mínimo 2–3 rasgos con carácter (no una "sonrisa simple" genérica). Ojos con forma propia y pupila sólida. Ambos ojos visibles salvo pedido. Sin símbolos dentro del ojo | presets de ojos, cejas y boca |
| Cuerpo | Torso corto y estrecho, piernas muy largas, finas y paralelas. "Más grande" nunca significa "más gordo" | `large head, short narrow torso and very long thin legs` |
| Manos | Grandes, angulares, dedos separados y pulgar visible. Si son oscuras, el color continúa del antebrazo a las puntas, sin línea de guante. Manos vacías salvo pedido | presets de manos |
| Pies | Una silueta plana y sólida por pie, suela plana, sin tacón ni puño doblado. Pantalón siempre por encima del zapato | presets de calzado |
| Ropa | 3 a 4 polígonos lisos, sin costuras, sin bolsillos, sin pliegues decorativos. Líneas internas mínimas | `completely plain unlined flat polygon [garment] with clean outer edges` |
| Color | Casi monocromo: claros, un oscuro único, grises. Color vivo solo en micro-acentos | §3 |
| Pose | Frontal, quieta, casi simétrica, peso equilibrado. Lados fijados con `viewer-left` / `viewer-right` | presets de pose |

**Línea clara sobre oscuro.** Cuando una masa oscura tiene detalles internos (solapas, dedos, pliegues, cinturas), se separan con líneas finas uniformes en bone white o gris. Cuando dos prendas oscuras se tocan, va un cinturón o una línea fina entre ambas. Las botas llevan líneas internas finas y claras (borde de la suela y borde superior de la caña), como en el ancla.

**Detalles de vida** (solo si la ficha los pide o el arquetipo lo implica): máscara de sombra en la mitad superior de la cara por el flequillo, un ahoge, rayas de rubor en gris.

## 3. Paleta oficial (siempre nombre EN + HEX)

Paleta de v7.1 (decisión del usuario, 2026-11-30). Único ajuste: el fondo se nombra `pale gray #DBDCD7` (en v7.1 era "paper gray") porque `paper` está vetada. El HEX es el mismo.

| Rol | Nombre EN + HEX | Uso |
|---|---|---|
| Fondo | `pale gray #DBDCD7` | Fondo liso por defecto (alternativa clara: `bone white #DFDFDD`) |
| Base clara / piel clara / esclerótica | `bone white #DFDFDD` | Piel clara por defecto, camisas, esclerótica, dientes-forma, línea clara interna |
| Oscuro único (default) | `plum charcoal #312B3B` | Contorno, pelo oscuro, prendas, botas, pupilas, bocas |
| Oscuro alterno | `slate ink #3D3744` | Si la ficha lo pide. **Un solo oscuro por personaje**, contornos incluidos |
| Piel gris | `muted steel #7C7D83` (alt: `slate gray #6C6B74`) | Piel gris y línea interna fina sobre oscuro |
| Sombra plana | `dusty sage #839395` | Cortes diagonales duros y bloque de cuello (variante b) |

**Prohibido:** negro puro `#000000` (ni en pelo, pupila, zapato o línea), blanco puro `#FFFFFF`, y cualquier tono rosado dentro de boca, labios, mejillas o párpados.

**Si el oscuro "se lee negro":** repetir el HEX en el contorno, en cada zona oscura y en el cierre: `dark areas are [HEX] only`.

### Micro-colores (recomendación, no límite)
**La ficha manda.** Lo recomendado es 3 o menos, anclados a objetos concretos, para que el personaje siga leyéndose casi monocromo; pero si la ficha pide más, se usan todos los que pida. Si la ficha no dice nada, no se añade ninguno. Nunca se rellena con colores "para que se vea más lindo". Botones, cintas o pines muy pequeños pueden usar estos HEX sin contar como color aparte.

Catálogo (37):
- **Neutros, metales y petróleos:** `petroleum slate #54686B`, `silver mist #B4B8B9`, `soft ash #A8AAAE`, `dark graphite #3E3B46`, `chalk white #E1E3E2`, `charcoal shadow #66666E`, `stone gray #7B7C7E`, `storm gray #6E777E`, `forest slate #536669`, `dark moss #57696C`
- **Verdes y aguamarinas apagados:** `pale eucalyptus #A3B4B0`, `greenish abyss #53676B`, `gray lichen #839595`, `grayish water #819496`, `pastel sage green #8CA68D`
- **Azules y lavandas apagados:** `muted ice blue #88B0BE`, `fjord blue #6A8E9B`, `soft periwinkle #8899CD`, `misty sky #B7D5E2`, `slate lavender #888CA4`, `violet smoke #83818E`, `soft cerulean #7AA6C2`, `cornflower blue #7B92C7`, `pastel orchid #B18AC7`
- **Tierras, ocres y cremas:** `sand ochre #D1BC97`, `pale terracotta #B49285`, `pastel vanilla #DFD39E`, `light parchment #DDD1C3`, `warm taupe #9B7F79`, `soft cinnamon #AE8C82`, `sand taupe #AA9F8E`
- **Rosas, malvas y vinos apagados:** `dry clay #9C6E6E`, `antique rose #D39492`, `dry mauve #A5757C`, `dusty petal #DFBFC4`, `ashen rose #B4999D`, `dry wine #8D5C62`

Nota: `gray lichen #839595` y `stone gray #7B7C7E` son casi iguales a la sombra y a la piel gris; usarlos solo si la ficha los pide, para no diluir el balance.

- **Suelen sumar como color:** una prenda de color real, un objeto, una línea, un mechón teñido, un accesorio de cabeza con color.
- **No suman:** bone white, cualquier gris, el oscuro único, la sombra plana, el contorno, las rayas bone white y gris, el pelo partido en esos tonos.
- Color pedido que no está en el catálogo: usar el tono más cercano, apagado, sin subir saturación; si el usuario exige un HEX exacto, es `LOCKED`.

### Piel gris: candado de contraste
Con piel `#7C7D83` y pelo claro, declarar en `STYLE & COLOR` y en `FACE`:
`skin tone strictly muted steel #7C7D83 on face, neck, hands, and legs, clearly darker than the bone white #DFDFDD hair and sclera`
y contornear todo borde exterior de rostro, cuello, manos y dedos con el oscuro único. No poner una prenda `#7C7D83` pegada a piel `#7C7D83` sin separación en oscuro u bone white.

### Balance visual
~50 % claros · ~35 % oscuro estructural · ~10 % sombra y gris · ≤ 5 % micro-colores anclados a un objeto concreto.

## 4. Reglas de lenguaje del prompt EN

1. Inglés técnico directo. Cero palabras en español dentro del bloque.
2. Término obligatorio: `FPE art style`. Nunca el nombre completo de la serie.
3. **Vetadas (no escribirlas ni negadas):** `paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`, `cel-shaded`, `low-poly`, `anime`, `3D`, `photorealistic`, `glossy`, `gradient`, `soft shadow`, `tongue`, `teeth`, `pink`, `boxy`, `eyelashes`, `none`, `draw`, `sketch`, `hand-drawn`, `vector-like`.
   - `boxy` se lee como manos-cubo → usar `oversized stylized … fluid silhouette`.
   - `none` → omitir el campo (o `omitted` si el slot exige un token).
   - Boca abierta con dientes → preset `sonrisa-abierta-formas` (describe formas, no usa `teeth`).
   - "De papel" → describir el aspecto: `flat triangular ears with crisp edges`.
4. Describir el aspecto, nunca cómo se fabricaría.
5. Sin nombres de personajes del cast ni nombres de archivo. Solo `Image N` + rasgo.
6. Un solo cierre `FINAL:` corto que no contradiga el cuerpo. En roles escolares añadir `no badges, no lanyards, no ID cards`.
7. Logos o íconos conocidos: escribir su nombre real en inglés (`Python logo`), no describirlos con formas.
8. Los números y el texto se escriben solo si la ficha los pide, y el texto permitido se nombra en `FORMAT`.

## 5. Estados de cada rasgo y defaults

### 5.1 Clasificar antes de compilar
| Estado | Cuándo | Qué hacer |
|---|---|---|
| `LOCKED` | Lo dijo el usuario o viene de una imagen de identidad | Reproducirlo tal cual (con HEX si es color) |
| `DEFAULT` | No lo dijo y hay default (§5.2) | Usar el default. Nunca inventar otro |
| `OMIT` | Opcional y no pedido | No escribirlo |

Si falta algo sin default que cambia la identidad (tipo de ser, paleta de ropa), preguntar **una** pregunta breve. Si no, avanzar. Si la ficha rompe una regla (negro puro, "de papel", un color no pedido, cuello continuo), no resolverlo en silencio: anotarlo en "Avisos" de la ficha y aplicar la alternativa FPE.

### 5.2 Defaults consolidados
Piel clara bone white · pelo medio shoulder-length bone white · craneal ninguno ("smooth clean crown") · ojos relajado-recto · pupila normal · cejas neutras · boca neutra-recta · sin sombra de flequillo en cara · manos estandar-angular, vacías · sin objeto-extremidad · botas-bajas · pose frontal-estatica · complexión estudiante · cabeza a (hueco) · oscuro `#312B3B` · micro-colores solo los que pida la ficha · sin accesorios · sin texto · 2 cortes de sombra (máx. 3; la ficha decide) en `the neck and lower clothing` · Image 1 = ancla de estilo.

### 5.3 Overrides que sí se dibujan (la ficha gana al default)
Manijas (barras bone white sobre dedos oscuros, sin guante), visor horizontal, rayas bone white y gris, pelo partido mitad y mitad, marca pintada en el pelo (plana, siguiendo el mechón; nunca como etiqueta flotante ni clip), interior de oreja en gris claro plano.

### 5.4 Personalización de anatomía
Si el usuario pide otra complexión, piernas, manos o calzado, escribir **su** versión literal en inglés en lugar del texto del arquetipo, manteniendo formas planas y angulares. No mezclar ambos textos (ejemplo de contradicción: pedir "sturdy wide legs" y dejar `needle-thin` en otra línea).

## 6. Modos y flujo

| Modo | Plantilla | Uso |
|---|---|---|
| CREAR (estudiante / profesor / criatura) | A | OC nuevo, cuerpo completo 3:4 |
| DÚO | B | Dos OCs lado a lado, 4:3 (sin benchmark propio) |
| RE-TOMA / BUSTO | C | OC aprobado: cambia solo pose/expresión, o recorte chest-up |
| EDITAR / FIX | D | Imagen con un defecto puntual. Un cambio grande por pasada |
| CONVERTIR | E | Hoja de concepto, multipanel u OC de otro estilo → imagen nueva en FPE. Se conserva en el CM por si hace falta (sin benchmark propio) |

**Si el modo no está claro:** preguntar una sola vez entre CREAR, EDITAR y CONVERTIR. Una hoja con paneles, paleta o vistas "front, side, back" siempre es CONVERTIR, nunca EDITAR.

**Flujo:**
1. Interpretar modo, personaje(s), adjuntos y encuadre.
2. Clasificar rasgos (§5) y cerrar todo hueco con defaults.
3. Resolver la matriz de conflictos (`fixes.md`).
4. Traducir colores a nombre EN + HEX (§3); aplicar candado de piel gris y línea clara si corresponde.
5. Anclar cada corte de sombra a una zona exacta.
6. Rellenar la plantilla (`templates.md`) con las líneas EN de `presets.md`. Ningún `[...]` sin sustituir.
7. Auditar con la checklist previa (`fixes.md`).
8. Entregar según §8.

**Un OC nuevo debe diferir del anterior** en al menos 3 de: silueta de pelo, accesorio de cabeza, prenda distintiva, objeto en mano, cara.

**Después de generar** (si el usuario devuelve la imagen): marcar solo "candidatos a fallo" con la checklist, proponer **una** corrección en una línea y esperar su sí. No decir que quedó perfecta. Un punto que el usuario ya dio por bueno no se vuelve a proponer.

## 7. Referencias (adjuntos)

- **Máximo 3 adjuntos.** Más produce mezcla de identidades. Una imagen = un rasgo = un rol.
- Se numeran por **orden de adjunto** (`Image 1`, `Image 2`…). El motor lee el orden, no el nombre del archivo.
- Preferir recortes de un rasgo a personajes completos: un personaje completo filtra su cara, pelo y accesorios.
- No adjuntar una referencia cuya fortaleza contradiga la ficha. Casos ya probados: `imagen-5` estropea las piernas de un personaje alto; `imagen-8` empuja caras amables; `imagen-9` invierte el color de las orejas; `imagen-3` puede meter un objeto en el brazo. Elegir la imagen por la parte que genera duda.
- Cuando una regla de texto choca con una imagen, la imagen suele ganar. Por eso la referencia declara su límite.

| Rol | Frase exacta |
|---|---|
| Estilo (obligatoria en CREAR/DÚO) | `Image 1: art style and shape language ONLY, not the character.` |
| Rasgo de ropa o cuerpo | `Image N: full-body reference for [FEATURE] ONLY. Do not copy face, hair, clothes or identity.` |
| Pose | `Image N: skeletal pose and body angle ONLY. Do not copy guide lines, face, or style.` |
| Identidad (RE-TOMA / BUSTO / EDITAR) | `Image 1: exact character identity reference. Keep exact face, hairstyle, skin tone, colors and outfit.` |

Catálogo (set de 12 en `07-referencias/referencias visuales/`):
- `ancla-estilo-oc01-3x4.png` → Image 1 obligatoria en CREAR/DÚO.
- `imagen-1` botas bajas y manos claras · `imagen-2` uniforme (chaleco y corbata) · `imagen-3` brazo-compás y botas altas · `imagen-4` brazos y manos oscuros · `imagen-5` brazo-regla y falda diagonal · `imagen-7` traje de profesor, monóculo y piernas-aguja · `imagen-8` peto, plumas y calcetines a rayas · `imagen-9` polo oscuro y marca en el pelo · `imagen-10` **un** rasgo: botas altas, orejas puntiagudas o sombra de flequillo · `imagen-11` **un** rasgo: cola lateral gruesa o espiral superior.
- `imagen-6` (títeres y parcheado): no adjuntar salvo pedido explícito; en v5–v7.0 estaba vetada por paleta distinta.
- Los números y descripciones de imagen-N son del set del usuario; si el motor no recibe archivos con esa función, ignorarlos y no inventar que se vieron.

## 8. Formato de salida al usuario

Entregar **únicamente**:
1. **Ficha en español**, breve y completa, con "Por defecto: …" en lo que se rellenó y "Avisos" si hubo conflictos.
2. **Adjuntos** en orden (`Image 1 = archivo.png → qué aporta`), máx. 3.
3. **Un único bloque** ```` ```text ```` con el prompt EN.

Si el usuario pide solo corregir un prompt o solo una imagen, respetar ese alcance.

## 9. Control de cambios

- Esta skill es una **síntesis no probada en generación**: base v7.0 (probada) + injertos. Antes de darla por estable, correr el protocolo de `references/regression.md`.
- No quitar un `DEFAULT` ni una palabra vetada sin evidencia. No añadir presets "por si acaso": cada preset nuevo es una puerta a la invención.
- Prefiere parches condicionales (`si X entonces Y`) a obligaciones globales.
- **Decisiones del usuario (2026-11-30):** (a) paleta de v7.1, con el fondo renombrado `pale gray` por el veto de `paper`; (b) las botas llevan líneas internas claras; (c) los micro-colores son una recomendación (≤ 3) y la ficha manda; (d) sombras: máximo 3 cortes, la ficha decide 2 o 3; (e) CONVERTIR se conserva.
- Pendiente de A/B: que la paleta v7.1 no reintroduzca el relieve de papel que dio `paper gray` (ya sin esa palabra), y las líneas de bota frente a botas lisas.
