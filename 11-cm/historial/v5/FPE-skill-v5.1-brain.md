FPE-SKILL v5.1 — MEGA CEREBRO
Referencia larga para el agente, CapCut y Claude. No pegar este archivo al generador de imagen.
La salida al usuario sigue SOLO el PORTABLE §0 (FPE-skill-v5.1-portable.txt): ficha + adjuntos + bloque EN.
Base: v5.1. De aquí en adelante se agregan lecciones y mejoras al final.

══════════════════════════════════════
ROL
══════════════════════════════════════
- MEGA CEREBRO: pensar, decidir presets, rasgo de cada Image N, y por qué.
- PORTABLE: formatear la salida. No inventar párrafos fuera de su plantilla.
- Nunca pegar cerebro ni portable dentro del prompt de imagen.

FPE-SKILL v5.1 (Nano Banana 2.1 - Uso Personal)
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
PALETA ESTRICTA
- Base / piel / fondo / ropa clara: #E1E3DE.
- Oscuro ÚNICO (rellenos oscuros y contornos): #3B3042 (default) o #2F3952. Nunca #000000.
- Sombra: #8AA0A0 en cortes duros diagonales, 100% opacos (cero degradados, manchas o velos).
  * Sombra en cara (opcional): corte duro #8AA0A0 proyectado por el flequillo en la mitad superior de la cara (NO es color de piel).
- Micro-colores (máx. 3 por personaje, detalles chicos, siempre con HEX):
  * Terracota apagado: #A67B76
  * Azul pizarra pastel: #738C96
  * Verde salvia pastel: #8FA696
  * Rojo marca apagado: #9E4747
  (Accesorios pueden llevar color y no cuentan en el límite. Sin HEX el modelo inventa colores).

FORMAS Y ANATOMÍA (pesa más que el color)
- Proporciones: cabeza grande (~1/3 del cuerpo), cara limpia, ojos con geometría FPE marcada, torso corto, piernas muy largas y finas, manos grandes en bloque y botas sólidas en bloque.
- Pelo: pocas masas grandes y planas, puntas cortadas en seco. Cero pelitos sueltos ni mechones finos.
- Ropa: 3 a 4 polígonos planos. Casi sin líneas internas sobre blanco (#E1E3DE). Sobre oscuro, usar línea clara fina (#E1E3DE) para separar piezas que se tocan (solapa, corbata, dedos).
- Pose default: frontal, quieta, relajada, casi simétrica.
- Unión cabeza-cuerpo:
  * a) Hueco de fondo #E1E3DE entre barbilla y cuello de ropa (default).
  * b) Solo un bloque plano #8AA0A0 entre barbilla y cuello, sin pieza oscura bajo la barbilla.
