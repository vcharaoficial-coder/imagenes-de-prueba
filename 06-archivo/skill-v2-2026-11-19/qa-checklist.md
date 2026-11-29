# CONTROL DE CALIDAD

Tras cada imagen, revisa honestamente esta checklist y dile al usuario si falló algo:

1. ¿Degradados?
2. ¿Cuello visible?
3. ¿Zapatos detallados?
4. ¿Manos que parecen guantes? *(FAIL = costura/manguito de guante o mano realista. OK = mitón/claw/bloque angular como anatomía FPE.)*
5. ¿Colores de más?
6. ¿Personajes o retratos extra?
7. ¿Complexión alterada?
8. ¿Se ve anime suave en vez de formas angulares planas?
9. ¿Pure black `#000000` en vez de ink `#2f3952` / `#3b3042`?
10. ¿Sticker 3D, craft tools, o cast shadow bajo la figura?
11. ¿Fondo sangrando dentro de los fills del personaje?

## Cómo reportar

En español, 2–4 frases:

- Qué se pidió / qué se congeló (si EDITAR)
- Checklist: `OK` o listar fallos con número
- Una sugerencia de corrección (un solo lever) si hubo fallo

No afirmar que la imagen es perfecta.

## Fallos → lever de corrección

| Fallo | Ajuste en la siguiente pasada |
|-------|-------------------------------|
| Degradados / volumen | `flat fill, hard-edged cel shade on figure only, no gradients, no 3d` |
| Cuello visible | `head fused to shoulders, no neck, no throat` |
| Zapatos detallados | `simple dark angular shoe silhouette, no laces, no sole` |
| Manos = guante / realistas | `mitten or 3-4 short angular fingers, no cuff seam` |
| Colores de más | `almost-monochrome off-white gray #3b3042 only` |
| Figuras extra | `single figure only, no inset portraits` |
| Complexión alterada | `keep lanky thin proportions` |
| Anime suave | refs de `utils for skill` + `angular opaque flat shapes` |
| Pure black | `use dark purple #3b3042 (or #2f3952), avoid #000000` |
| Sticker / cast shadow | `no raised sticker border, no cast shadow, no craft materials` |
| Fondo sangrando | `opaque character fills, background must not bleed into character` |

En EDITAR, si la checklist de estilo pasa pero se movió algo congelado → nueva pasada con énfasis en `identical … only change`.
