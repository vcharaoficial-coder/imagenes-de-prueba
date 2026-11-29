# R03 — Análisis de referencias visuales

Fecha: 2026-11-19  
Fuente: `07-referencias/referencias visuales/` (11 archivos)

## Inventario

| Archivo | Uso permitido |
|---------|----------------|
| Engel.webp | Solo estilo |
| Bubble.png | Solo estilo |
| Oliver.webp | Solo estilo |
| Tabla.webp | Solo estilo |
| MissCircleStanding.webp | Solo estilo |
| LanaStanding.webp | Solo estilo |
| Claire%281%29.webp | Solo estilo |
| Kevintransparent.webp | Solo estilo |
| Zip.webp | Solo estilo |
| Riley.webp | Solo estilo |
| Manzanilla.webp | Solo estilo |

**Nunca** copiar siluetas, ropa, armas ni nombres de estos personajes en generaciones. Son anclas de trazo/proporción.

## Patrones que se repiten (fidelidad)

1. **Fondo:** transparente / inexistente (el negro en archivos es vacío de export). El personaje es un cutout aislado.
2. **Construcción:** trapecios, triángulos, bloques. Casi nada orgánico.
3. **Contorno:** oscuro, grosor medio, uniforme; pocas líneas internas.
4. **Sombra:** una o pocas manchas planas de gris; a menudo una banda diagonal dura que corta cara + torso + piernas.
5. **Cabeza:** sin cuello anatómico; o bien pegada al cuello de la ropa, o “flotando” con gap mínimo sobre el collar.
6. **Pelo:** volumen grande, picos/ángulos; a veces más visual que el torso.
7. **Ojos:** muy variables — línea, óvalo con pupila, asimétricos, void + ojos flotantes. No solo “dot pupils”.
8. **Extremidades:** largas, finas o tubulares; juntas en ángulo; a veces segmentos con línea horizontal.
9. **Manos:** mitón, 3–4 dedos angulares/claw, o bloque con muesca de pulgar. Nunca mano realista.
10. **Pies:** bloque angular / bota chunky simple / triángulo. Casi sin cordones reales.
11. **Ropa:** un fill plano por zona; botones = círculos; pliegues mínimos o nulos.
12. **Acento de color:** raro y micro (sello, rayas finas, prop pequeño).

## Tensiones vs reglas del usuario (decidir)

| Tema | Regla usuario | Lo que muestran las refs | Recomendación |
|------|---------------|---------------------------|---------------|
| Manos | QA marca “parecen guantes” como fallo; regla 6 pide dedos cortos y sin costura de guante | Mitones / claws / manos-bloque son el look FPE | Clarificar: OK forma mitón/claw como anatomía; FAIL = guante con costura/manguito separado |
| Cabeza | Sin hueco ni garganta; apoyada en hombros | Varias refs tienen cabeza flotante con gap | Mantener default usuario (fundida); permitir “floating head gap” solo si lo pide |
| Fondo | Fondo liso | Archivos se ven negros/vacíos | **Corregido:** eso es vacío de export; default = transparente/inexistente (pedido del usuario 2026-11-19) |
| Zapatos | Silueta simple, máx. 1 línea tobillo | A veces botas chunky con 1–2 líneas | Mantener regla usuario; “chunky angular boot block” OK si sigue simple |

## Cambios aplicados a la skill tras este análisis

- Cablear path `07-referencias/referencias visuales/`
- Añadir `style-observations.md` + índice
- Actualizar prompt-builder (fondo transparente, sombra diagonal, ojos variables, manos mitón/claw OK)
- 2026-11-19 tarde: revertir default “fondo negro”; era un mal diagnóstico de las refs
- Aclarar QA de manos
