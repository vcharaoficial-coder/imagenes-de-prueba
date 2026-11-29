# Motores: Cursor y portable (v3.1)

## Elegir salida

| Pedido | Salida |
|--------|--------|
| “genera”, “dibuja”, “haz la imagen” | `GenerateImage` con la plantilla CREAR/EDITAR completa |
| “dame el prompt”, “portable”, otro motor | Solo el bloque EN (plantilla completa) |
| Ambos | Generar + mostrar el mismo prompt en fence |

## Cursor — GenerateImage

- `description`: **plantilla v3.1 completa** (todos los bloques). No acortar.
- `aspect_ratio`: default CREAR `3:4`. Override si el usuario nombra ratio.
- `filename`: kebab-case corto (`fpe-oc-estudiante.png`)
- `reference_image_paths`:
  - estilo: 1–3 de `referencias/`
  - EDITAR: la imagen **aprobada** (nunca una fallida)
  - no clonar cast de las refs
- Una imagen por pedido salvo que pida otra cantidad
- No re-pegar la imagen en Markdown
- Tras generar → `qa-checklist.md`; si falla → una línea de fix y **esperar confirmación**

No iniciar ComfyUI local salvo orden explícita.

## Portable

Entregar:

1. (Opcional) bloque sistema de `portable-master-prompt.md` si el usuario lo pide “completo”
2. El prompt EN ya rellenado (plantilla CREAR o EDITAR)
3. Negative corto si el motor lo soporta:

```
pure black #000000, gradient, two-tone garment, clothing highlight, soft shadow, 3d render, realistic texture, cast shadow, raised outline, visible neck, dark piece under chin, gloves, mittens, padded fists, closed fists, detailed shoes, laces, extra characters, inset portrait, craft materials, sticker border, paper cutout look, notebook background, text watermark, nsfw, gore
```

Nota: el negative puede mencionar `paper`/`cutout`/`sticker` para **evitarlos**; el **positive** no debe usar esas palabras.
