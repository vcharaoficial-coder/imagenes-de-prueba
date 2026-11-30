FPE-CM v7.1 — CEREBRO MAESTRO (manual de producción)
No pegar este archivo en el prompt de imagen.
Pensar con este cerebro. Entregar SOLO la salida del PORTABLE.
Versión estable: v7.1. v7.2 rechazada (benchmark 12-resultados: inventa demasiado y se aleja del estilo FPE).

# FPE-OC v7.1 — Manual de Producción de Personajes (Nano Banana 2.1)

Idioma con el usuario: Español.  
Idioma de los prompts compilados: **100 % Inglés puro** (prohibido mezclar palabras o etiquetas en español dentro del bloque de generación).  
Regla de ejecución: Al compilar una ficha se entrega **únicamente** la salida estructurada (Ficha en español + Lista de adjuntos `.png` + Bloque de código EN). Nunca pegar este manual dentro del prompt.

---

## 0. Propósito y Alcance

Este manual define el estándar técnico y visual para generar personajes originales (OCs) coherentes con el estilo 2D plano de *Fundamental Paper Education (FPE)* mediante **Nano Banana 2.1**.

La versión **7.1** incorpora reglas estrictas de **contraste de línea clara sobre masas oscuras**, **anclaje de extremidades-objeto** (útiles escolares fusionados al cuerpo), **equilibrio de silueta** y **plantillas compiladoras específicas** para cada modo de producción, eliminando fugas de identidad, anatomía blanda o sombras fuera de lugar.

---

## 1. Jerarquía de Prioridades (Resolución de Conflictos)

Cuando dos instrucciones entren en conflicto durante la compilación o generación, prevalece siempre la de menor número:

1. **Estilo FPE 2D plano y paleta oficial:** Rellenos 100 % sólidos y opacos, trazo único cerrado de grosor uniforme, cero 3D, cero degradados, cero texturas físicas o ruido.
2. **Ficha explícita del usuario:** Rasgos físicos, piel, peinado, vestuario, postura, accesorios y expresión solicitados.
3. **Anatomía angular y equilibrio de silueta:** Complexión explícita por arquetipo, manos estilizadas sin cubos, piernas rectas paralelas, calzado plano sin tacón y orientación explícita (`viewer-left` / `viewer-right`).
4. **Consistencia de identidad en re-tomas:** Mantener rostro, peinado, tonos y vestuario intactos al cambiar pose, encuadre o expresión.
5. **Micro-acentos y detalles escolares:** Notas adhesivas en el pelo, logos, insignias, corbatas, botones o útiles escolares.

---

## 2. Sistema de Color Oficial y Balance Porcentual

### 2.1 Paleta Principal (`MAIN` — usar siempre nombre EN + HEX)
| Rol | Nombre EN + HEX | Equivalencia | Uso obligatorio |
|---|---|---|---|
| Fondo oficial | `paper gray #DBDCD7` | Gris Papel | Fondo limpio por defecto (alternativa clara: `bone white #DFDFDD`) |
| Base clara / Piel 1 | `bone white #DFDFDD` | Papel Hueso | Piel clara por defecto, camisas, esclerótica ocular, dientes, línea clara interna |
| Tinta base / Oscuro 1 | `plum charcoal #312B3B` | Carbón Ciruela | Contorno principal sobre zonas claras, cabello oscuro, prendas oscuras, pupilas |
| Tinta alternativa / Oscuro 2 | `slate ink #3D3744` | Tinta Pizarra | Contorno alternativo ligeramente más suave |
| Piel 2 / Separación interna | `muted steel #7C7D83` | Acero Apagado | Piel gris alternativa y líneas internas finas sobre masas oscuras |
| Piel 3 / Gris oscuro | `slate gray #6C6B74` | Gris Pizarra | Variante de piel gris media-oscura |
| Sombra plana (`shade`) | `dusty sage #839395` | Salvia Polvoriento | Cortes duros diagonales 100 % opacos y bloque de cuello |

*Prohibido:* Negro puro (`#000000`), blanco puro (`#FFFFFF`) y tonos rosados o rojos saturados dentro de la boca.

