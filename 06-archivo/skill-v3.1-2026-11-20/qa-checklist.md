# 7. CONTROL DE CALIDAD (v3.1)

Después de cada imagen, revisa honestamente y dile al usuario si falló algo:

- [ ] ¿Aparece negro puro en lugar de `#2f3952` o `#3b3042`?
- [ ] ¿Hay degradados, dos tonos en una prenda o brillos?
- [ ] ¿Se ve cuello o garganta? ¿Hay pieza oscura bajo la barbilla?
- [ ] ¿Los zapatos tienen detalle o varios colores?
- [ ] ¿Las manos parecen guantes, mitones o puños acolchados?
- [ ] ¿Aparecen colores de más, texto de más o retratos duplicados?
- [ ] ¿Cambió la complexión sin que lo pidiera?
- [ ] ¿Parece una hoja de manualidades, tiene borde tipo pegatina o sombra proyectada, en vez de una figura plana limpia sobre fondo liso?
- [ ] ¿Las prendas tienen sombra o parches que no pedí?

## Cómo reportar

En español, breve:

1. Qué se generó / qué se congeló (si EDITAR)
2. Checklist: `OK` o ítems fallidos
3. Si falla algo: **proponer la corrección en UNA línea y esperar confirmación**

No afirmar que la imagen es perfecta.

## Levers (una línea)

| Fallo | Corrección sugerida (ejemplo) |
|-------|-------------------------------|
| Negro puro | Rehacer contornos/áreas oscuras en `#2f3952` (o el HEX del personaje) |
| Degradado / dos tonos en prenda | Un solo fill plano por prenda, sin parches |
| Cuello / pieza bajo barbilla | Cabeza solapando hombros/torso; quitar garganta y pieza oscura |
| Zapatos detallados | Silueta angular de un color; máx. una línea de tobillo |
| Manos = guantes/mitones | Anatomía continua; palmas anchas; dedos cortos + pulgar; sin costura |
| Color/texto/duplicados de más | Quitar extras; solo micro-detalle/texto pedidos |
| Complexión cambiada | Restaurar build lanky exacto; no engordar |
| Manualidades / sticker / cast shadow | Figura plana opaca sobre fondo gris claro liso; sin borde elevado |
| Sombra en prendas | Quitar sombra de ropa; shade solo en piel/cuerpo |
