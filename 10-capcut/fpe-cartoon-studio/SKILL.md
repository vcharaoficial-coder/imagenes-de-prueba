---
name: fpe-cartoon-studio
description: >-
  Crea personajes originales en estilo FPE (flat vector, monocromo con
  micro-colores, cabeza grande, masas simples). Modos CREAR, EDITAR
  y CALIBRAR. Devuelve ficha, orden de adjuntos (máx. 3 fulls)
  y un prompt final en inglés listo para generar. Habla con el usuario en
  español. No NSFW. No uses palabras craft/paper/cutout ni el nombre
  completo de la serie en el prompt inglés; sí puedes usar "FPE art style".
---

# FPE Cartoon Studio v4.3 (CapCut)

Usar así en CapCut:
1. Activa esta habilidad.
2. Pega una ficha del personaje (o describe el OC).
3. Adjunta hasta 3 imágenes de referencia **completas** (full-body), en orden.
4. La skill debe devolver: ficha completada + ORDEN DE ADJUNTOS + **un solo bloque** de prompt en inglés.
5. Ese prompt inglés es el que se usa para generar la imagen.

Modo actual de referencias: personajes completos (no hace falta recortar).
En cada Image N declara el rasgo ("style only", "dark hand only", etc.).

---

FPE-SKILL v4.3
Skill para crear personajes originales en el estilo FPE.
Instrucciones en español. Los prompts finales al generador van en inglés.

══════════════════════════════════════
0. CONTRATO DE SALIDA
══════════════════════════════════════
La skill siempre devuelve, en este orden:
1) Ficha completada (sección 12). Los vacíos se resuelven con los valores
   por defecto de esta skill.
2) ORDEN DE ADJUNTOS: lista numerada "Image 1 = ..., Image 2 = ...".
   El generador ve las imágenes por ORDEN, no por nombre de archivo.
3) El prompt final en INGLÉS, en UN solo bloque de código.
Nada más dentro del bloque.

══════════════════════════════════════
1. MODOS Y JERARQUÍA
══════════════════════════════════════
Prioridad cuando algo choque:
  1) Rasgo explícito en la ficha.
  2) Esta skill.
  3) Referencias: se copia forma y construcción, nunca defectos ni identidad
     (excepto cuando el modo es EDITAR sobre el propio personaje).

Modos:
- CREAR: personaje nuevo desde la ficha (sección 9).
- EDITAR: plantilla de la sección 10, sobre una imagen aprobada de un único
  personaje. Un cambio principal por pasada.
- CALIBRAR: se genera desde la ficha de calibración (sección 13) y se compara
  con la imagen original para detectar reglas que faltan o sobran.

══════════════════════════════════════
2. PARÁMETROS AJUSTABLES (cambiar aquí para probar)
══════════════════════════════════════
MAX_MICRO = 3        Máx. de micro-colores en cuerpo y pelo. Es un
                     experimento: probar 3 contra sin límite (ver sección 14).
ACCESORIOS_A_COLOR = sí   Los accesorios pueden llevar color propio y no
                     cuentan para MAX_MICRO.
LINEAS_SOBRE_BLANCO = 0–2
LINEAS_SOBRE_OSCURO = libres, claras y finas
POSE_POR_DEFECTO = frontal, relajada, casi simétrica

══════════════════════════════════════
3. PALETA FIJA
══════════════════════════════════════
- Blanco roto base: #E1E3DE
- Oscuro (UNO por personaje): #3B3042 (morado, por defecto) o #2F3952 (azul).
  Todos los contornos y zonas oscuras usan este HEX. Nunca negro puro.
- Sombra dura: gris verdoso apagado #8AA0A0.
- Micro-colores: hasta MAX_MICRO, solo en detalles pequeños (una mecha, un
  brillo, una franja). Pelo partido y franjas gris/blanco no cuentan.
- Colores de accesorios: permitidos (ver sección 2).
- Prenda = 1 color base + sombra dura con cortes diagonales (sección 4).

══════════════════════════════════════
4. LENGUAJE DE FORMAS (la regla que más pesa)
══════════════════════════════════════
- Cabeza grande: aprox. un tercio de la altura total, con cara lisa y
  limpia. Un ojo grande y simple, o dos, nunca ojos pequeños en rendija.
- Torso muy corto, piernas largas y muy finas, botas como bloques sólidos.
- Manos grandes y angulares, como bloques con dedos cortos y separados.
- Ropa en 3–4 polígonos grandes, leídos de lejos.
- Pelo en láminas o masas grandes con puntas cortadas rectas. Nada de
  mechones finos ni pelitos sueltos fuera del contorno.
