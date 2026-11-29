# Refs preparadas (pipeline v4.3)

Fondo unificado `#E1E3DE`. Formato **PNG**. Nombres claros.
En el prompt del generador se citan como **Image 1 / 2 / 3** por **orden de adjunto**, no por nombre de archivo ni por cast.

## OC-01 (libre — no es cast)

Personaje propio aprobado. **Usar libremente como ancla de estilo.**

| Archivo | Uso |
|---------|-----|
| `set-dorado/ancla-estilo-oc01.png` | Image 1 style anchor (no copiar identidad) |
| `set-dorado/oc01-aprobado-original.png` | Comparar en modo CALIBRAR |
| `full-limpias/ancla-oc01-full.png` | Misma ancla full |
| `recortes/oc01-pie-plumilla.png` | Pie plumilla |
| `recortes/oc01-bota-franja.png` | Bota con franja |
| `recortes/oc01-pelo-laminas.png` | Pelo en láminas |
| `recortes/oc01-cuernos.png` | Cuernos |
| `recortes/oc01-paleta-accesorio.png` | Paleta/pincel |
| `recortes/oc01-abrigo-lineas.png` | Abrigo + líneas claras |
| `recortes/oc01-mano-oscura.png` | Mano oscura |

Orden típico CREAR: **Image 1 = ancla-estilo-oc01** · Image 2 = zapato/mano · Image 3 = opcional.

## Carpetas

| Carpeta | Qué hay |
|---------|---------|
| `full-limpias/` | Personaje completo, fondo limpio |
| `recortes/` | Un rasgo por archivo |
| `set-dorado/` | OCs aprobados + ancla OC-01 |
| `fallos-tipicos/` | 1 mala + nota de corrección por fallo |
| `OC-01.json` / `MANIFEST.json` | Metadatos |

## Recortes prioritarios para probar (máx. 3 por gen)

**Estudiante manos claras + zapatos**
1. `recortes/zapatos-claire-sin-gato.png`
2. `recortes/manos-claras-claire.png` **o** `manos-claras-abbie.png`
3. (opcional) `recortes/pelo-abbie.png` solo si la ficha pide ese pelo

**Manos oscuras de profe / bully oscuro**
1. `recortes/manos-oscuras-thavel-solo.png` (preferir este)
2. `recortes/manos-oscuras-thavel.png` (más contexto de brazo)
3. `recortes/zapatos-thavel.png` si hace falta

**Polo / marca en pelo**
- `recortes/polo-oliver.png`
- `recortes/marca-pelo-oliver.png`

**Color de prenda**
- `recortes/prenda-verde-grace.png` (solo color/construcción de prenda)

## Limitaciones de este primer pase

- Sustitución de fondo = umbral (negro → `#E1E3DE`). Puede haber bordes duros o restos.
- Recortes son **aproximados** por fracción; algunos aún meten un poco de torso/cara.
- `ancla-zip-full` / fuentes chicas: upscale LANCZOS — líneas menos limpias.
- **No** se unificó la paleta de Lana/color a HEX fijos (a propósito: set de color aparte).
- El gato de Claire sigue en `ancla-claire-full` y en `zapatos-claire.png`; usar `zapatos-claire-sin-gato.png` para zapatos solos.

## Cómo probar

1. Elegí una ficha de `04-pruebas/fichas-regresion/`.
2. Adjuntá **como máximo 3** archivos de `recortes/` (o 1 full limpia).
3. En el prompt: `Image 1 = … ONLY` según orden.
4. Anotá resultado en `04-pruebas/registro/registro-ab.csv`.
