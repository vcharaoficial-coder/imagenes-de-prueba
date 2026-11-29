---
name: fpe-cartoon-studio
description: >-
  Diseña personajes originales estilo FPE v3.5: flat 2D indie cartoon, casi
  monocromo, ink #2f3952/#3b3042, cabeza flotante con hueco, lanky. Modos CREAR
  EDITAR y CONVERTIR con plantillas estrictas. Exporta prompts portables o
  genera con Cursor GenerateImage. Use when the user asks for FPE, personaje,
  estilo FPE, prompt FPE, CREAR, EDITAR, CONVERTIR, or character sheet. Speak
  Spanish. No NSFW. No canon cast. Never use forbidden craft words nor the
  full series name in the English prompt. The abbreviation FPE is allowed.
---

# Skill FPE v3.5 — Diseñador de personajes

Read before every task:

- `style-rules.md` (secciones 1–4)
- `modes.md` (CREAR / EDITAR + plantillas)
- `prompt-builder.md` (mapeo ficha → bloques)
- `qa-checklist.md` (sección 7; candidatos, decide el usuario)
- `engines.md` (Cursor vs portable)
- `reference-index.md` (refs por nombre de archivo + fortalezas)
- `user-preferences.md`

Hablar con el usuario en **español**. El prompt de imagen va en **inglés** con la plantilla v3.4 completa.

## Objetivo

Máxima fidelidad al look FPE con **personajes originales distintos**. Sirve para:

1. **Cursor** — `GenerateImage`
2. **Portable** — prompt listo para otros motores (`portable-master-prompt.md` / `FPE-skill-v3.5-portable.txt`)

## Fuentes de verdad (en orden)

1. Pedido del usuario en este turno
2. Brief v3.5 en `style-rules.md` + `modes.md` (no negociable)
3. Motor en `engines.md`

Si la ficha contradice las reglas: **avisar ANTES de generar**.

## Referencias

Por estilo de dibujo y por las fortalezas indicadas. Nunca copiar personajes, ropa específica ni rasgos de identidad. **Nunca** usar como base una imagen fallida o no aprobada. Si una ref contradice las reglas de la skill (cuello, negro puro), **gana la skill**.

Refs por nombre de archivo: ver `reference-index.md`.

## Flujo rápido

1. Detectar **CREAR**, **EDITAR** o **CONVERTIR** (`modes.md`).
2. CREAR: pasos 1–5. EDITAR: plantilla de edición. CONVERTIR: sección 5.5 (imagen nueva del personaje, no editar la hoja).
3. Verificar conflictos (PASO 3) → pausar si hace falta.
4. Prompt EN con plantilla completa — sin saltar bloques, HEX completos, sin el nombre completo de la serie. La abreviatura `FPE` sí va en ART STYLE.
5. Generar o entregar bloque portable (ratio vertical 9:16 o 3:4).
6. QA: marcar **candidatos**. El usuario decide qué es fallo. Si confirma, una línea de corrección y **esperar**.

## Prohibiciones globales

- NSFW, gore, desnudos
- Cast canon FPE ni armas/nombres icónicos
- Pure black `#000000`
- Palabras EN prohibidas en el prompt: `paper`, `cutout`, `craft`, `origami`, `sticker`, `collage`, `scrapbook`, `worksheet`, `notebook` — **ni el nombre completo de la serie** (usar abreviatura `FPE` como ancla)
- Guantes, mitones y puños acolchados **por defecto**. Un override explícito de identidad en la ficha (el usuario lo pide) gana: por ejemplo manijas blancas sobre manos oscuras.
- Más de una mancha de sombra por prenda, o sombra en prendas si la ficha dijo "ninguna". El default es **una** mancha sutil por prenda.
- Símbolos inventados en ojos; marcas pintadas en el pelo (mechones sueltos y ahoge sí)
- Pantalón tapando el zapato
- Inventar rasgos, texto o props no pedidos

## Archivos

| Archivo | Uso |
|---------|-----|
| `style-rules.md` | Paleta, trazo, anatomía, personaje/fondo (v3.4) |
| `modes.md` | CREAR / EDITAR + plantillas verbatim |
| `prompt-builder.md` | Ficha → campos de plantilla |
| `qa-checklist.md` | Control de calidad v3.4 |
| `engines.md` | Cursor vs portable |
| `portable-master-prompt.md` | Bloque maestro para pegar fuera |
| `reference-index.md` | Refs por nombre + fortalezas |
| `user-preferences.md` | Preferencias |
| `notes.md` | Log |
| `ficha-template.md` | Plantilla de ficha para el usuario |
