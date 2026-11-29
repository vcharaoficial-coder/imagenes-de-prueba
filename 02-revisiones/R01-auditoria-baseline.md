# R01 — Auditoría baseline (skill actual)

Fecha: 2026-11-19  
Fuente: `01-skill-en-desarrollo/` (copia de `~/.cursor/skills/fpe-cartoon-studio/`)

## Qué ya está bien

- Motor claro: solo GenerateImage, sin ComfyUI
- Hard rules SFW + no-canon + monocromo
- Separación SKILL / style-bible / recipes / preferences / notes
- Progressive disclosure razonable
- Regla de no reutilizar `generadas/` como referencia de estilo
- Idioma: español al usuario, tags EN en GenerateImage

## Huecos de fidelidad (prioridad alta)

1. **Anatomía FPE poco operativa**  
   Dice “thin noodle limbs, blocky hands” pero no hay checklist medible (proporciones cabeza:cuerpo, grosor de piernas, forma de zapatos, cuello, etc.). El modelo cae fácil en anime blazer pulido.

2. **Variedad de personajes débil**  
   La regla 6 dice “cambiar género, silueta, pelo, accesorios”, pero no hay **banco de traits** (kits de pelo, ojos, uniformes, roles: estudiante / profe / staff) ni anti-plantilla para evitar el mismo OC.

3. **Sin referencias locales**  
   `user-preferences.md` admite que no hay referencias fijas. Sin PNG en `referencias/`, GenerateImage improvisará.

4. **Tags base demasiado largos**  
   El core positivo en `style-bible.md` es un dump. Riesgo: diluir señales clave (paper cutout, stick limbs) bajo ruido.

5. **Falta checklist post-generación**  
   No hay QA visual: ¿parece FPE o anime monocromo? ¿manos bloque? ¿pelo geométrico? ¿sombra de papel o soft shading?

6. **Recetas incompletas**  
   Faltan: profe original, grupo pequeño (2–3), close-up expresión, prop/objeto escolar, storyboard 2 paneles.

## Huecos de proceso (prioridad media)

7. Carpetas `referencias/` y `generadas/` se mencionan en SKILL pero no existen en la skill instalada (solo aquí en el workspace de desarrollo).
8. `notes.md` mezcla historial de un OC concreto con reglas generales → debería separarse.
9. No hay versión / changelog formal de la skill.

## Decisiones pendientes (pedir al usuario)

| # | Pregunta | Por qué importa |
|---|----------|-----------------|
| D1 | ¿Tenés capturas / stills de estilo FPE (sin personajes canon si preferís) para `03-referencias/`? | Anclar el modelo |
| D2 | ¿Prioridad ahora: fidelidad anatómica, variedad de OC, o ambos en paralelo? | Orden de sprints |
| D3 | ¿Mantener nombre `fpe-cartoon-studio` o renombrar al promover? | Deploy |

## Siguiente sprint propuesto (S01)

1. Pedir / colocar referencias en `03-referencias/`
2. Reescribir anatomía FPE como checklist corta + traits bank
3. Añadir QA post-imagen (5 checks)
4. Acortar tags core; mover opcionales a recipes
5. Generar 3 pruebas A/B (estudiante, profe, lineup) y anotar fallos
