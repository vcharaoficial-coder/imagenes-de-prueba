---
name: fpe-cartoon-studio
description: >-
  Creates original monochrome Fundamental Paper Education (FPE) style images
  with Cursor GenerateImage: characters, scenes, stories, logos, and backgrounds.
  Use when the user asks for an image, personaje, cartoon, animado, FPE, paper
  cutout, logo, fondo, or escena in that style. Speak Spanish. Never start local
  ComfyUI. No NSFW. Do not copy canon FPE characters.
---

# Estudio FPE (Cursor, monocromo)

Read `user-preferences.md`, `style-bible.md`, `prompt-recipes.md`, and `notes.md` before every generation.

Talk to the user in Spanish. The image prompt itself is English tags inside `GenerateImage`.

## Engine

Only Cursor `GenerateImage`. Do not start ComfyUI, do not call local GPU, do not merge checkpoints.

Default: **exactly one** image. Generate more only if the user states a number.

Do not paste the image again as Markdown; the client shows it. After the tool returns, add 2–3 Spanish sentences: what was locked (pose, count, setting) and what to change next.

## Hard rules

- SFW only. Normal characters. No gore, blood, nudity, or sexual content.
- Original characters only. Do not depict canon FPE cast (Miss Circle, Miss Thavel, Miss Bloomie, Oliver, Zip, Edward, Claire, Engel, Abbie, Lana, Bubble, Delta, and similar) and do not reuse their signature weapons or names.
- Monochrome only: black, white, gray. No crimson, neon, or accent color until the user explicitly enables color in a later session.
- Reject looks that break FPE: photoreal skin, 3D render, soft airbrush, volumetric bokeh, cinematic depth of field, plastic CGI.
- Paper depth is allowed only as flat layered cutouts and hard ink drop shadows, not realistic lighting.

## Build the prompt

1. Read the Spanish request. Infer subject, action, mood, setting, framing (full body, bust, scene, logo, background), and character count. If count is missing, use one character unless the scene clearly needs a small group; if unsure, use one.
2. Map the subject onto original FPE design using `style-bible.md`. Do not copy a real series character.
3. Assemble English tags: core FPE line from the style bible, then subject, then framing. Pick the closest recipe in `prompt-recipes.md` and edit it; do not dump every keyword every time.
4. `aspect_ratio`: `3:4` full body, `1:1` logo or bust, `16:9` scene, lineup, or background. Override if the user names a ratio (`1:1`, `4:3`, `3:4`, `16:9`, `9:16`).
5. `reference_image_paths`: use only files from `referencias/` for style. Do not pass prior outputs from `generadas/` unless the user asks to keep the same character.
6. If the user asks for a new or different character, change gender, silhouette, hair, and accessories. Do not reuse the previous prompt block.
7. FPE anatomy is mandatory: thin noodle limbs, blocky hands, jagged geometric hair, dot or cross pupils. Reject generic polished anime blazer designs.
8. `filename`: short kebab-case, for example `fpe-estudiante-pasillo.png`. No directories.

## Iteration

On a correction, change one lever (prompt clause, ratio, or reference). Append one line to `notes.md`: date, complaint, what changed.

Do not claim the image is perfect.
