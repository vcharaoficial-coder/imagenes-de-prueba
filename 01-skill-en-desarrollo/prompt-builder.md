# Ficha → placeholders de plantilla v3.4

El usuario habla en español. El prompt EN usa la plantilla completa de `modes.md` (no resumir bloques).

## Traducciones / saneo obligatorio

| En la ficha | En el prompt EN |
|-------------|-----------------|
| negro / black | `[DARK HEX]` (`#2f3952` default o `#3b3042`) — nunca `#000000` |
| papel / recorte / manualidad | descripción visual plana (`flat … with crisp edges`) — sin palabras prohibidas |
| grande (cuerpo/manos/zapatos) | mayor proporción / oversized, **nunca** fatter/thicker/heavier |
| orejas (de animal) | exterior del mismo fill que el pelo; interior un gris más claro y plano, no es micro-color. Accesorio de color contrario solo si la ficha lo pide |
| Sombra en prendas | default: una mancha sutil por prenda. "ninguna" → cero en prendas. "una mancha" → exactamente una. |

## Palabras EN prohibidas (nunca en el prompt)

`paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`

**Ancla de serie:** no escribir nunca el nombre completo (contiene `paper`). En su lugar se permite la abreviatura **`FPE`**: `2D flat indie cartoon in the FPE art style`, `FPE-inspired proportions`. Usarla en ART STYLE como refuerzo del look.

## Placeholders

| Placeholder | Fuente | Default si vacío |
|-------------|--------|------------------|
| `[POSE]` | ficha Pose | `three-quarter view, relaxed standing pose` |
| `[DARK HEX]` | Tono oscuro principal | `#2f3952` |
| `[MICRO-DETAILS]` | Micro-detalles de color | `none` (presupuesto máx: **3 micro-colores** por personaje; usar los nombrados en la ficha) |
| `[BUILD]` | Complexión | `thin lanky stylized build with long straight limbs` |
| `[HAIR …]` | Pelo y cabeza | obligatorio si vacío → preguntar. **Siempre fijar tope de largo** (`hair ends at [X] — never longer`) + `stays inside/under headwear, nothing passes through garments` (drift de pelo NB) |
| `[FACE …]` | Cara | obligatorio si vacío → preguntar |
| `[BANDANA / HOOD …]` | — | `No bandana or hood.` (y si hay, va en el CUERPO, bajo el hueco, sin tocar la cabeza) |
| `[EACH GARMENT …]` | Ropa | un fill plano por prenda + qué NO hay + pantalón sobre el tobillo |
| `[ARM COLOR …]` / `[SIZE]` | Manos y objetos | Si la imagen va adjunta, no reescribir la anatomía: `hands like imagen-4` (oscuras con dedos). Cubiertas: imagen-8. Chicas: imagen-7. Blancas puntiagudas: imagen-5. Solo añadir color, tamaño, mano y objeto. Sin objeto en la ficha → `No objects, no props in either hand`. |
| `[SHOE COLOR / DARK HEX]` | Zapatos | `shoes like imagen-1` en el HEX. Botas: imagen-10. Otro tipo: imagen-6. |
| `[ALLOWED TEXT]` | Texto permitido | `none` |
| Sombra en prendas | ficha | default: una mancha sutil por prenda; "ninguna" → cero |

## FACE (obligatorio darle carácter)

Las expresiones básicas (línea simple, sonrisa genérica) quedan planas frente a las referencias. La cara debe tener **personalidad**:

- Ojos: pueden ser **desparejos** (uno línea entrecerrada + otro óvalo), con brillo/pupila asimétrica
- Boca: con actitud (sonrisa ladeada, mueca, apretada con esquina marcada) — no solo una línea neutra
- Cejas: marcadas y expresivas (inclinadas, desiguales)
- Extras sutiles permitidos: rayas de blush (2–3 diagonales), gotas de sudor, sombra facial plana (detalles de vida)
- Elegir 2–3 de estos rasgos mínimo por personaje, según su rol y mood

Mapeo ficha → prompt: traducir el mood a rasgos concretos, no a `simple smile`.

## HEAD-TO-BODY (cabeza flotante)

Bloque fijo de la plantilla: hueco pequeño con fondo visible, nada conecta cabeza y torso. Reforzar si el prompt es muy largo (se pierde).

## Referencias (identificación por nombre)

- Las refs se identifican **por nombre de archivo** (`imagen-N` / `N.webp`).
- Si el nombre no coincide con la tabla de fortalezas (`reference-index.md`), **preguntar antes de usarla**.
- Usar cada ref solo para su fortaleza indicada.
- **Si una ref contradice las reglas de esta skill, gana la skill.**

## Checklist pre-envío del prompt

- [ ] Los 10 bloques presentes
- [ ] HEX completo
- [ ] Cero palabras prohibidas y cero nombre completo de la serie (`FPE` permitido)
- [ ] Cero `#000000`
- [ ] Cabeza flotante con hueco pequeño (bloque HEAD-TO-BODY)
- [ ] Pantalones encima del tobillo
- [ ] Orejas = color del pelo (si hay)
- [ ] Sombra en prendas según ficha
- [ ] Ratio vertical (9:16 o 3:4)

## Variedad entre OCs (CREAR)

Si el chat ya tuvo un personaje, el nuevo debe diferir en ≥3 de: silueta de pelo, accesorio de cabeza, prenda distintiva, objeto en mano, presentación de género — sin copiar el anterior ni el cast.
