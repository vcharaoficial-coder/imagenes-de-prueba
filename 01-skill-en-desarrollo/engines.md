# Motores: Cursor, Nano Banana y portable (v3.4)

## Elegir salida

| Pedido | Salida |
|--------|--------|
| “genera”, “dibuja”, “haz la imagen” | `GenerateImage` con la plantilla CREAR/EDITAR completa |
| “dame el prompt”, “portable”, otro motor | Solo el bloque EN (plantilla completa) |
| Ambos | Generar + mostrar el mismo prompt en fence |

## Nano Banana 2.1 (vía Flow) — notas de motor

- Motor #1 en adherencia (ficha inspectora y profesor-404: split, colores, objetos).
- **Skill activa: la larga, v3.5** (`FPE-skill-v3.5-portable.txt`). Es la que se pega en Nano Banana y la que usa Cursor.
- **Prompt corto:** `FPE-skill-NB-corta.txt` queda solo como referencia del A/B del 2026-11-21 (sin memoria salió más coherente que con los 7 cubos). No es el prompt de las pruebas actuales.
- **Cubos de `09-flow-rules/`:** no van en la memoria del agente de Flow. Con los 7 montados, el tanuki salió incoherente (doble cara, símbolo en el ojo, cinta en el cuello).
- **Iteración**: la crítica en texto libre EMPORA el resultado (probado 2026-11-21). Para corregir, usar SIEMPRE la plantilla EDITAR estricta (KEEP EXACTLY AS IS + CHANGES numerados), nunca "está mal X" suelto.
- Texto inventado (badges tipo "STAFF"): riesgo cuando el rol lo sugiere; pedir explícitamente `no text, no badges, no lanyards` en FINAL RULES si la ficha no tiene texto.
- Con rules montadas en Flow: usar refs por nombre `imagen-N` según fortalezas.
- **Drift de pelo**: el pelo tiende a CRECER entre generaciones y a atravesar prendas (capucha). Fijar SIEMPRE tope de largo en la ficha y añadir `stays under headwear, nothing passes through garments`.
- **Props inventados**: si la ficha no pide objetos, añadir `No objects, no props in either hand`.

## Cursor — GenerateImage

- `description`: **plantilla v3.4 completa** (todos los bloques). No acortar.
- `aspect_ratio`: default CREAR `3:4` (vertical; `9:16` si el usuario lo prefiere) — v3.4 exige vertical. Override si el usuario nombra ratio.
- `filename`: kebab-case corto (`fpe-oc-estudiante.png`)
- `reference_image_paths`:
  - **MÁXIMO 5 refs por generación** — verificado 2×: con 10 refs el motor falla siempre (2026-11-20, fichas distintas)
  - estilo: 1–5 archivos `imagen-1.webp` … `imagen-10.webp` en `/mnt/trabajo-aislado/SKILLS/07-referencias/referencias visuales/`, elegidos por fortaleza (`reference-index.md`). `referencias/` (utils) solo si hace falta variedad extra.
  - EDITAR: la imagen **aprobada** (nunca una fallida)
  - no clonar cast de las refs
  - CUIDADO: una ref con fortaleza contradictoria (p. ej. orejas de color contrario al pelo) puede "leakear" al resultado — elegir refs que sumen, no que contradigan la ficha
- Una imagen por pedido salvo que pida otra cantidad
- No re-pegar la imagen en Markdown
- Tras generar → `qa-checklist.md`: marcar candidatos. El usuario decide. Si confirma un fallo → una línea de fix y **esperar**.

No iniciar ComfyUI local salvo orden explícita.

## v3.4 en Cursor
- Nunca escribir el nombre completo de la serie ni las palabras prohibidas en `description`. La abreviatura `FPE` sí va en ART STYLE.
- Cabeza flotante con hueco: el bloque HEAD-TO-BODY ya lo expresa.
- Sombra en prendas: **una mancha sutil por prenda** por defecto. Cero solo si la ficha dice "ninguna". Exactamente una si dice "una mancha".

## Portable

Entregar:

1. (Opcional) bloque sistema de `portable-master-prompt.md` si el usuario lo pide “completo”
2. El prompt EN ya rellenado (plantilla CREAR o EDITAR)
3. Negative corto si el motor lo soporta:

```
pure black #000000, gradient, clothing highlight, soft shadow, 3d render, realistic texture, cast shadow, raised outline, anatomical neck, throat connecting head to torso, dark piece under chin, gloves, mittens, padded fists, closed fists, detailed shoes, laces, extra characters, inset portrait, craft sheet, sticker border, notebook page background, text watermark, nsfw, gore
```

Nota: el negative puede nombrar el look de manualidad para evitarlo. El positive no usa esas palabras. No prohibir `two-tone` en el negative: la ficha a veces pide pelo partido o medias rayadas. No prohibir "visible neck" a secas: el hueco de la cabeza flotante debe verse.
