---
name: fpe-cartoon-studio
description: >-
  Diseña y genera personajes originales estilo Fundamental Paper Education (FPE):
  papel recortado 2D, monocromo, sin cuello, anatomía lanky. Modos CREAR y EDITAR.
  Exporta prompts portables para Cursor GenerateImage u otros generadores. Use when
  the user asks for FPE, personaje, paper cutout, estilo FPE, prompt FPE, CREAR,
  EDITAR, or character sheet in that style. Speak Spanish. No NSFW. No canon cast.
---

# Skill FPE v2 — Diseñador de personajes

Read before every task: `style-rules.md`, `color-and-background.md`, `style-observations.md`, `modes.md`, `prompt-builder.md`, `qa-checklist.md`, `engines.md`, `reference-index.md`, `user-preferences.md`.

Hablar con el usuario en **español**. El prompt de imagen va en **inglés** (salvo que el motor o el usuario pidan otra cosa).

## Objetivo

Replicar el estilo artístico FPE con máxima fidelidad y permitir **personajes originales distintos**. Esta skill sirve para:

1. **Cursor** — generar con `GenerateImage`
2. **Portable** — entregar un prompt listo para pegar en otro generador (Midjourney, SD, etc.)

## Fuentes de verdad (en orden)

1. Lo que el usuario pide en este turno
2. `style-rules.md` (obligatorias; no negociables)
3. Modo activo en `modes.md` (CREAR o EDITAR)
4. Motor en `engines.md`

Si la ficha del usuario contradice una regla de estilo: **avisar antes de generar** y pedir confirmación o ajuste.

## Referencias

Cuando el usuario adjunte imágenes de referencia, úsalas **SOLO** para el estilo de dibujo (formas, trazo, sombreado, proporciones). Nunca copies personajes, ropa ni rasgos de las referencias, salvo que el usuario lo pida.

Ruta canónica curada (≤200, preferida):

`../08-IA referencias/utils for skill/`

Corpus amplio (opcional): `../08-IA referencias/`. Set chico: `../07-referencias/`.

Ver `reference-index.md`. En deploy: enlazar `utils for skill` como `referencias/`.

## Flujo rápido

1. Detectar modo: **CREAR** (ficha / personaje nuevo) o **EDITAR** (cambios sobre imagen aprobada).
2. Leer ficha o lista de cambios.
3. Verificar contra `style-rules.md`. Si hay conflicto → avisar y pausar.
4. Construir prompt con `prompt-builder.md`.
5. Según motor (`engines.md`): generar en Cursor **o** entregar el bloque portable.
6. Tras cada imagen: pasar `qa-checklist.md` y reportar fallos con honestidad.

## Prohibiciones globales

- NSFW, gore, desnudos, contenido sexual
- Copiar el cast canon de FPE (Miss Circle, Miss Thavel, Miss Bloomie, Oliver, Zip, Edward, Claire, Engel, Abbie, Lana, Bubble, Delta, etc.) ni sus armas/nombres icónicos
- 3D, degradados, texturas realistas, volumen fotográfico
- Inventar reglas nuevas que contradigan `style-rules.md`

## Archivos

| Archivo | Uso |
|---------|-----|
| `style-rules.md` | Reglas 1–9 obligatorias |
| `color-and-background.md` | COLOR AND LINEWORK + CHARACTER AND BACKGROUND |
| `style-observations.md` | Patrones sacados de las refs (fidelidad) |
| `reference-index.md` | Catálogo de refs (priorizar utils for skill) |
| `modes.md` | CREAR / EDITAR |
| `prompt-builder.md` | Ficha → prompt EN |
| `qa-checklist.md` | Control de calidad post-imagen |
| `engines.md` | Cursor vs prompt portable |
| `portable-master-prompt.md` | Bloque maestro para pegar fuera de Cursor |
| `user-preferences.md` | Preferencias confirmadas |
| `notes.md` | Log de iteraciones |