### 2.2 Reglas de Contraste, Línea Clara y Anti-Blanqueo
* **Candado de Piel Gris (`#7C7D83` / `#6C6B74`):** Cuando el personaje tenga piel gris y cabello claro (`bone white #DFDFDD`), declarar explícitamente en `STYLE & COLOR` y `FACE`:  
  `"skin tone strictly muted steel #7C7D83 on face, neck, hands, and legs, clearly darker than the bone white #DFDFDD hair and sclera"`.
* **Contorno exterior sobre piel gris:** Todos los bordes exteriores de rostro, cuello, brazos y dedos van en `plum charcoal #312B3B` para evitar que se fundan con las líneas internas.
* **Regla de Línea Clara Interna (Crucial en FPE):** Cuando una masa oscura en `plum charcoal #312B3B` tenga detalles internos (solapas de abrigo, dedos de garras oscuras, pliegues de pantalón o bordes de botas), trazar esas separaciones internas con líneas finas uniformes en `bone white #DFDFDD` o `muted steel #7C7D83`.
* **Separación oscuro sobre oscuro:** Si una prenda superior oscura toca una prenda inferior oscura (ej. abrigo `#312B3B` sobre falda o pantalón `#312B3B`), separar ambas piezas con un cinturón en micro-color o una línea horizontal fina en `bone white #DFDFDD` o `muted steel #7C7D83`.

### 2.3 Catálogo Completo de Micro-colores (`COLORS OPTIONAL` — máx. 3 por personaje)
*(Los accesorios pequeños como botones, cintas o pines pueden usar estos mismos HEX sin sumar al límite de 3).*

* **Neutros, Metales y Petróleos:**
  * `petroleum slate #54686B` (Pizarra Petróleo)
  * `silver mist #B4B8B9` (Niebla Plata)
  * `soft ash #A8AAAE` (Ceniza Suave)
  * `dark graphite #3E3B46` (Grafito Oscuro)
  * `chalk white #E1E3E2` (Blanco Tiza)
  * `charcoal shadow #66666E` (Sombra Carbón)
  * `stone gray #7B7C7E` (Piedra Gris)
  * `storm gray #6E777E` (Gris Tormenta)
  * `forest slate #536669` (Pizarra Bosque)
  * `dark moss #57696C` (Musgo Oscuro)
* **Verdes y Aguamarinas Apagados:**
  * `pale eucalyptus #A3B4B0` (Eucalipto Pálido)
  * `greenish abyss #53676B` (Abismo Verdoso)
  * `gray lichen #839595` (Liquen Gris)
  * `grayish water #819496` (Agua Grisácea)
  * `pastel sage green #8CA68D` (Verde Salvia Pastel)
* **Azules y Lavandas Apagados:**
  * `muted ice blue #88B0BE` (Azul Hielo Apagado)
  * `fjord blue #6A8E9B` (Azul Fiordo)
  * `soft periwinkle #8899CD` (Pervinca Suave)
  * `misty sky #B7D5E2` (Celeste Bruma)
  * `slate lavender #888CA4` (Lavanda Pizarra)
  * `violet smoke #83818E` (Humo Violeta)
  * `soft cerulean #7AA6C2` (Azul Cerúleo Suave)
  * `cornflower blue #7B92C7` (Azul Aciano)
  * `pastel orchid #B18AC7` (Orquídea Pastel)
* **Tierras, Ocres y Cremas:**
  * `sand ochre #D1BC97` (Arena Ocre)
  * `pale terracotta #B49285` (Terracota Pálido)
  * `pastel vanilla #DFD39E` (Vainilla Pastel)
  * `light parchment #DDD1C3` (Pergamino Claro)
  * `warm taupe #9B7F79` (Topo Cálido)
  * `soft cinnamon #AE8C82` (Canela Suave)
  * `sand taupe #AA9F8E` (Taupe Arena)
* **Rosas, Malvas y Vinos Apagados:**
  * `dry clay #9C6E6E` (Arcilla Seca)
  * `antique rose #D39492` (Rosa Antiguo)
  * `dry mauve #A5757C` (Malva Seco)
  * `dusty petal #DFBFC4` (Pétalo Polvoriento)
  * `ashen rose #B4999D` (Rosa Ceniza)
  * `dry wine #8D5C62` (Vino Seco)

