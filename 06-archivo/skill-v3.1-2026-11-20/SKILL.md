---
name: fpe-cartoon-studio
description: >-
  Diseña personajes originales estilo Fundamental Paper Education (FPE) v3.1:
  flat 2D indie cartoon, casi monocromo, ink #2f3952/#3b3042, sin cuello, lanky.
  Modos CREAR y EDITAR con plantillas estrictas. Exporta prompts portables o
  genera con Cursor GenerateImage. Use when the user asks for FPE, personaje,
  estilo FPE, prompt FPE, CREAR, EDITAR, or character sheet. Speak Spanish.
  No NSFW. No canon cast. Never use forbidden craft words in the English prompt.
---

# Skill FPE v3.1 — Diseñador de personajes

Read before every task:

- `style-rules.md` (secciones 1–4 del brief)
- `modes.md` (CREAR / EDITAR + plantillas)
- `prompt-builder.md` (mapeo ficha → bloques)
- `qa-checklist.md` (sección 7)
- `engines.md` (Cursor vs portable)
- `reference-index.md`
- `user-preferences.md`

Hablar con el usuario en **español**. El prompt de imagen va en **inglés** con la plantilla v3.1 completa.

## Objetivo

Máxima fidelidad al look FPE con **personajes originales distintos**. Sirve para:

1. **Cursor** — `GenerateImage`
2. **Portable** — prompt listo para otros motores (`portable-master-prompt.md`)

## Fuentes de verdad (en orden)

1. Pedido del usuario en este turno
2. Brief v3.1 en `style-rules.md` + `modes.md` (no negociable)
3. Motor en `engines.md`

Si la ficha contradice las reglas: **avisar ANTES de generar**.

## Referencias

Solo estilo (formas, trazo, proporciones, sombreado). No copiar personajes, ropa ni rasgos salvo pedido explícito.

**Nunca** usar como base una imagen fallida o no aprobada.

Preferidas: `referencias/` (≤200).

**Consulta de dudas:** `/mnt/trabajo-aislado/SKILLS/07-referencias/referencias visuales/` — cuando haya duda sobre cómo se dibuja una parte (pelo, manos, zapatos, cara, unión cabeza-torso, sombreado), leer 1–2 imgs de esa carpeta que muestren esa parte y adjuntarlas como refs. Tabla en `reference-index.md`.

## Flujo rápido

1. Detectar **CREAR** o **EDITAR** (`modes.md`).
2. CREAR: pasos 1–5 de la sección 5. EDITAR: plantilla de edición.
3. Verificar conflictos (PASO 3) → pausar si hace falta.
4. Escribir prompt EN con plantilla de 10 bloques (CREAR) o plantilla de edición — **sin saltar bloques**.
5. Generar o entregar bloque portable.
6. QA sección 7 → reportar fallos; si falla, una línea de corrección y esperar confirmación.

## Prohibiciones globales

- NSFW, gore, desnudos
- Cast canon FPE ni armas/nombres icónicos
- Pure black `#000000`
- Palabras EN prohibidas en el prompt: `paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook`
- Guantes, mitones, puños acolchados
- Sombra en prendas (salvo pedido)
- Inventar rasgos no pedidos

## Archivos

| Archivo | Uso |
|---------|-----|
| `style-rules.md` | Paleta, trazo, anatomía, personaje/fondo |
| `modes.md` | CREAR / EDITAR + plantillas verbatim |
| `prompt-builder.md` | Ficha → campos de plantilla |
| `qa-checklist.md` | Control de calidad v3.1 |
| `engines.md` | Cursor vs portable |
| `portable-master-prompt.md` | Bloque maestro para pegar fuera |
| `reference-index.md` | Refs curadas |
| `user-preferences.md` | Preferencias |
| `notes.md` | Log |
| `ficha-template.md` | Plantilla de ficha para el usuario |
