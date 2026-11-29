# R02 — Reescritura Skill FPE v2

Fecha: 2026-11-19  
Estado: borrador en `01-skill-en-desarrollo/` (aún no desplegado a `~/.cursor/skills/`)

## Qué se hizo

- Archivada v1 completa
- Nueva skill centrada en el texto del usuario (reglas 1–9, CREAR/EDITAR, QA)
- Separación: estilo / modos / builder / QA / engines / portable master
- Portable: `portable-master-prompt.md` conserva el bloque sistema **verbatim**

## Archivos nuevos

```
01-skill-en-desarrollo/
├── SKILL.md
├── style-rules.md
├── modes.md
├── prompt-builder.md
├── qa-checklist.md
├── engines.md
├── portable-master-prompt.md
├── user-preferences.md
└── notes.md
```

## Pendiente antes de promover

- [ ] Usuario revisa y aprueba el texto
- [ ] Meter referencias en `03-referencias/`
- [ ] 2–3 pruebas CREAR + 1 EDITAR en `04-pruebas/`
- [ ] Copiar a `~/.cursor/skills/fpe-cartoon-studio/` cuando diga “promover” / “instalar”
