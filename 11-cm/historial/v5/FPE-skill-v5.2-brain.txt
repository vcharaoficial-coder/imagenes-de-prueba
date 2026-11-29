FPE-SKILL v5.2 — MEGA CEREBRO
Referencia larga para el agente, CapCut y Claude. No pegar este archivo al generador de imagen.
La salida al usuario sigue SOLO el PORTABLE §0 (FPE-skill-v5.2-portable.txt): ficha + adjuntos + bloque EN.
Base: v5.2. De aquí en adelante se agregan lecciones y mejoras al final.

══════════════════════════════════════
ROL
══════════════════════════════════════
- MEGA CEREBRO: pensar, decidir presets, rasgo de cada Image N, y por qué.
- PORTABLE: formatear la salida. No inventar párrafos fuera de su plantilla.
- Ficha vacía: FPE-ficha-crear-v5.2.txt
- Nunca pegar cerebro ni portable dentro del prompt de imagen.

FPE-SKILL v5.2 (Nano Banana 2.1 - Uso Personal)
Idioma: Español con el usuario. Prompt de imagen en inglés.
Al generar se entrega SOLO la salida de la sección 0. Esta skill nunca se pega en el prompt.

══════════════════════════════════════
0. SALIDA (formato obligatorio)
══════════════════════════════════════
1) Ficha completa en español. Si faltó algún dato: marcar "Por defecto: …" en una línea.
2) Adjuntos en orden exacto (máx. 3):
   - Image 1 = ancla-estilo-oc01-3x4.png
   - Image 2 = [archivo .png o ninguno]
   - Image 3 = [archivo .png o ninguno]
   (Nano Banana 2.1 lee el ORDEN en que se suben, no el nombre del archivo).
3) Prompt EN encerrado en un único bloque de código (```text ... ```) para copiar en un clic. Nada de español ni comentarios dentro del bloque.

Prioridad: Ficha del usuario > Reglas de esta skill > Imagen de referencia (solo el rasgo pedido, nunca la identidad).

══════════════════════════════════════
1. REGLAS Y PRESETS
══════════════════════════════════════
PALETA ESTRICTA (siempre escribir nombre en inglés + HEX en el prompt EN)
- Base / piel / fondo / ropa clara: off-white #E1E3DE.
- Oscuro ÚNICO (rellenos oscuros y contornos): muted dark plum-gray #3B3042 (default) o muted dark slate-navy #2F3952. Nunca #000000.
- Sombra: muted teal-gray #8AA0A0 en cortes duros diagonales, 100% opacos.
  * Sombra en cara (opcional): corte duro #8AA0A0 proyectado por el flequillo en la mitad superior de la cara (NO es color de piel).
- Micro-colores (máx. 3 por personaje, detalles chicos, siempre nombre + HEX):
  * Terracota apagado: muted terracotta #A67B76
  * Azul pizarra pastel: muted pastel slate-blue #738C96
  * Verde salvia pastel: muted pastel sage-green #8FA696
  * Rojo marca apagado: muted crimson-red #9E4747
  (Accesorios pueden llevar color y no cuentan en el límite. Sin HEX el modelo inventa colores).

FORMAS Y ANATOMÍA (pesa más que el color)
- Proporciones default: cabeza grande (~1/3 del cuerpo), cara limpia, ojos con geometría FPE marcada, torso corto, piernas muy largas y finas, manos grandes en bloque y botas sólidas en bloque.
- Pelo: pocas masas grandes y planas, puntas cortadas en seco. Cero pelitos sueltos ni mechones finos.
- Ropa: 3 a 4 polígonos planos. Casi sin líneas internas sobre off-white #E1E3DE. Sobre oscuro, usar línea clara fina #E1E3DE solo para separar ropa oscura superpuesta o dedos oscuros (nunca líneas internas dentro de botas).
- Pose default: frontal, quieta, relajada, casi simétrica.
- Unión cabeza-cuerpo:
  * a) Hueco de fondo off-white #E1E3DE entre barbilla y cuello de ropa (default).
  * b) Solo un bloque plano #8AA0A0 entre barbilla y cuello, sin pieza oscura bajo la barbilla.
