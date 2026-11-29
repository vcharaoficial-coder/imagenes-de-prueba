# R05 — Patrones de error de Nano Banana 2.1

Fecha: 2026-11-21  
Fuente: ~10 pruebas (fichas inspectora, profesor-404 extrema, profesora mates, conversiones Purple v1–v3)

## Fortalezas confirmadas

- Mejor adherencia a prompt largo de los 4 motores
- Split 50/50 de pelo + número bicolor sobre dos colores: clavado
- Overrides de color grandes (verde/amarillo/rojo): respetados
- Micro-colores: respeta presupuesto exacto (3/3, 1/1)
- Ficha sin huecos → **cero invenciones**

## Errores recurrentes (con fix ya aplicado o a aplicar)

| # | Error | Evidencia | Fix |
|---|-------|-----------|-----|
| 1 | Texto/badge inventado (STAFF) | profesor-404 | `no text, no badges, no lanyards` en FINAL RULES cuando el rol es escolar ✅ en engines.md |
| 2 | Crítica libre empeora la iteración | profesor-404 v1→v2 | Corregir SIEMPRE con plantilla EDITAR estricta ✅ en engines.md |
| 3 | Edita la hoja de conceptos en vez del personaje | Purple v3 | "CREATE A BRAND-NEW SINGLE IMAGE, do NOT edit the sheet" ✅ en modes.md |
| 4 | **Drift de pelo: crece entre generaciones / atraviesa prendas** | Purple v3–v4: melena atraviesa capucha; profemate: cintura→rodillas | ⬇️ pendiente: tope explícito de largo + "not passing through garments" |
| 5 | Props inventados (pointer marrón = 4.º color) | Purple v2 | `holds NO objects` cuando la ficha no pide props ⬇️ pendiente como cláusula default |
| 6 | Manos: guante/claw, swap de mano del objeto, brazo alargado | profemate 1–2, inspectora | Editar con foco en manos; no es cosa de ficha |
| 7 | Color de ink se lee negro | varias | Pedir HEX explícito 2× en el prompt (ya se hace) |

## Conclusiones

1. **La ficha manda:** los errores graves (1, 3, 5) vienen de huecos o verbos equivocados, no del motor.
2. **El motor manda en:** proporciones (brazos/manos), largo de pelo (deriva creciente).
3. **Iterar en NB:** solo con plantillas estrictas; cada pasada libre = riesgo de regresión.

## Parches a aplicar en la skill

- prompt-builder: cláusula de tope de pelo + "nothing passes through garments"
- prompt-builder/CREAR default: si la ficha no lista objetos → `No objects, no props in either hand`
- engines.md NB: agregar patrón #4 y #5