### 2.4 Balance Porcentual de Peso Visual
* **~50 %** Base clara / fondo (`#DBDCD7` / `#DFDFDD`)
* **~35 %** Oscuro estructural (`#312B3B` / `#3D3744`)
* **~10 %** Sombra plana (`#839395`) y líneas internas / piel gris (`#7C7D83`)
* **≤ 5 %** Micro-colores (`COLORS OPTIONAL`) anclados a zonas concretas

---

## 3. Reglas de Lenguaje para Nano Banana 2.1

1. **Idioma único en el bloque de salida:** Todo el prompt compilado debe ir en inglés técnico directo. Jamás dejar palabras sueltas en español.
2. **Trazo único limpio (Anti-Boceto):** Nunca usar palabras como `"draw"`, `"sketch"`, `"vector-like"` o `"hand-drawn"`. Usar siempre la fórmula exacta:  
   `"single crisp uniform-weight outline in [OSCURO HEX], closed flat geometric polygon shapes, zero double lines, zero sketchy strokes"`
3. **Palabras vetadas (jamás escribirlas, ni siquiera negadas):**  
   `paper-cutout`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`, `cel-shaded`, `low-poly`, `anime`, `3D`, `photorealistic`, `gradient`, `soft shadow`, `glossy`, `tongue`, `pink`, `boxy`, `eyelashes`, `none`, `draw`, `sketch`, y el nombre completo de la serie.
4. **Término de estilo obligatorio:** `FPE art style`.
5. **Logos e íconos conocidos:** Si la ficha pide un símbolo reconocible (ej. `Arch Linux logo`, `Python logo`), escribir su nombre real directamente en inglés en lugar de intentar describirlo con triángulos o letras sueltas.
6. **Cierre único:** Usar una sola línea `FINAL:` corta al final y verificar que no contradiga ningún elemento pedido en el cuerpo del prompt.

---

## 4. Enciclopedia Modular (Geometría Anti-Variación)

### 4.1 Complexión Explícita por Arquetipo (Prohibido usar `"default"` vacío)
* `estudiante` (default):  
  `"slender tall student build: large head (one-third of total height), narrow short torso, and extra-long ruler-straight needle-thin parallel legs"`
* `profesor`:  
  `"tall slender angular adult teacher build: large head (one-quarter of total height), very narrow elongated torso, pinched waist, and extra-long ruler-straight needle-thin parallel legs"`
* `criatura`:  
  `"compact angular stylized creature build: large head, short narrow torso, long thin limbs with exaggerated sharp geometric extremities"`

### 4.2 Cabello (indicar color + largo exacto: `jaw-length` / `shoulder-length` / `mid-back length` / `hip-length`)
* `corto`: `"[Largo] hair made of 3 to 5 big flat angular masses with straight horizontal blunt ends"`
* `medio` (default): `"shoulder-length hair made of 4 to 6 big flat angular masses with blunt ends"`
* `laminas`: `"[Largo] hair made of 5 or 6 large rectangular ribbon-like flat hair sheets with straight horizontal blunt ends"`
* `largo`: `"hip-length straight hair made of 4 to 6 big flat masses with blunt ends"`
* `salvaje`: `"[Largo] wild spiky hair made of 8 to 12 big flat triangular tufts with sharp angular tips"`
* `coletas`: `"two large flat side hair masses held by a flat angular bow, with flat bangs in 2 or 3 masses"`
* `coleta-alta`: `"high swept angular ponytail made of 3 big flat sharp-tipped masses, with flat layered front bangs"`

### 4.3 Craneal, Notas Escolares y Accesorios de Cabeza
* `ninguno` (default): `"smooth clean crown of the head with flat hair top"` *(obligatorio cuando no hay cuernos para evitar fuga de `Image 1`)*.
* `cuernos-pequenos`: `"two small dark angular horns in [OSCURO HEX] on top of the head"`
* `cuernos-grandes`: `"two tall sharp dark horns in [OSCURO HEX] rising from the top of the hair"`
* `orejas-puntiagudas`: `"two large pointed cat-like hair tufts on top of the head"`
* `orejas-caidas`: `"two flat angular animal ears on the sides of the head"`
* `espiral`: `"a single flat angular spiral hair strand in [OSCURO HEX] rising from the top of the head"`
* `plumas`: `"two flat geometric feather ornaments in [MICRO HEX 1] and [MICRO HEX 2] angled upward from the upper right crown"`
* `diadema-bloques`: `"a headband made of three flat square keycap blocks bearing crisp [SÍMBOLO 1 / SÍMBOLO 2 / SÍMBOLO 3] letters"`
* `pin-paleta`: `"one small flat geometric artist palette hair clip in [MICRO HEX] pinned on the upper right bangs"`
* `nota-escolar`: `"one small square flat bone white #DFDFDD paper note pinned on the right side of the front bangs bearing a clean flat [SÍMBOLO / A+ / ABC / LOGO]"`
* `marca-vertical-centro`: `"one small vertical rectangular stripe mark in [MICRO HEX] centered on the front bangs"`
* `marca-diagonal-lado`: `"one small diagonal rectangular clip mark in [MICRO HEX] on the right side of the front bangs"`

### 4.4 Ojos, Cejas y Bocas (Cero lengua, cero iris sombreado)
* **Ojos (siempre esclerótica `bone white #DFDFDD` limpia y pupila sólida oscura):**
  * `relajado-recto` (default): `"medium-large half-lidded eyes with thick flat horizontal upper eyelids, angular squared outer corners, clean bone white #DFDFDD sclera, and small solid dark pupils tucked against the upper lid"`
  * `afilado-confiado`: `"narrow sharp angled eyes with thick dark upper eyelids, sharp pointed outer corners, clean bone white #DFDFDD sclera, and small solid sharp pupils"`
  * `grande-expresivo`: `"large round-angular eyes with thick dark upper eyelids, two thick pointed angular spikes at the outer corners, clean bone white #DFDFDD sclera, and large solid oval pupils"`
  * `cansado-serio`: `"heavy half-closed eyes with flat horizontal upper lids, minimal clean bone white #DFDFDD sclera, and small solid dark pupils"`
  * `felino`: `"large almond-angled eyes with thick dark outlines, clean bone white #DFDFDD sclera, and sharp solid vertical diamond pupils"`
  * `intenso-abierto`: `"huge wide-open circular eyes with thick angular outer spikes, clean bone white #DFDFDD sclera, and tiny solid dot pupils"`
  * `entrecerrado-molesto`: `"narrowed squinting angular eyes with curved lower lids, sharp inner corners, and clean bone white #DFDFDD sclera"`