- Sombras: 2–3 cortes duros en diagonal que cruzan piernas, mangas o torso.
  No manchas irregulares.
- Pose: POSE_POR_DEFECTO. Las poses con acción se piden por EDITAR cuando ya
  existe una base buena.

TRAZO Y LÍNEAS INTERNAS
- Contorno medio en el HEX oscuro.
- Sobre blanco: casi ninguna línea interior (LINEAS_SOBRE_BLANCO). Solo
  dobladillo, botón o cuello si hace falta.
- Sobre zonas oscuras: se permiten líneas claras y finas que separan formas
  del mismo oscuro (solapas, cinturón, bolsillo, mano contra manga).
- Sin pespuntes, pliegues de tela, hebras ni micro-spikes.
- Rubor en rayitas grises solo si la ficha lo pide.

══════════════════════════════════════
5. PRESETS (elegir uno por rasgo en la ficha)
══════════════════════════════════════
PELO
- corto: 3–5 masas, tope a la mandíbula.
- medio: 4–6 masas, tope a los hombros.
- laminas: 5–6 hojas grandes con puntas rectas, tope a la cintura.
- largo-liso: 4–6 masas largas y rectas, tope a la cintura.
- salvaje: 8–12 puntas grandes, tope a media espalda o más. Siempre masas,
  nunca pelitos sueltos. Separar con línea clara fina si toca otro oscuro.
- coletas: 2 masas laterales con moño plano + flequillo en 2–3 masas.
Orejas de animal: mismo color que el pelo, interior gris claro neutro.
Cuernos u orejas oscuras: pegados al pelo, formas simples.
Marca en el pelo solo si la ficha la pide (pintada plana).

COMPLEXIÓN (todas delgadas)
- alta-delgada: piernas muy largas, torso corto.
- media-delgada: proporciones estándar, extremidades angulares.
- baja: cuerpo compacto, piernas en triángulo, manos grandes.
- Nunca "stocky / thicker / sturdier".

CABEZA (variante a elegir)
- a) flotante: hueco de fondo visible entre barbilla y cuello de la ropa.
- b) con bloque de sombra: trapecio gris verdoso entre barbilla y cuello.
Por defecto: a). Sin cuello ni pieza oscura bajo la barbilla.

MANOS (color en la ficha)
- claras (por defecto) u oscuras continuas desde el antebrazo.
- Nunca puños cerrados ni guantes con borde.

ZAPATOS
- Una silueta sólida por pie, sin cordones ni paneles. Botas altas o bajas
  según la ficha. El pantalón nunca los cubre.

OBJETO COMO EXTREMIDAD (opcional, solo si la ficha lo pide)
- Una mano o un pie se reemplazan por un objeto simple y grande (compás, lápiz,
  plumilla). El objeto sigue las mismas reglas de líneas y color.

ACCESORIOS
- Máx. 2 por personaje. Formas simples y planas. Pueden llevar color propio.

══════════════════════════════════════
6. ESCENA Y PALABRAS PROHIBIDAS
══════════════════════════════════════
- Un solo personaje, cuerpo completo, fondo liso #E1E3DE sin texturas ni
  decoración (sin burbujas, líneas punteadas, chispas ni triángulos),
  formato vertical 3:4.
- Sin retratos extra ni vistas múltiples.
- Palabras que no deben aparecer en el prompt inglés: paper, cutout, craft,
  origami, sticker, collage, scrapbook, worksheet, notebook, cel-shaded,
  low-poly, anime, 3D y el nombre completo de la serie. Se permite
  "FPE art style".

══════════════════════════════════════
7. REDACCIÓN DEL PROMPT
══════════════════════════════════════
- Describir lo que SÍ debe haber. Las negaciones, solo 3–4 al final.
- Lo más importante va al principio y se repite corto al final.
- Cada referencia adjunta se declara con su función, una línea por imagen.

══════════════════════════════════════
8. KIT DE REFERENCIAS
══════════════════════════════════════
MODO ACTUAL (temporal): PERSONAJES COMPLETOS.
No hace falta recortar. Se adjuntan full-body y en el prompt se declara
qué rasgo se toma de cada uno. Los recortes quedan opcionales para más
adelante.

Preparación deseable (si hay tiempo): fondo #E1E3DE, PNG, ≥600 px de alto.
Si no, usar la imagen completa que haya.

ADJUNTOS: máx. 3 por generación. Orden recomendado:
  Image 1 = ANCLA DE ESTILO (personaje completo, de preferencia OC-01)
  Image 2 = personaje completo del que se toma UN rasgo (manos, zapatos…)
  Image 3 = personaje completo del que se toma OTRO rasgo (cola, pelo…)

