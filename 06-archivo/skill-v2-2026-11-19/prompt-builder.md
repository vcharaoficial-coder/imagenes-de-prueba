# Constructor de prompt (ficha → inglés)

El usuario habla en español. El prompt de imagen va en **inglés**, compacto y ordenado.

## Orden del prompt (CREAR)

1. **Estilo ancla** (siempre primero)
2. **Sujeto** (quién / qué)
3. **Anatomía FPE** (sin cuello, lanky, manos, zapatos)
4. **Ropa y accesorios** (un flat fill por prenda)
5. **Pose y encuadre**
6. **Fondo**
7. **Paleta / trazo / sombreado**
8. **Negativos** (según motor; ver `engines.md`)

No volcar las 9 reglas enteras como párrafo. Traducirlas a tags cortos.

## Bloque de estilo ancla (usar siempre)

Ink oscuro: `#3b3042` (default) o `#2f3952` si el usuario/ref lo indica. Nunca `#000000`.

```
fundamental paper education inspired original character, flat 2d figure opaque shapes clear silhouette, angular geometric shapes triangles trapezoids, clean hard edges, bold medium outline in dark desaturated purple #3b3042 uniform weight, few internal lines, flat cel shading hard-edged gray shadow blobs on the figure only, optional one hard diagonal shade band across body, almost-monochrome off-white neutral gray dark purple #3b3042 palette, no pure black #000000, no gradients, no realistic texture, no 3d, no volume, no raised sticker border, no craft materials, no cast shadow under the figure
```

Si ink azul: sustituir `#3b3042` por `#2f3952` y `dark purple` por `dark blue`.

## Bloque anatomía (usar siempre en personajes)

```
head sits directly on shoulders or collar no neck no throat, lanky thin stylized stick-or-tube limbs sharp joints, large angular hands as mitten block or 3-4 short paper fingers not realistic hands not padded fists, if dark hands tone continues from forearm with no glove cuff seam, simple dark angular shoe or chunky boot block max one ankle line no laces no panels no sole detail, oversized angular geometric hair mass
```

## Bloque cara (variar entre OCs)

Elegir una variante; no repetir la misma en cada CREAR:

- `oversized simple eyes with tiny pupils`
- `one eye a curved line one eye an oval, asymmetrical`
- `simple circular eyes, three short diagonal blush hatch lines on cheeks`

Boca: `simple line mouth` / `small u mouth` — sin labios realistas.

## Bloque relleno / ropa

```
one flat fill color per garment, no two-tone fabric shading, no sheen, buttons as plain circles, zero or one fold line
```

## Bloque default CREAR (encuadre)

Character sheet (default):

```
single full body figure, character sheet, simple light neutral background, character in foreground distinct from background, background must not bleed into character fills, no extra portraits, no duplicates, no labels, no text
```

Si el usuario pide transparente / sin fondo:

```
single full body figure, isolated flat 2d cutout, transparent background, no backdrop, no environment, no extra portraits, no text
```

Si pide escena: describir el setting y añadir `character clearly distinguishable from the setting, no background bleed into character`.

## Plantilla CREAR

```
[estilo ancla], original character [brief subject], [anatomía], [ropa/accesorios one-fill], [pose], [encuadre/fondo], [paleta/trazo]
```

Ejemplo:

```
fundamental paper education inspired original character, flat 2d opaque shapes clear silhouette, angular geometric shapes, clean hard edges, bold medium outline dark purple #3b3042, few internal lines, flat cel shading hard-edged gray shade blobs on figure only, almost-monochrome off-white gray #3b3042, no pure black #000000, no gradients, no 3d, no sticker border, no cast shadow, original lanky student, oversized jagged geometric hair, asymmetrical eyes one line one oval, head sits on collar no neck, mitten-block hands short thumb notch, simple dark angular shoe blocks, one flat fill per garment, pale shirt dark sweater vest, standing front view arms at sides, single full body character sheet, simple light neutral background, no text
```

En Cursor CREAR: adjuntar 1–2 paths de `reference-index.md` como estilo.

## Plantilla EDITAR

```
edit the approved image, keep identical hair face pose outfit background proportions, only change: [cambio exacto], 2d flat paper cutout, flat fills, no neck, simple angular shoes, large angular hands, monochrome bone white charcoal gray, no gradients, no 3d
```

## Ficha → campos

Al leer la ficha del usuario, mapear:

| Campo ficha | Tag EN |
|-------------|--------|
| pelo | `geometric/jagged/blocky hair, [shape/length]` |
| ojos | `oversized simple eyes, dot or cross pupils` |
| ropa | una frase por prenda + `one flat fill` |
| accesorio | nombre + ubicación (head/hand/belt) |
| pose | `standing front view` / `three-quarter` / etc. |
| mood | `neutral expression` / `nervous smile` / etc. |

Si falta pose → `standing front view, arms at sides`.  
Si falta fondo en CREAR → `simple light neutral background` (character sheet). Transparente solo si lo pide.

## Variedad entre personajes

Antes de cerrar el prompt CREAR, asegurar al menos **3 diferencias** vs el último OC del chat: silueta de pelo, accesorio, y un elemento de ropa o género/presentación. No reutilizar el mismo bloque de sujeto.