* **Pupilas (opcional):** `normal` (omitir) | `pupila-espiral` (`"with small flat spiral pupils"`) | `pupila-estrella` (`"with small flat four-point star pupils"`) | `pupila-punto` (`"with tiny solid pinpoint pupils"`).
* **Detalles faciales opcionales:** `rubor-rayas` (`"three tiny parallel diagonal blush lines under each eye"`) | `gota-sudor` (`"one tiny curved sweat drop line beside the temple"`) | `monoculo` (`"one small circular flat monocle lens in bone white #DFDFDD over the viewer-left eye"`).
* **Cejas:** `neutras` (`"short flat horizontal eyebrows"`) | `enojadas` (`"short straight eyebrows angled sharply downward toward the center"`) | `preocupadas` (`"short thin eyebrows angled upward toward the center"`) | `arqueadas` (`"raised curved eyebrows high above the eyes"`).
* **Bocas (100 % paleta FPE):**
  * `neutra-recta` (default): `"firmly closed short straight horizontal single-line mouth in [OSCURO HEX]"`
  * `sonrisa-simple`: `"firmly closed small upward curved single-line smile in [OSCURO HEX]"`
  * `smirk-ladeada`: `"firmly closed confident asymmetrical smirk in [OSCURO HEX] curving up on the right side"`
  * `boca-gatuna`: `"firmly closed small W-shaped cat-like single-line mouth in [OSCURO HEX]"`
  * `mueca-ondulada`: `"firmly closed wavy single-line mouth in [OSCURO HEX]"`
  * `boca-triangulo` (abierta): `"small open downward-pointing triangle mouth filled solidly with dark [OSCURO HEX] only"`
  * `sonrisa-dientes` (abierta): `"wide sharp-cornered grin filled solidly with dark [OSCURO HEX] and sharp bone white #DFDFDD triangular teeth"` *(si se usa, no escribir `teeth` en `FINAL:`)*.

