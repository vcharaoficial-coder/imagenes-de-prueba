# Motores: Cursor y portable

## Elegir salida

| Pedido del usuario | Salida |
|--------------------|--------|
| “genera”, “dibuja”, “haz la imagen” (en Cursor) | `GenerateImage` |
| “dame el prompt”, “para Midjourney/SD/…”, “portable” | Bloque de texto (no generar) |
| Ambos / “genera y pásame el prompt” | Generar + mostrar el mismo prompt en un fence |

Si no está en Cursor o GenerateImage no está disponible → solo bloque portable.

## Cursor — GenerateImage

- `description`: prompt EN armado con `prompt-builder.md` (mín. 6 palabras)
- `aspect_ratio`: default CREAR `3:4` (full body). Busto/logo `1:1`. Escena/lineup `16:9`. Override si el usuario nombra ratio.
- Fondo default character sheet: `simple light neutral background`. Transparente solo si el usuario lo pide. Nunca pure black `#000000` como ink ni como “estilo”.
- Ink en el prompt: incluir hex `#3b3042` o `#2f3952`.
- `filename`: kebab-case corto, ej. `fpe-estudiante-lanky.png` (sin carpetas)
- `reference_image_paths`:
  - estilo: paths absolutos bajo `../07-referencias/referencias visuales/` (ver `reference-index.md`); 1–3 archivos
  - EDITAR: incluir la imagen aprobada; refs de estilo opcionales
  - no usar outputs viejos como “mismo personaje” salvo que el usuario lo pida
  - nunca “copiar” el personaje de la ref en el prompt (no nombrar cast ni traits icónicos)
- Una imagen por pedido, salvo que pida otra cantidad
- No re-pegar la imagen en Markdown; el cliente la muestra
- Tras el tool → `qa-checklist.md`

No iniciar ComfyUI local ni GPU local salvo orden explícita del usuario.

## Portable — bloque para pegar fuera

Entregar siempre en este formato (copiable):

````markdown
### Prompt FPE (portable)
**Motor sugerido:** [genérico / Midjourney / SD / otro]
**Modo:** CREAR | EDITAR
**Ratio:** 3:4 (o el pedido)

**Positive:**
```
…prompt…
```

**Negative (si el motor lo soporta):**
```
3d, cgi, photorealistic, realistic skin, gradient, soft airbrush, volumetric lighting, bokeh, depth of field, visible neck, detailed shoes, laces, glove seams, padded fists, extra characters, inset portrait, text, watermark, gore, nsfw, neon, full color
```

**Notas de uso:**
- Referencias: solo estilo (formas/trazo/proporciones), no copiar personajes
- EDITAR: img2img / edit desde la imagen aprobada; denoise bajo–medio
````

Para Midjourney se puede añadir al final del positive: `--stylize 50` o similar solo si el usuario lo pide; no inventar flags de más.

El texto maestro reutilizable está en `portable-master-prompt.md`.
