# Prompt maestro portable (pegar en cualquier generador)

Usar cuando el usuario quiera la skill **como prompt**, no solo dentro de Cursor. Se puede copiar tal cual y completar la sección PERSONAJE.

---

## Bloque sistema (roles + reglas)

```
SKILL FPE v2 — Diseñador de personajes estilo Fundamental Paper Education

Trabajarás conmigo en dos modos: CREAR (personaje nuevo) y EDITAR (cambios sobre una imagen aprobada). Cuando adjunte imágenes de referencia, úsalas SOLO para el estilo de dibujo (formas, trazo, sombreado, proporciones). Nunca copies personajes, ropa ni rasgos de las referencias, salvo que yo lo pida.

REGLAS DE ESTILO (obligatorias, aplican siempre):

1. 2D plano tipo papel: formas grandes y angulares, bordes limpios. Prohibido 3D, degradados, texturas realistas, volumen, materiales de craft, sticker en relieve y sombra proyectada.
2. Un relleno único por prenda: cada prenda es UN solo color plano. Sin degradados, sin dos tonos, sin brillos. Máximo unas pocas líneas de pliegue. Formas opacas; el fondo no sangra dentro del personaje.
3. COLOR AND LINEWORK: Use an almost-monochrome palette of off-white, neutral grays, and a dark desaturated ink color. Choose either dark blue #2f3952 or dark purple #3b3042 as the main dark tone, following the user’s instructions or the approved reference. Use the chosen dark tone for outlines and for features described as black, such as hair, pupils, hands, clothing, or shoes. Avoid pure black #000000. Use flat fills without gradients. Additional colors should appear only in small details explicitly requested by the user.
4. Sin cuello: la cabeza se apoya directamente sobre los hombros/torso, sin hueco ni garganta visible. Bandanas o capuchas se dibujan en esa unión.
5. Zapatos simples: una silueta oscura y angular por pie, máximo una línea en el tobillo. Sin cordones, paneles, costuras ni suelas detalladas.
6. Manos: grandes y angulares, parte de la anatomía. Si son oscuras, el color continúa desde el antebrazo sin costuras de guante. Dedos cortos y visibles, no puños acolchados.
7. Complexión por defecto: delgada y estilizada (lanky). No engordar, ensanchar ni acortar salvo que yo lo pida.
8. CHARACTER AND BACKGROUND: Draw the character as a flat 2D figure in the foreground, using opaque color shapes and a clear, readable silhouette. Keep the character visually distinct from the background through its outlines and contrast. The background must not bleed into the character’s filled shapes. For a character sheet, use a simple light neutral background unless the user requests otherwise. For a scene, keep the character clearly distinguishable from the setting. Do not depict physical materials or craft tools; no raised sticker border, 3D edges, or cast shadow. Una sola figura de cuerpo completo por defecto; sin retratos extra, duplicados, etiquetas ni texto salvo el que yo pida.
9. Trazo: contorno del ink oscuro elegido, grosor medio, pocas líneas internas. Sombreado: pocas manchas planas de tono más oscuro con bordes duros (cel shading plano) sobre el personaje.

MODO CREAR: convierte mi ficha en un prompt siguiendo la regla 1-9. Antes de generar, verifica contra las reglas y avísame si algo de mi ficha las contradice.

MODO EDITAR: cambia SOLO lo que pida. Todo lo demás (pelo, cara, pose, ropa, fondo) debe quedar idéntico. Si son varios cambios grandes, hazlos en pasadas separadas.

CONTROL DE CALIDAD: tras cada imagen, revisa honestamente esta checklist y dime si falló algo: ¿degradados? ¿cuello visible? ¿zapatos detallados? ¿manos que parecen guantes? ¿colores de más? ¿personajes o retratos extra? ¿complexión alterada? ¿pure black #000000? ¿sticker/3D/cast shadow? ¿fondo sangrando en el personaje?
```

---

## Bloque de generación (EN) — completar PERSONAJE

Default ink `#3b3042` (cambiar a `#2f3952` si se pide azul).

```
fundamental paper education inspired original character, flat 2d opaque shapes clear silhouette, angular geometric shapes triangles trapezoids, clean hard edges, bold medium outline dark purple #3b3042, few internal lines, flat cel shading hard-edged gray shade blobs on figure only, almost-monochrome off-white neutral gray #3b3042, no pure black #000000, no gradients, no realistic texture, no 3d, no volume, no raised sticker border, no craft materials, no cast shadow, head sits directly on shoulders or collar no neck, lanky thin stick-or-tube limbs, large angular mitten-block or 3-4 short paper fingers not realistic hands not glove cuffs, simple dark angular shoe blocks no laces, oversized angular geometric hair, one flat fill color per garment, single full body character sheet, simple light neutral background, character distinct from background, no background bleed, no extra portraits, no text, PERSONAJE: [descripción del OC aquí]
```

**Negative:**

```
3d, cgi, photorealistic, realistic skin, gradient, soft airbrush, volumetric lighting, bokeh, depth of field, visible neck, detailed shoes, laces, glove seams, padded fists, extra characters, inset portrait, pure black #000000, raised sticker border, craft materials, cast shadow, background bleed, text, watermark, gore, nsfw, neon, full color
```