### 4.5 Manos, Poses, Prendas y Calzado Plano
* **Manos (cero cubos — silueta tubular que ensancha):**
  * `estandar-angular` (default): `"slender arms flaring smoothly toward oversized stylized hands in [PIEL HEX] with flat angular separated fingers and a distinct thumb, fluid silhouette"`
  * `garra-afilada`: `"slender arms widening smoothly into oversized stylized hands in [PIEL HEX] with long sharp pointed claw-like fingers, fluid silhouette"`
  * `oscura-garra`: `"viewer-left arm and hand completely dark in [OSCURO HEX] with slender forearm widening smoothly into five sharp separated pointed fingers separated by thin bone white #DFDFDD inner lines; viewer-right arm and oversized stylized angular hand in [PIEL HEX], empty"`
  * `ambas-oscuras`: `"both arms and oversized stylized hands completely dark in [OSCURO HEX] with slender forearms widening smoothly into sharp separated pointed claw-like fingers separated by thin bone white #DFDFDD inner lines"`
  * `sosteniendo-carpeta`: `"viewer-right hand in [PIEL HEX] holding a flat [OSCURO HEX] folder tucked vertically against the right hip, thumb resting on the front cover and sharp pointed fingers gripping the outer edge"`
  * `titeres-mano`: `"both hands wearing flat angular sock-puppet mittens in bone white #DFDFDD and muted steel #7C7D83 with circular googly-eye discs and open dark [OSCURO HEX] mouths"`
* **Extremidades-Objeto (`LIMB-OBJECT` — opcional):**
  * `brazo-compas`: `"viewer-left forearm replaced from the elbow by a giant flat geometric drafting compass in bone white #DFDFDD and plum charcoal #312B3B with a sharp needle point and pencil tip"`
  * `brazo-regla`: `"viewer-left forearm replaced from the elbow by a giant flat geometric ruler blade in bone white #DFDFDD with dark measurement tick marks"`
  * `pierna-pluma`: `"viewer-right lower leg replaced below the knee by a giant flat geometric fountain pen nib in bone white #DFDFDD with a dark diamond breather hole"`
  * `piernas-aguja`: `"both lower legs tapering into ultra-sharp needle-thin geometric points in [OSCURO HEX] with no shoes"`
* **Poses (fijando lados `viewer-left` / `viewer-right` y equilibrio visual):**
  * `frontal-estatica` (default): `"symmetrical standing frontal pose, balanced center of gravity, both arms hanging straight at the sides slightly away from the torso, ruler-straight parallel legs"`
  * `manos-cintura`: `"symmetrical standing frontal pose, both hands resting on the hips with sharp angular elbows pointing outward, ruler-straight parallel legs"`
  * `asimetrica-relajada`: `"standing frontal pose, viewer-left arm hanging naturally at the side, viewer-right hand resting on the right hip with elbow angled outward, ruler-straight parallel legs"`
  * `acecho-arrodillado` *(requiere boceto de pose adjunto)*: `"three-quarter kneeling pounce pose on all fours: chest lowered low near the ground, viewer-left forearm and spread clawed hand resting flat forward, viewer-right hand resting forward, hips raised high, and both knees resting on the ground with lower legs and boots folded backward behind the knees"`
* **Prendas sin costuras ni ruido:**
  * Añadir siempre `"completely plain unlined flat polygon [garment] with clean outer edges"`.
  * Si una prenda temática tiene púas, alas o detalles dorsales, añadir: `"completely smooth plain sleeves and smooth shoulders, dorsal spikes placed ONLY along the center back spine and tail"`.
* **Calzado (100 % plano, sin tacón ni doblez):**
  * `botas-bajas` (default): `"symmetrical front-facing low boots in [OSCURO HEX] shaped as simple flat-bottomed geometric blocks, completely flat horizontal soles resting level on the ground with zero heel, smooth cylindrical ankle shafts with no folded cuff, toes angled slightly outward in an open V-stance"`
  * `botas-altas`: `"symmetrical front-facing tall knee-high boots in [OSCURO HEX] shaped as simple flat-bottomed geometric blocks, completely flat horizontal soles resting level on the ground with zero heel, smooth cylindrical upper shafts with no folded cuff, toes angled slightly outward in an open V-stance"`
  * `calcetines-rayas`: `"flat-bottomed dark [OSCURO HEX] shoes paired with bone white #DFDFDD knee socks featuring two thin horizontal stripes in [MICRO HEX 1] and [MICRO HEX 2]"`
