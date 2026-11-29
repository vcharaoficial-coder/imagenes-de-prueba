# Skill FPE v3.5 — Reglas (secciones 1–4)

Texto canónico del brief del usuario. Aplican siempre.

## 1. PALETA Y COLOR

- Casi monocromática: blanco hueso, grises neutros y un tono oscuro desaturado.
- **PROHIBIDO** el negro puro (`#000000`). Cada vez que la ficha diga "negro" (pelo, zapatos, manos, pupilas, contornos), usar uno de estos tonos:
  - Azul oscuro: `#2f3952`
  - Morado oscuro: `#3b3042`
- Elegir **UN** solo tono oscuro principal por personaje (el que indique el usuario o, si no dice nada, **`#2f3952`**) y usarlo en todo el personaje, incluidos los contornos.
- PRENDAS: cada prenda tiene UN relleno base plano y, como máximo, UNA mancha de sombra plana de borde duro. Esa mancha no es un segundo color. Nunca degradado ni brillo. Por defecto: una mancha sutil por prenda. "Ninguna" = cero. "Una mancha" = exactamente una.
- PATRONES PEDIDOS: rayas blanco/gris y pelo partido por la mitad se dibujan si la ficha los pide. Esas rayas no gastan micro-colores. Una prenda o línea de color real sí gasta uno de los 3.
- MARCAS EN EL PELO: solo la que la ficha pida, pintada plana siguiendo el mechón, no como etiqueta flotante. Si dice "pegada", es una pieza plana apoyada en el pelo. Mechones, ahoge y líneas de flujo no son marcas: son detalles de vida y van por defecto.
- Las **orejas de animal** tienen el **exterior del mismo relleno que el pelo**. El interior puede ser un gris más claro, plano, para que se lea como la parte de adentro. Ese gris no es un micro-color. El exterior de otro color solo si la ficha pide el accesorio tipo imagen-9.
- COLOR EXTRA: solo lo que la ficha nombre, máximo 3. Una prenda de color real nombrada cuenta en ese cupo. Sin ese nombre, el color no va en prendas, piel, pelo, orejas ni zapatos.

## 2. TRAZO, FORMAS Y SOMBREADO

- Contorno limpio de grosor medio, en el tono oscuro elegido, **PRESENTE en toda la figura** (cabeza, pelo, ropa, manos, zapatos). Nunca lineless.
- Cuando dos zonas adyacentes tienen el mismo color (pelo oscuro sobre prenda oscura, manos oscuras sobre pantalón oscuro, zapatos oscuros bajo dobladillo oscuro), dejar una **línea de separación más fina que el contorno**, en el mismo tono oscuro, para que se lean como objetos distintos.
- Pocas líneas interiores: solo las necesarias para leer cara, bolsillos, mangas y pliegues básicos.
- Formas grandes, angulares y geométricas. Pelo con mechones grandes y puntiagudos.
- **Prohibido:** 3D, volumen, degradados, texturas realistas, sombras suaves, brillos en la ropa, sombra proyectada, contorno exterior grueso o elevado, símbolos inventados en los ojos, y cualquier marca en el pelo que la ficha no haya pedido.

## 3. ANATOMÍA

- **CABEZA FLOTANTE, SIN CUELLO:** la cabeza flota ligeramente por encima del cuerpo. Entre la barbilla y el cuello de la prenda hay un **pequeño hueco donde se ve el fondo**. Nada conecta la cabeza con el torso: sin cuello, sin garganta, sin pieza oscura bajo la barbilla. Bandanas, capuchas y cuellos de ropa **pertenecen al cuerpo** y quedan debajo de la cabeza, sin tocarla. El hueco es pequeño: ni enorme ni inexistente.
- **Complexión por defecto:** delgada y estilizada (lanky), con extremidades largas y rectas. No engordar, ensanchar ni acortar salvo que el usuario lo pida. **"Más grande" NUNCA significa "más gordo".**
- **MANOS:** grandes y angulares, con palmas anchas, dedos cortos y visibles y pulgar visible. Si son oscuras, el color continúa desde el antebrazo hasta las puntas de los dedos, como parte de la anatomía. **Por defecto nunca** guantes, mitones, puños acolchados, puños cerrados ni costuras de muñeca. Si la ficha pide un rasgo de identidad explícito (manijas, visor, rayas), ese pedido gana sobre el default.
- **ZAPATOS:** una sola silueta angular y plana por pie, de color sólido (el tono oscuro si dice "negros"), con línea de suela plana y separada del pantalón. Máximo una línea en el tobillo. Sin cordones, paneles, costuras, suelas, tacos ni detalles de dos tonos.
- **PANTALONES:** terminan arriba del tobillo o al nivel del zapato. **Nunca tapan el zapato.**

## 4. PERSONAJE Y FONDO

- Una sola figura de cuerpo completo, centrada, visible de la cabeza a los zapatos.
- El personaje es una figura plana de primer plano, con silueta clara, relleno opaco y contorno definido, bien separada del fondo. El fondo nunca se mezcla con sus formas.
- Fondo liso de color **neutro claro y uniforme**, sin textura, ruido, objetos, texto, etiquetas, retratos extra ni duplicados.
- Texto en la imagen: solo el que el usuario pida (por ejemplo, un "π").
- **PALABRAS PROHIBIDAS** en el prompt final en inglés: `paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`. Por eso **nunca escribir el nombre completo de la serie** ("Fundamental Paper Education" contiene `paper`). En su lugar, usar la abreviatura **`FPE`** como ancla de estilo (p. ej. `FPE art style`, `FPE-inspired proportions`) cuando convenga reforzar el look. Describir el aspecto (formas planas, bordes definidos), nunca cómo se fabricaría.
  - Ejemplo: "orejas de papel" → `flat triangular ears with crisp edges`.
- Formato de imagen: **vertical (9:16 o 3:4)** si el motor lo permite.