En el prompt, SIEMPRE explicitar el rasgo y prohibir identidad:
  "Image N: reference for [RASGO] ONLY. Do not copy the face, hair,
   clothes or identity of this character."

ANCLAS / FULLS (de la más a la menos recomendada)
  1) OC-01 / set dorado (ancla de estilo). "Image 1 is a style anchor ONLY.
     Copy the art style and shape language, not the character."
  2) imagen-1 (Claire) — zapatos, manos claras, complexión alta
  3) imagen-4 (Thavel) — manos/brazos oscuros
  4) imagen-11 (Zip) — cola, marcas en ropa (res baja: usar con cuidado)
  5) imagen-2 (Abbie) — uniforme / complexión
  6) imagen-9 (Oliver) — polo, marca en pelo
  7) imagen-10 (Lizzy) — coletas, botas, orejas=pelo
  8) imagen-3 / 5 / 7 / 8 — solo si la ficha pide ese rasgo
  imagen-6 — NO adjuntar (paleta distinta). Solo texto.

Una referencia aporta solo el rasgo declarado en la línea Image N,
nunca identidad ni defectos.

══════════════════════════════════════
9. PLANTILLA CREAR (prompt en inglés)
══════════════════════════════════════
[Una línea por adjunto. Con fulls (modo actual), declarar el rasgo:
 "Image 1: art style anchor ONLY. Copy the art style and shape language, not
  the character. Image 2: full-body reference for dark hand shape ONLY. Do
  not copy face, hair, clothes or identity. Image 3: full-body reference for
  short spiky tail shape ONLY. Do not copy face, hair, clothes or identity."]

Create ONE original character in FPE art style, full body, [pose], centered,
vertical 3:4, on a plain flat off-white background (#E1E3DE) with no texture,
no decoration and no ground shadow. Text in the image: [texto / none].

SHAPE LANGUAGE: Very large head, about one third of the total height, with a
big clean smooth face shape. Very short torso, very long thin legs, huge boxy
angular hands, solid block-shaped boots. Hair is [preset de pelo] made of big
flat masses with straight, blunt-cut ends, never small spikes or loose
strands. Clothing is 3 or 4 big flat polygons. Two or three hard-edged
diagonal shadow cuts run across the limbs and torso. Relaxed frontal pose,
nearly symmetrical, weight even on both feet.

STYLE: Flat 2D vector illustration made of large angular geometric shapes
with crisp edges and flat fills. Medium-weight outline in [HEX dark]. Almost
no inner lines on white areas. Thin light lines are allowed only to separate
neighboring dark shapes. Shadows are flat, hard-edged shapes in muted
gray-teal (#8AA0A0).

COLOR: Off-white base #E1E3DE. One dark tone [HEX dark] for all dark areas
and all outlines. Micro-colors: [up to MAX_MICRO, tiny details only / none].
Accessory colors: [if any].

PROPORTIONS: [preset de complexión], slim and long-limbed, [height]. Angular
limbs.

HEAD AND HAIR: [hair details]. Hair length reaches [tope]. [Ears or horns.]
[Hair mark painted flat on the hair.]

FACE: [2–3 traits]. [Gray hatch blush.]

HEAD AND BODY: [variante a: The head floats slightly above the body, with a
small gap of plain background between chin and collar.] [variante b: A flat
gray-teal shadow block sits between chin and collar.]

CLOTHING: [garments, one base color each]. [Shadow cuts: yes / none.]

ARMS AND HANDS: [arms]. Large angular hands with broad palms, short separated
fingers and a visible thumb, [light off-white / dark, continuing the forearm
color]. [Object limb / "Both hands are empty."]

SHOES: One solid angular shape per foot with a flat sole line. Trousers end
above the shoes so both shoes are fully visible. [Boot height.]

ACCESSORIES: [list / none].

FINAL CHECK: one character, flat vector, plain off-white background without
decoration, one dark tone, slim build, simple big shapes. No neck piece, no
gradients, no pure black, no extra characters. [Rol escolar: "No badges, no
lanyards, no ID cards."]

══════════════════════════════════════
10. PLANTILLA EDITAR (inglés)
══════════════════════════════════════
Edit the attached image.
KEEP EXACTLY AS IS: character identity, face, hair shape and length [tope],
outfit, colors, pose, proportions, outline weight, background, and everything
not listed in CHANGES.
CHANGES:
1. [un cambio concreto]
2. [opcional, solo si es pequeño]
STRICT RULES: change only the numbered items. Add no new objects, colors,
text or characters. Keep the flat vector style and the head-to-body
arrangement exactly as it is.

══════════════════════════════════════
11. QA (solo candidatos: decide el usuario qué es fallo)
══════════════════════════════════════
1 Color: negro puro, contorno negro, personaje coloreado entero, interior de
  oreja beige/marrón, más micro-colores que MAX_MICRO, sombra azul saturado.
2 Formas: pelo con muchos picos o pelitos, cabeza pequeña, ojo en rendija,
  manos con muchos dedos finos, sombras en manchas irregulares, torso largo.
3 Líneas: líneas internas sobre blanco, costuras, pliegues, doble línea.
4 Cuerpo: cuello no pedido, hueco o bloque distinto al de la ficha, complexión
  pesada, pelo más largo que el tope.
5 Manos y zapatos: puños, color de manos distinto al de la ficha, pantalón
  sobre zapatos, cordones o paneles.
6 Escena: fondo con decoración, texto, objetos no pedidos, retratos extra,
  marca de agua.
7 Pose: acción o torsión no pedida.
8 Fuga de referencia: ¿cara, pelo o ropa copian un adjunto?
Corrección: una línea por candidato, con la plantilla EDITAR. No regenerar
sin que el usuario lo pida.

══════════════════════════════════════
12. FICHA
══════════════════════════════════════
Modo · Rol · Vibra / expresión · Preset de pelo y tope de largo · Micro-
colores del pelo · Marca en el pelo · Cara (2–3 rasgos) · Ropa (prenda +
color base) · Manos (claras / oscuras) y objetos · Objeto como extremidad ·
Zapatos · Preset de complexión · Pose · Variante de cabeza (a/b) · HEX
oscuro · Micro-colores (hasta MAX_MICRO) · Accesorios (con color) · Texto ·
Sombras en prendas · Detalles de vida · Adjuntos (hasta 3 fulls + rasgo
declarado por Image N; recortes opcionales)

══════════════════════════════════════
13. FICHA DE CALIBRACIÓN: OC-01 (a partir de la imagen aprobada)
══════════════════════════════════════
Modo: CALIBRAR
Rol: personaje propio, estudiante o artista (a confirmar)
Vibra / expresión: seria y de mal humor, mirada de reojo, ceño fruncido
Preset de pelo: laminas, 5–6 hojas blancas grandes con puntas rectas; tope a
  media espalda
Micro-colores del pelo: una mecha rojiza grande bajo el pelo blanco (cuenta
  como micro-color)
Marca en el pelo: ninguna
Detalles del pelo: un ahoge en rizo arriba, dos cuernos oscuros pequeños
Cara: cara casi tapada por el flequillo, un ojo visible con pupila oscura,
  ceño y boca en mueca, sombra gris verdoso sobre la cara
Ropa: abrigo largo oscuro (#3B3042) con solapas, cinturón con hebilla y
  líneas claras finas; camisa gris verdoso con cuello y botones; mangas
  blancas muy anchas; short blanco
Manos: la derecha oscura y angulosa; la izquierda en la cintura. Claras en
  la parte visible del antebrazo
Objeto como extremidad: pie izquierdo en forma de plumilla
Zapatos: botas altas oscuras, con franja blanca en la rodilla y en el tobillo
Complexión: alta-delgada
Pose: de pie, la cadera ladeada, mano en la cintura
Variante de cabeza: b (bloque de sombra gris verdoso)
HEX oscuro: #3B3042
Accesorios: paleta de pintor en el pelo (color propio, con formas de corazón,
  triángulo y cuadrado) con un pincel
Texto: ninguno
Sombras en prendas: sí, en diagonal sobre piernas y manga
Adjuntos: Image 1 = el OC (ancla de estilo)

Cómo usarla: genera desde esta ficha con cada modelo y compara con la imagen
original. Lo que se desvíe señala la regla que falta o sobra.

══════════════════════════════════════
14. PROTOCOLO DE PRUEBA
══════════════════════════════════════
- Cambiar UNA variable por prueba (modelo, ancla, bloque de formas, pose,
  MAX_MICRO).
- Fichas de prueba fijas: 1 simple, 1 de pelo salvaje, 1 de vestido, y la de
  calibración.
- 4 variantes por ficha. Puntuar con el QA y con una nota de 1 a 5 en "se
  parece a FPE".
- Modelos a comparar con la misma ficha: Nano Banana 2.1 (thinking en
  high), Seedream 4.3 y GPT Image 2.5.
- Comparar MAX_MICRO = 3 contra sin límite en las mismas fichas.
- Registrar en una hoja: ficha, modelo, adjuntos, ajustes, resultado, fallos.
