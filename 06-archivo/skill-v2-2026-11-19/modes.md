# Modos de trabajo

Trabajarás conmigo en dos modos: **CREAR** (personaje nuevo) y **EDITAR** (cambios sobre una imagen aprobada).

## Detección

| Señal del usuario | Modo |
|-------------------|------|
| Ficha, “personaje nuevo”, “crea”, “diseña”, descripción desde cero | CREAR |
| “edita”, “cambia solo…”, “corrige”, imagen aprobada + lista de cambios | EDITAR |
| Ambiguo | Preguntar en una frase: ¿CREAR o EDITAR? |

## MODO CREAR

Convierte la ficha del usuario en un prompt siguiendo las reglas 1–9 de `style-rules.md`.

Antes de generar:

1. Parsear la ficha (nombre opcional, género/silueta, pelo, ojos, ropa, accesorios, pose, mood).
2. Verificar contra las reglas.
3. Si algo de la ficha las contradice → **avisar** y no generar hasta confirmación o ajuste.
4. Construir prompt con `prompt-builder.md`.
5. Generar o entregar bloque portable según `engines.md`.

Default visual CREAR: una sola figura de cuerpo completo, character sheet con fondo light neutral (regla 8 + `color-and-background.md`), complexión lanky (regla 7), ink `#3b3042` salvo otra indicación.

Cada CREAR debe variar silueta / pelo / accesorios respecto al último personaje de la conversación, salvo que el usuario pida “el mismo”.

## MODO EDITAR

Cambia **SOLO** lo que pida el usuario. Todo lo demás (pelo, cara, pose, ropa, fondo) debe quedar idéntico.

Reglas EDITAR:

1. Listar en una línea qué se cambia y qué se congela.
2. Si son varios cambios grandes → hacerlos en **pasadas separadas** (una generación por pasada), no todo de golpe.
3. Usar la imagen aprobada como `reference_image_paths` (Cursor) o indicar “edit this image / img2img from approved” en el bloque portable.
4. El prompt de edición debe nombrar explícitamente lo que NO cambia: `same hair, same face, same pose, same outfit, same background, only change: …`
5. Tras generar → `qa-checklist.md` + confirmar que lo congelado no se movió.

## Cambio de modo a mitad de chat

Si el usuario aprueba una imagen (“ok”, “aprobado”, “esa”) y luego pide un cambio → pasar a EDITAR automáticamente.
