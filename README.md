# imagenes-de-prueba

Repo privado con el workspace **SKILLS** (FPE CM, refs, pruebas).

Remoto: `https://github.com/vcharaoficial-coder/imagenes-de-prueba`

---

# Equipo de desarrollo — Skill FPE

Objetivo: skill / Cerebro Maestro que replica el estilo **Fundamental Paper Education** con máxima fidelidad, permitiendo **OCs distintos** (no clones del cast).

## Mapa de carpetas

Cada carpeta tiene un `LEEME.txt` con su función. Resumen:

| Carpeta | Para qué |
|---------|----------|
| `11-cm/activo/` | **CM en uso** (brain + portable + ficha). Hoy: **v7.1** (estable) |
| `11-cm/historial/` | CM/portables viejos (v3–v6, NB-corta) |
| `01-skill-en-desarrollo/` | Material legacy del skill modular (pre-CM) |
| `02-revisiones/` | Auditorías, checklists, changelogs |
| `03-referencias/` | Subsets curados opcionales |
| `04-pruebas/` | Prompts de test + resultados QA |
| `05-borradores/` | Experimentos antes de promover |
| `06-archivo/` | Baselines muy viejos del skill Cursor |
| `07-referencias/` | **Las 12 refs** seleccionadas bajo estándares de calidad (+ frames/apoyo) |
| `08-IA referencias/` | Corpus grande (estudio; no sustituye a 07) |
| `09-flow-rules/` | Reglas Flow / NB auxiliares |
| `10-capcut/` | Pack CapCut |
| `12-resultados/` | **Salidas finales** (imágenes generadas a guardar/compartir) |
| `CLAUDE/` | Export / charlas Claude |

## Estado actual

- **Activo:** `11-cm/activo/` → FPE-CM **v7.1**
- **Cursor:** `~/.cursor/skills/fpe-cartoon-studio/` (router + sync del activo)
- **Workspace preferido:** esta carpeta `SKILLS` en el disco montado en `/run/media/vchara/…`  
  Nota: `/mnt/trabajo-aislado/SKILLS` puede fallar si ese mount está roto; usar esta ruta.

## Flujo

1. Editar / mejorar en `11-cm/activo/`
2. Probar en `04-pruebas/`
3. Documentar en `02-revisiones/` si el cambio es grande
4. Al subir versión: mover activo → `11-cm/historial/vN` y dejar solo la nueva en `activo/`
5. Sync a Cursor (`brain.txt`, `portable`, `ficha`, `SKILL.md`)

## Benchmark estilo

- Evidencia en `12-resultados/v7.0/` vs `12-resultados/v7.2/`.
- **v7.1** = activo estable. **v7.2** inventa demasiado y se aleja del FPE → no adoptar.

## Reglas

- Estilo FPE 2D plano > “bonito genérico”
- Hablar en español; prompts de imagen en inglés
- Nunca pegar el CM dentro del prompt de imagen
- SFW; no copiar identidad del cast en el EN