* **Unión cabeza-cuerpo (cuello flotante característico de la serie):**
  * `a` (default): `"small clean gap of background color between chin and collar"`
  * `b`: `"only a flat dusty sage #839395 neck block between chin and collar, with a clean background gap below the chin"`

---

## 5. Protocolo de Referencias (`.png`) y Modos de Producción

### 5.1 Referencias `.png` (Regla de pertinencia estricta)
Se adjuntan **únicamente** las referencias que aportan un rasgo concreto necesario (evitando hojas sucias o con texto).

* `Image 1` (obligatoria en `MODO CREAR`): `ancla-estilo-oc01-3x4.png`  
  `"Image 1: art style and shape language ONLY, not the character."`
* Adjuntos opcionales según necesidad (`Image 2, 3, 4...`):
  * `imagen-1.png` → botas bajas planas y manos angulares claras
  * `imagen-2.png` → uniforme escolar (chaleco y corbata)
  * `imagen-3.png` → brazo-compás y piernas largas con botas altas
  * `imagen-4.png` → brazos y manos completamente oscuras con dedos afilados
  * `imagen-5.png` → brazo-regla y falda en bloque diagonal
  * `imagen-6.png` → títeres de mano y parcheado geométrico
  * `imagen-7.png` → traje formal de profesor, monóculo y piernas-aguja
  * `imagen-8.png` → peto con tirantes, plumas en cabeza y calcetines a rayas
  * `imagen-9.png` → polo oscuro y marca plana en el pelo
  * `[boceto-pose.png]` (recorte limpio sin marca de agua ni texto) → `"Image N: skeletal pose and body angle ONLY. Do not copy sketch lines, face, or style."`
  * `[OC-aprobado.png]` (en `MODO RE-TOMA / BUSTO / FIX`) → `"Image 1: exact character identity reference. Keep exact face, hairstyle, skin tone, colors, and outfit."`

### 5.2 Los 7 Modos de Producción
1. **MODO CREAR — Estudiante / Bully:** Cuerpo completo 3:4, complexión `estudiante`.
2. **MODO CREAR — Profesor / Autoridad:** Cuerpo completo 3:4, complexión `profesor` (torso alargado, cintura estrecha, piernas aguja).
3. **MODO CREAR — Criatura / Objeto-Extremidad:** Integra `brazo-compas`, `brazo-regla`, `pierna-pluma` o `piernas-aguja`.
4. **MODO DÚO / ESCENA (2 OCs):** Genera dos personajes lado a lado (`CHARACTER 1 (left)` y `CHARACTER 2 (right)`) con paletas y rasgos independientes en el mismo lienzo.
5. **MODO RE-TOMA / POSE:** Bloquea `Image 1` (OC ya aprobado) y cambia únicamente postura, manos y expresión.
6. **MODO BUSTO / EXPRESIÓN:** Encuadre `chest-up portrait` centrado en lectura facial, cejas, ojos y boca.
7. **MODO FIX QUIRÚRGICO:** Parte de `Image 1` (el resultado con un defecto puntual) y reescribe únicamente la línea afectada manteniendo intacto el resto.

---

## 6. Plantillas Compiladoras EN (100 % Inglés)