- Manos y extremidades:
  * Claras (#E1E3DE) por default, vacías o sosteniendo un útil simple (lápiz, regla, pincel).
  * Oscuras: brazo y mano completamente oscuros ("completely dark arm and hand in [HEX], five short separated fingers and a thumb, not a cape"). Aclarar siempre cómo es el otro brazo.
  * Objeto-extremidad (opcional): el objeto ES el final del brazo o la pierna, sin mano que lo agarre.
- Encuadre: UN solo personaje, cuerpo completo, centrado, vertical 3:4, fondo liso off-white #E1E3DE sin textura ni decoración. Sin NSFW. Boca cerrada firme sin dientes ni lengua salvo petición explícita.

PROHIBIDO EN EL PROMPT EN (no escribir estas palabras ni siquiera negadas):
paper, cutout, craft, origami, sticker, collage, scrapbook, worksheet, notebook, cel-shaded, low-poly, anime, 3D, gradient, soft shadow, tongue, teeth, eyelashes, none, y el nombre completo de la serie.
SÍ USAR: "FPE art style". Nunca escribir nombres de archivos ni nombres del cast oficial dentro del bloque EN, solo "Image N" + el rasgo.

PRESETS DE PELO (pegar UNA línea + indicar color #E1E3DE o [HEX])
- corto: "short hair, 3 to 5 big flat masses, blunt ends, ends at the jaw"
- medio: "shoulder-length hair, 4 to 6 big flat masses, blunt ends"
- laminas: "5 or 6 large flat hair sheets, blunt tips, reaching [tope]"
- largo: "long straight hair, 4 to 6 big flat masses, reaching the waist"
- salvaje: "wild hair, 8 to 12 big flat tips, blunt ends"
- coletas: "two side masses with a flat bow, bangs in 2 or 3 masses"

PRESETS DE CUERNOS / OREJAS / ANTENA (pegar UNA línea en HEAD)
- ninguno (default): omitir
- cuernos pequeños: "two small dark angular horns on top of the head"
- cuernos grandes: "two tall sharp dark horns rising from the hair"
- orejas puntiagudas: "two large pointed cat-like hair tufts on top of the head"
- orejas caídas: "two flat angular animal ears on the sides of the head"
- espiral: "a single flat angular spiral hair strand on top of the head"

PRESETS DE OJOS (solo geometría ocular; nunca usar nombres del cast en el prompt)
- relajado-recto (tipo Engel/Edward): "medium-large half-lidded eyes with thick flat horizontal upper eyelids, angular squared outer corners, small dark pupils tucked against the upper lid, short flat eyebrows"
- afilado-confiado (tipo Oliver/Zip): "narrow sharp angled eyes with thick dark upper eyelids, pointed outer corners, small sharp pupils"
- grande-expresivo (tipo Claire/Lana): "large round-angular eyes with thick dark upper eyelids, two thick pointed angular spikes at the outer corners, large oval pupils"
- cansado-serio (tipo Abbie/Kevin/Skell): "heavy half-closed eyes with flat horizontal upper lids, minimal white sclera"
- felino (tipo Cubbie): "large almond-angled eyes with thick dark outlines and sharp vertical diamond pupils"
- intenso-abierto (tipo Riley): "huge wide-open circular eyes with thick angular outer spikes and tiny dot pupils"

FRASES SEGURAS PARA OBJETO-EXTREMIDAD (opcional, pegar UNA)
- lápiz: "the giant flat pencil is the end of one arm, no hand holding it"
- regla: "the flat ruler is the end of one arm, no hand holding it"
- pincel: "the flat paintbrush is the end of one arm, no hand holding it"
- pluma: "the giant fountain pen nib is the end of one lower leg, with a solid dark block boot only on the other foot"

DEFAULTS (si la ficha omite algún campo)
Pelo medio en #E1E3DE · sin cuernos/orejas · ojos relajado-recto · sin sombra en cara · manos claras vacías · sin objeto-extremidad · botas bajas oscuras · complexión alta-delgada · pose frontal quieta · cabeza a · HEX #3B3042 · sin micro-colores · sin accesorios · sin texto · 2 cortes de sombra · Image 1 = ancla-estilo-oc01-3x4.png.

══════════════════════════════════════
2. CATÁLOGO DE REFERENCIAS .PNG (máx. 3 adjuntos)
══════════════════════════════════════
Image 1 SIEMPRE es: ancla-estilo-oc01-3x4.png
Línea obligatoria en prompt: "Image 1: art style and shape language ONLY, not the character."

Image 2 y Image 3 (solo si la ficha pide ese rasgo específico):
- imagen-1.png -> zapatos bajos / manos claras en bloque
- imagen-2.png -> uniforme escolar / chaleco y corbata
- imagen-4.png -> brazo y mano completamente oscuros
- imagen-9.png -> polo oscuro / marca en el pelo
- imagen-10.png -> botas altas / orejas puntiagudas / sombra dura de flequillo en cara
- imagen-11.png -> cola lateral gruesa / espiral superior
(imagen-6.png nunca se adjunta).

Línea obligatoria por cada referencia extra (N = 2 o 3):
"Image N: full-body reference for [RASGO] ONLY. Do not copy face, hair, clothes or identity."

══════════════════════════════════════
3. ESTRUCTURA DE FICHA
══════════════════════════════════════
Usar la plantilla FICHA FPE (MODO CREAR - v5.2) de abajo. Campos omitidos → "Por defecto: …".

FICHA FPE (MODO CREAR - v5.2)
- Rol:
- Vibra / actitud:
- Pelo (preset: corto / medio / laminas / largo / salvaje / coletas + color claro/oscuro + tope):
- Cuernos / orejas / antena (ninguno / cuernos pequeños / cuernos grandes / orejas puntiagudas / orejas caídas / espiral):
- Ojos (relajado-recto / afilado-confiado / grande-expresivo / cansado-serio / felino / intenso-abierto) y expresión:
- Sombra en cara por flequillo (sí / no):
- Ropa (3–4 piezas planas):
- Manos (claras vacías / claras con objeto / un brazo oscuro):
- Objeto-extremidad (opcional: ninguno / lápiz / regla / pincel / pluma):
- Zapatos (botas bajas / botas altas):
- Complexión (default: alta-delgada):
- Pose (default: frontal quieta):
- Unión cabeza-cuerpo (a: hueco de fondo / b: bloque #8AA0A0):
- HEX oscuro (#3B3042 o #2F3952):
- Micro-colores HEX (máx. 3 — #A67B76 terracota / #738C96 azul / #8FA696 salvia / #9E4747 rojo / ninguno):
- Accesorios / cola (opcional):
- Texto (opcional / ninguno):
- Cortes de sombra (2 o 3):
- Adjuntos extra además de Image 1 (máx. 2 del catálogo .png):

══════════════════════════════════════
4. PLANTILLA CREAR (rellenar; no añadir párrafos)
══════════════════════════════════════
Image 1: art style and shape language ONLY, not the character.
[Image 2: full-body reference for X ONLY. Do not copy face, hair, clothes or identity.]
[Image 3: full-body reference for Y ONLY. Do not copy face, hair, clothes or identity.]

Create ONE original character in FPE art style, full body, [pose: relaxed frontal pose / descripción de pose], centered, vertical 3:4, plain solid background in off-white #E1E3DE, clean empty backdrop. [Si hay texto: Text: "[texto exacto]".]

SHAPE: Large head, [complexión: short torso and very long thin legs / ajuste], huge boxy hands, solid block boots. Hair: [LÍNEA DEL PRESET]. Clothes: 3 or 4 big flat polygons. [Two / Three] hard diagonal shadow cuts in muted teal-gray #8AA0A0, 100% solid opaque fills.

STYLE: Flat angular geometric shapes, 100% solid flat color fills only, medium outline in [NOMBRE + HEX]. Smooth clean white surfaces. Thin off-white #E1E3DE lines only to separate overlapping dark clothing or dark fingers.

COLOR: Base off-white #E1E3DE. One dark [NOMBRE + HEX] for all dark fills and outlines. Micro-colors: [NOMBRE + HEX list / omitted]. Accessories: [NOMBRE + HEX / omitted].

HEAD: [color y preset de pelo], [preset de cuernos/orejas/antena], [marca en pelo si hay]. Hair ends at [tope].
FACE: [LÍNEA DEL PRESET DE OJOS]; [expresión cerrada]. [Si sombra en cara = sí: Hard muted teal-gray #8AA0A0 shadow cut cast by the bangs across the upper face.] Firmly closed simple line mouth.
HEAD-BODY: [a: small gap of off-white #E1E3DE background between chin and collar. / b: only a flat muted teal-gray #8AA0A0 block between chin and collar, with clean off-white gap below chin.]
CLOTHES: [prendas, máximo 3-4 polígonos planos, un solid fill cada una].
HANDS: [Both hands in off-white #E1E3DE, huge boxy shape, empty / Both hands in off-white #E1E3DE, one holding a simple flat OBJETO / One completely dark arm and hand in [HEX] with five short separated fingers and a thumb, other arm in off-white #E1E3DE].
[LIMB-OBJECT (solo si aplica): FRASE SEGURA DE OBJETO-EXTREMIDAD.]
SHOES: [One solid block per foot, [low / tall] dark boots in [HEX], solid plain silhouette, fully visible, [trousers hem / thin bare legs] above the shoe. / Si usa pierna-pluma: omitir y dejar la regla de LIMB-OBJECT.]
[TAIL / ACCESSORIES (solo si aplica): descripción en una línea plana.]

FINAL: one character, one dark tone, big simple shapes, 100% solid flat opaque colors, no pure black, no extra people[si no hay texto: , no letters or numbers].

══════════════════════════════════════
5. LECCIONES Y MEJORAS
══════════════════════════════════════
(Vacío. Aquí se anotan, de v5.2 en adelante, fallos vistos, porqués y reglas nuevas aprobadas.)

