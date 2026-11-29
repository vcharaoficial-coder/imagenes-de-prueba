# Ficha → placeholders de plantilla v3.1

El usuario habla en español. El prompt EN usa la plantilla completa de `modes.md` (no resumir bloques).

## Traducciones / saneo obligatorio

| En la ficha | En el prompt EN |
|-------------|-----------------|
| negro / black | `[DARK HEX]` (`#2f3952` default o `#3b3042`) — nunca `#000000` |
| papel / recorte / manualidad | descripción visual plana (`flat … with crisp edges`) — sin palabras prohibidas |
| grande (cuerpo/manos/zapatos) | mayor proporción / oversized, **nunca** fatter/thicker/heavier |
| orejas de papel | `flat triangular ears with crisp edges` |

## Palabras EN prohibidas (nunca en el prompt)

`paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`

Tampoco: `fundamental paper education` como frase (contiene `paper`). Preferir: `flat 2D indie cartoon` / `inspired by FPE proportions` solo si hace falta ancla corta **sin** la palabra `paper`. Default: no nombrar la serie; bastan las reglas de forma.

## Placeholders

| Placeholder | Fuente | Default si vacío |
|-------------|--------|------------------|
| `[POSE]` | ficha Pose | `three-quarter view, relaxed standing pose` |
| `[DARK HEX]` | Tono oscuro principal | `#2f3952` |
| `[MICRO-DETAILS]` | Micro-detalles de color | `none` |
| `[BUILD]` | Complexión | `thin lanky stylized build with long straight limbs` |
| `[HAIR …]` | Pelo y cabeza | (obligatorio si vacío → preguntar) |
| `[FACE …]` | Cara | (obligatorio si vacío → preguntar) |
| `[BANDANA / HOOD …]` | Pelo/cabeza o ropa | `No bandana or hood.` |
| `[EACH GARMENT …]` | Ropa | un fill plano por prenda + qué NO hay |
| `[ARM COLOR …]` / `[SIZE]` / manos | Manos y objetos | manos grandes, palmas anchas, dedos cortos, pulgar visible |
| `[SHOE COLOR / DARK HEX]` | Zapatos | `[DARK HEX]` si "negros" |
| `[ALLOWED TEXT]` | Texto permitido | `none` |

## Checklist pre-envío del prompt

- [ ] Los 10 bloques están presentes (intro + FORMAT … FINAL RULES)
- [ ] HEX escrito completo (`#2f3952` o `#3b3042`)
- [ ] Cero palabras prohibidas
- [ ] Cero `#000000`
- [ ] Sombras descritas solo en skin/body, no en garments
- [ ] Manos: no gloves/mittens/padded/closed fists
- [ ] Sin cuello / sin dark piece under chin
- [ ] Sin rasgos inventados fuera de la ficha + defaults

## Variedad entre OCs (CREAR)

Si el chat ya tuvo un personaje, el nuevo debe diferir en ≥3 de: silueta de pelo, accesorio de cabeza, prenda distintiva, objeto en mano, presentación de género — sin copiar el anterior ni el cast.