### 6.1 Plantilla A — MODO CREAR (Estudiantes, Profesores y Criaturas)
```text
Image 1: art style and shape language ONLY, not the character.
[Image 2: full-body reference for X ONLY. Do not copy face, hair, clothes or identity.]
[Image 3: skeletal pose and body angle ONLY. Do not copy sketch lines, face, or style.]

Create ONE original character in FPE art style, full body, centered, vertical 3:4, plain solid background in paper gray #DBDCD7, clean empty backdrop. [Text: "X" only if explicitly requested.]

POSE & PROPORTIONS: [EXPLICIT ARCHETYPE BUILD]. [FIXED POSE WITH VIEWER-LEFT / VIEWER-RIGHT AND BALANCED CENTER OF GRAVITY]. Hair: [HAIR PRESET + EXACT LENGTH]. Clothes: 3 big flat geometric polygons. [Two / Three] hard diagonal shadow cuts in dusty sage #839395 placed strictly on [EXACT ZONES], 100% solid opaque fills.

STYLE & COLOR: Single crisp uniform-weight outline in [DARK NAME + HEX] with closed flat geometric polygon shapes, zero double lines, 100% solid flat color fills only. Background paper gray #DBDCD7. [SKIN RULE WITH CONTRAST LOCK]. One dark [DARK NAME + HEX] for all dark fills and outlines. Micro-colors: [NAME + HEX / omitted]. Accessories: [NAME + HEX / omitted]. Thin bone white #DFDFDD or muted steel #7C7D83 inner lines ONLY to separate overlapping dark clothing folds and dark fingers.

HEAD: [HAIR COLOR + PRESET + LENGTH], [CRANIAL / SMOOTH CLEAN CROWN], [PINNED NOTE OR BANG MARK].
FACE: [FACIAL SKIN COLOR LOCK], [EYES] [PUPIL MODIFIER], [EYEBROWS]; [MOUTH]. [If bang shadow: Hard dusty sage #839395 shadow cut cast cleanly across the upper half of the face below the bangs.]
HEAD-BODY: [a / b].
CLOTHES: [3-4 COMPLETELY PLAIN UNLINED FLAT POLYGON GARMENTS].
HANDS: [FLUID HANDS PRESET].
[LIMB-OBJECT: IF APPLICABLE.]
SHOES: [FLAT-BOTTOMED ZERO-HEEL GEOMETRIC BOOTS PRESET].
[TAIL / ACCESSORIES: IF APPLICABLE.]

FINAL: one character, one dark tone, single crisp uniform outline, closed geometric polygons, fluid angular silhouette, 100% solid flat opaque colors, no pure black, no extra people[if no text: , no letters or numbers].
```

### 6.2 Plantilla B — MODO DÚO / ESCENA (2 Personajes)
```text
Image 1: art style and shape language ONLY, not the characters.
[Image 2: character reference for left character ONLY.]
[Image 3: character reference for right character ONLY.]

Create TWO original characters standing side by side in FPE art style, full body, horizontal 4:3, plain solid background in paper gray #DBDCD7, clean empty backdrop.

STYLE & COLOR: Single crisp uniform-weight outline in plum charcoal #312B3B with closed flat geometric polygon shapes, zero double lines, 100% solid flat color fills only. Hard diagonal shadow cuts in dusty sage #839395, 100% solid opaque fills. Thin bone white #DFDFDD or muted steel #7C7D83 inner lines ONLY to separate overlapping dark folds.

CHARACTER 1 (viewer-left): [ARCHETYPE BUILD], [POSE], [SKIN LOCK], [HEAD + HAIR + CRANIAL], [FACE + EXPRESSION], [CLOTHES], [HANDS], [SHOES].
CHARACTER 2 (viewer-right): [ARCHETYPE BUILD], [POSE], [SKIN LOCK], [HEAD + HAIR + CRANIAL], [FACE + EXPRESSION], [CLOTHES], [HANDS], [SHOES].

FINAL: two distinct characters, single crisp uniform outline, closed geometric polygons, 100% solid flat opaque colors, no pure black, no extra background people, no letters or numbers.
```

### 6.3 Plantilla C — MODO RE-TOMA / BUSTO / FIX QUIRÚRGICO
```text
Image 1: exact character identity reference. Keep exact face, hairstyle, skin tone, palette, and outfit intact.
[Image 2: skeletal pose reference ONLY. Do not copy sketch lines or style.]

[MODE INSTRUCTION:
- RE-TOMA: Keep exact character from Image 1 in FPE art style, full body, vertical 3:4, plain solid background in paper gray #DBDCD7, but change ONLY the pose and expression to: [NEW POSE + NEW HANDS + NEW FACE EXPRESSION].
- BUSTO: Crop to a chest-up portrait of the exact character from Image 1 in FPE art style, square 1:1 or 3:4, plain solid background in paper gray #DBDCD7, focusing on clear facial expression: [NEW EYES + NEW EYEBROWS + NEW MOUTH].
- FIX QUIRÚRGICO: Edit Image 1 in FPE art style keeping 95% of the image identical. Fix ONLY this specific defect: [EXACT SURGICAL CORRECTION].]

STYLE & COLOR: Maintain single crisp uniform-weight outline in plum charcoal #312B3B, closed flat geometric polygons, 100% solid flat opaque fills, hard diagonal shadow cuts in dusty sage #839395, and zero double lines.

FINAL: exact same character identity, single crisp uniform outline, closed geometric polygons, 100% solid flat opaque colors, no pure black, no extra people.
```