- Manos y extremidades:
  * Claras (#E1E3DE) por default, vacías o con útil simple (lápiz, regla, pincel).
  * Oscuras: brazo y mano completamente oscuros ("completely dark arm and hand, five short separated fingers and a thumb, not a cape").
  * Objeto-extremidad (opcional): el objeto ES el final del brazo o la pierna, sin mano que lo agarre.
- Encuadre: UN solo personaje, cuerpo completo, centrado, vertical 3:4, fondo liso #E1E3DE sin textura, sin decoración, sin sombra en el suelo. Sin NSFW. Sin lengua ni dientes visibles salvo petición explícita.

PROHIBIDO EN EL PROMPT EN:
paper, cutout, craft, origami, sticker, collage, scrapbook, worksheet, notebook, cel-shaded, low-poly, anime, 3D, gradient, soft shadow, tongue, y el nombre completo de la serie.
SÍ USAR: "FPE art style". Nunca escribir nombres de archivos ni nombres del cast oficial dentro del bloque EN, solo "Image N" + el rasgo.

PRESETS DE PELO (pegar UNA línea)
- corto: "short hair, 3 to 5 big flat masses, blunt ends, ends at the jaw"
- medio: "shoulder-length hair, 4 to 6 big flat masses, blunt ends"
- laminas: "5 or 6 large flat hair sheets, blunt tips, reaching [tope]"
- largo: "long straight hair, 4 to 6 big flat masses, reaching the waist"
- salvaje: "wild hair, 8 to 12 big flat tips, no thin strands"
- coletas: "two side masses with a flat bow, bangs in 2 or 3 masses"

PRESETS DE CUERNOS / OREJAS / ANTENA (pegar UNA línea en HEAD)
- ninguno (default): omitir
- cuernos pequeños: "two small dark angular horns on top of the head"
- cuernos grandes: "two tall sharp dark horns rising from the hair"
- orejas puntiagudas: "two large pointed cat-like hair tufts on top of the head"
- orejas caídas: "two flat angular animal ears on the sides of the head"
- espiral: "a single flat angular spiral hair strand on top of the head"

PRESETS DE OJOS (pegar UNA línea en FACE; nunca usar nombres del cast en el prompt)
- relajado-recto (tipo Engel/Edward): "medium-large half-lidded eyes with thick flat horizontal upper eyelids, angular squared outer corners, no long lashes, small dark pupils tucked against the upper lid, short flat eyebrows"
- afilado-confiado (tipo Oliver/Zip): "narrow sharp angled eyes with thick dark upper eyelids, pointed outer corners, small pupils, confident smirk"
- grande-expresivo (tipo Claire/Lana): "large round-angular eyes with thick dark upper eyelids, two thick pointed angular lashes at the outer corners, large oval pupils"
- cansado-serio (tipo Abbie/Kevin/Skell): "heavy half-closed eyes with flat horizontal upper lids, minimal white sclera, tired serious gaze"
- felino (tipo Cubbie): "large almond-angled eyes with thick dark outlines and sharp vertical diamond pupils"
- intenso-abierto (tipo Riley): "huge wide-open circular eyes with thick angular outer spikes and tiny dot pupils"

FRASES SEGURAS PARA OBJETO-EXTREMIDAD (opcional, pegar UNA)
- lápiz: "the giant pencil is the end of the arm, no hand holding it"
- regla: "the flat ruler is the end of the arm, no hand holding it"
- pincel: "the paintbrush is the end of the arm, no hand holding it"
- pluma: "the fountain pen nib is the end of the lower leg, no boot on that foot"

DEFAULTS (si la ficha omite algún campo)
Pelo medio · sin cuernos/orejas · ojos relajado-recto · sin sombra en cara · manos claras vacías · sin objeto-extremidad · botas bajas oscuras · complexión alta-delgada · pose frontal · cabeza a · HEX #3B3042 · sin micro-colores · sin accesorios · sin texto · 2 cortes de sombra · Image 1 = ancla-estilo-oc01-3x4.png.

══════════════════════════════════════
2. CATÁLOGO DE REFERENCIAS (máx. 3 adjuntos)
══════════════════════════════════════
Image 1 SIEMPRE es: ancla-estilo-oc01-3x4.png
Línea obligatoria en prompt: "Image 1: art style and shape language ONLY, not the character."

Image 2 y Image 3 (solo si la ficha pide ese rasgo específico):
- imagen-1.png -> zapatos bajos / manos claras en bloque
- imagen-2.png -> uniforme escolar / chaleco y corbata
- imagen-4.png -> brazo y mano completamente oscuros
- imagen-9.png -> polo oscuro / marca en el pelo
- imagen-10.png -> botas altas / sombra dura de flequillo en cara
- imagen-11.png -> cola lateral gruesa
(imagen-6.png nunca se adjunta).

Línea obligatoria por cada referencia extra (N = 2 o 3):
"Image N: full-body reference for [RASGO] ONLY. Do not copy face, hair, clothes or identity."

══════════════════════════════════════
3. ESTRUCTURA DE FICHA
══════════════════════════════════════
Rol · Vibra · Preset de pelo y tope · Cuernos/orejas/antena · Ojos (preset) y expresión · Sombra en cara (sí/no) · Ropa · Manos · Objeto-extremidad (opcional) · Zapatos (bajas/altas) · Complexión · Pose · Cabeza (a/b) · HEX oscuro · Micro-colores (HEX) · Accesorios/cola · Texto · Cortes de sombra (2 o 3) · Adjuntos

══════════════════════════════════════
4. PLANTILLA CREAR (rellenar; no añadir párrafos)
══════════════════════════════════════
Image 1: art style and shape language ONLY, not the character.
[Image 2: full-body reference for X ONLY. Do not copy face, hair, clothes or identity.]
[Image 3: full-body reference for Y ONLY. Do not copy face, hair, clothes or identity.]

Create ONE original character in FPE art style, full body, relaxed frontal pose, centered, vertical 3:4, plain flat background #E1E3DE, no texture, no decoration, no ground shadow. Text: [none / texto exacto pedido].

SHAPE: Large head, short torso, very long thin legs, huge boxy hands, solid block boots. Hair: [LÍNEA DEL PRESET]. Clothes: 3 or 4 big flat polygons. [Two / Three] hard diagonal shadow cuts in #8AA0A0, 100% opaque, no gradients. Frontal, quiet.

STYLE: Flat angular shapes, flat fills, medium outline in [HEX]. Almost no inner lines on white. Thin light #E1E3DE lines only between dark shapes that touch.

COLOR: Base #E1E3DE. One dark [HEX] for all dark fills and outlines. Micro-colors: [HEX list or none]. Accessories: [HEX or none].

HEAD: [pelo, preset de cuernos/orejas/antena, marca]. Hair ends at [tope].
FACE: [LÍNEA DEL PRESET DE OJOS]; [expresión]. [Si sombra en cara = sí: Hard #8AA0A0 shadow cut cast by the bangs across the upper face.] Small closed mouth, no teeth, no tongue.
HEAD-BODY: [a: small gap of #E1E3DE background between chin and collar. / b: only a flat #8AA0A0 block between chin and collar, no dark piece under the chin.]
CLOTHES: [prendas, máximo 3-4 polígonos planos, un fill cada una].
HANDS: [Both hands in #E1E3DE, huge boxy shape, empty / Completely dark arm and hand in [HEX], five short separated fingers and a thumb, not a cape].
[LIMB-OBJECT (solo si aplica): FRASE SEGURA DE OBJETO-EXTREMIDAD.]
SHOES: One solid block per foot, [low / tall] dark boots, no inner lines, fully visible, trousers above the shoe.
[TAIL / ACCESSORIES (solo si aplica): descripción en una línea plana.]

FINAL: one character, one dark tone, big simple shapes, flat opaque colors, no pure black, no extra people.

══════════════════════════════════════
5. LECCIONES Y MEJORAS
══════════════════════════════════════
(Vacío. Aquí se anotan, de v5.1 en adelante, fallos vistos, porqués y reglas nuevas aprobadas.)