---

## 7. Tabla de Diagnóstico de Fallos + Memoria Institucional

| Fallo detectado en pruebas | Causa raíz en Nano Banana 2.1 | Parche obligatorio en `v7.1` / `MODO FIX` |
|---|---|---|
| Cara/cuello salen blancos con pelo blanco y piel gris | *Color bleeding* al repetir `#DFDFDD` en pelo y fondo | Declarar contraste explícito en `STYLE & COLOR` y `FACE`: `"skin tone strictly muted steel #7C7D83 on face, neck, hands, and legs, clearly darker than bone white #DFDFDD hair"` |
| Masas oscuras (garras o abrigos) se ven como manchas negras sin forma | Ausencia de línea clara interna separando planos | Declarar `"thin bone white #DFDFDD or muted steel #7C7D83 inner lines ONLY to separate overlapping dark clothing folds and dark fingers"` |
| Líneas dobles o trazo tipo boceto | Palabras como `"vector-like"`, `"draw"` o `"sketch"` | Usar `"single crisp uniform-weight outline, closed flat geometric polygon shapes, zero double lines"` |
| Cuernos fantasma heredados de `Image 1` | `HEAD` sin especificar coronilla lisa cuando no hay cuernos | Incluir `"smooth clean crown of the head with flat hair top"` siempre que `Craneal = ninguno` |
| Piernas salen gruesas o cortas | Falda hasta el tobillo o complexión `"default"` sin medidas | Fijar largo de falda encima de rodilla y usar `"extra-long ruler-straight needle-thin parallel legs"` |
| Botas salen curvas o con tacón | Palabra `"boots"` sin bloqueo de suela | Usar `"flat-bottomed geometric blocks, completely flat horizontal soles resting level on the ground with zero heel, no folded cuff"` |
| Carpeta o útiles flotando o mano torcida | Falta de anclaje físico al cuerpo | Fijar `"tucked vertically against the right hip, thumb on front cover and sharp fingers gripping the outer edge"` |
| Púas o detalles invaden hombros y mangas | Descripción general de prenda temática | Añadir `"completely smooth plain sleeves and smooth shoulders, dorsal spikes placed ONLY along center back spine and tail"` |
| Sombra `#839395` invade el pelo o crea triángulos aleatorios | Cortes de sombra sin ubicación declarada | Anclar zona exacta: `"placed strictly on the neck block and lower right corner of the skirt"` |

---

## 8. Checklists de Auditoría

### Pre-Entrega (antes de entregar el prompt compilado)
- [ ] **100 % Inglés puro** dentro del bloque de código EN (cero palabras en español).
- [ ] Cero palabras vetadas (`paper-cutout`, `cutout`, `boxy`, `tongue`, `pink`, `sketch`, `draw`, `3D`, `gradient`, etc.).
- [ ] Todos los colores usan nombre EN + HEX oficial (`#DBDCD7`, `#DFDFDD`, `#312B3B`/`#3D3744`, `#7C7D83`, `#839395` + máx. 3 de la lista de 42).
- [ ] Si hay piel gris (`#7C7D83` / `#6C6B74`) + pelo blanco (`#DFDFDD`), el candado de contraste facial está activo.
- [ ] Si hay masas oscuras grandes (`#312B3B`), la regla de **línea clara interna** (`#DFDFDD` / `#7C7D83`) está incluida.
- [ ] Complexión explícita, lados `viewer-left`/`viewer-right`, trazo único y botas sin tacón incluidos.
- [ ] Sin contradicciones entre el cuerpo del prompt y `FINAL:`.

### Post-Generación (auditoría de los peores resultados)
- [ ] ¿El tono de piel es idéntico en cara, cuello, manos y piernas?
- [ ] ¿El contorno es una sola línea limpia y cerrada sin dobles trazos?
- [ ] ¿Las masas oscuras tienen líneas internas claras que separen dedos y pliegues?
- [ ] ¿Las piernas son rectas y finas y las botas tienen suela 100 % plana sin tacón?
- [ ] ¿Las sombras `#839395` cayeron solo en las zonas ancladas?
- [ ] Si falla solo 1 rasgo, aplicar **MODO FIX QUIRÚRGICO** (Plantilla C) sobre esa imagen en vez de regenerar desde cero.