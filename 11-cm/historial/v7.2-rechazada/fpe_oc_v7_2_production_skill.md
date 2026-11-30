---
name: fpe-oc-production-v7-2
description: >-
  Sistema modular de diseño, generación, adaptación y corrección de personajes originales
  en estilo FPE 2D. Separa identidad, estilo, anatomía, referencias, pose, compilación
  de prompts y control de calidad para reducir la variación entre generaciones.
version: 7.2
language: es
prompt_language: en
---

# FPE-OC v7.2 — Sistema Modular de Producción de Personajes

> **Estado de esta revisión:** arquitectura y reglas reestructuradas a partir del manual v7.1. El catálogo de imágenes de referencia todavía requiere auditoría visual: en el momento de crear esta versión solo se pudo consultar el manual Markdown, no el archivo ZIP ni los PNG originales. Las descripciones heredadas de las referencias se conservan como datos provisionales, no como observaciones visuales verificadas.

## 0.0. Control del documento

### 0.1. Identidad de la skill

- **Versión:** 7.2.
- **Nombre interno:** `fpe-oc-production-v7-2`.
- **Propósito:** diseñar, generar, adaptar, retomar y corregir personajes originales con un lenguaje visual FPE 2D coherente.
- **Idioma de conversación:** español, salvo que el usuario solicite otro.
- **Idioma del prompt de generación:** inglés técnico natural, salvo que el motor de imagen requiera otro idioma.
- **Motor de referencia heredado:** Nano Banana 2.1. No asumir que todos los modelos interpretan igual las instrucciones; adaptar la sintaxis si el usuario cambia de motor.

### 0.2. Principio central de v7.2

**El estilo transforma la representación visual del personaje; no reemplaza su identidad ni rediseña arbitrariamente sus características.**

La skill debe poder producir personajes con anatomías, edades ficticias, siluetas, especies, ropa, paletas y personalidades visuales diferentes, sin obligarlos a compartir las mismas piernas, ojos, manos, proporciones, zapatos o poses.

### 0.3. Qué cambió respecto a v7.1

1. Se separaron identidad, estilo, anatomía, referencias, pose, compilación y control de calidad.
2. Se reemplazaron los valores predeterminados obligatorios por estados configurables: `LOCKED`, `AUTO` y `UNSPECIFIED`.
3. Se retiraron las restricciones globales que impedían usar características legítimas del diseño, como ciertos colores, tipos de boca o detalles anatómicos.
4. Se flexibilizaron las proporciones corporales, la cantidad de colores, los polígonos de la ropa y el tipo de calzado.
5. Se estableció un manifiesto de referencias: cada imagen debe tener un rol y límites de transferencia explícitos.
6. Se separaron los modos de creación, adaptación, re-toma, busto, dúo, escena y corrección.
7. El modo FIX ahora define región, atributo, elementos protegidos y alcance de edición, en lugar de depender de un porcentaje abstracto de conservación.
8. Se añadió una auditoría de consistencia antes y después de generar.

---

## 1.0. Principios de funcionamiento

### 1.1. No confundir estilo con identidad

- **Identidad:** rasgos que hacen que el personaje sea ese personaje: diseño de cabeza, cabello, rostro, piel o superficie, cuerpo, ropa, accesorios, colores característicos y rasgos distintivos.
- **Estilo:** reglas de representación: lenguaje de formas, contornos, simplificación, color, sombras, proporciones gráficas y acabado 2D.
- **Referencia:** fuente visual usada para aprender o conservar un aspecto concreto.
- **Modo:** operación que se realizará sobre el personaje: crear, adaptar, posar, retratar, combinar o corregir.

Una referencia de estilo no puede cambiar la ropa, el rostro, la especie ni los colores de identidad. Una referencia de pose no puede cambiar el diseño del personaje. Una referencia de identidad no autoriza a copiar la pose o el fondo si no se solicita.

### 1.2. Reglas obligatorias y preferencias

Las reglas obligatorias definen el lenguaje visual y la integridad del encargo. Las preferencias son decisiones variables que deben adaptarse al personaje.

**Obligatorias por defecto:**
- Apariencia ilustrada 2D coherente con el estilo FPE establecido por las referencias aprobadas.
- Formas legibles, silueta reconocible y construcción visual deliberada.
- Colores planos como tratamiento principal, salvo que el usuario pida un tratamiento distinto.
- Contornos limpios y consistentes con el modelo visual de referencia.
- Mantener los rasgos marcados como `LOCKED`.
- No mezclar la identidad de dos personajes o referencias diferentes.
- No introducir elementos que el usuario no pidió y que alteren la identidad.

**Variables según el personaje:**
- Complexión, altura, longitud de piernas y tamaño de cabeza.
- Tamaño, forma, inclinación, separación y diseño de los ojos.
- Cabello corto, largo, rizado, liso, trenzado, recogido, asimétrico o de otra estructura.
- Manos pequeñas o grandes, dedos normales o especiales, guantes, garras o extremidades no humanas.
- Ropa sencilla o elaborada, número de piezas y nivel de detalle.
- Zapatos, botas, pies visibles, patas, pezuñas u otras terminaciones.
- Pose, expresión, accesorios y distribución de colores.
- Cantidad y ubicación de sombras.

### 1.3. Resolución de conflictos

Aplicar esta prioridad, desde la más alta:

1. **Integridad del encargo actual:** objetivo explícito de la operación y correcciones solicitadas.
2. **Rasgos `LOCKED` de la identidad:** no alterarlos durante una estilización, re-toma o corrección, excepto cuando el usuario pida cambiarlos.
3. **Roles de las referencias:** respetar qué información puede transferirse desde cada imagen.
4. **Invariantes del estilo FPE:** mantener el lenguaje visual aprobado.
5. **Coherencia anatómica y constructiva:** evitar uniones imposibles, elementos flotantes o siluetas confusas.
6. **Propiedades `AUTO`:** resolverlas según el personaje, el contexto y las referencias.
7. **Detalles ornamentales:** añadirlos solo si están solicitados o son necesarios para que el diseño tenga sentido.

Si dos características `LOCKED` se contradicen, no elegir silenciosamente. Priorizar la instrucción más reciente y explícita; si la contradicción sigue sin resolverse, pedir una aclaración breve.

---

## 2.0. Sistema de estados para cada característica

Toda ficha debe clasificar sus rasgos importantes con uno de estos estados. El estado puede aplicarse a un rasgo completo o a una propiedad concreta.

### 2.1. `LOCKED` — bloqueado

El usuario lo especificó claramente o forma parte de una referencia de identidad que debe conservarse.

- Reproducirlo con precisión.
- No sustituirlo por un preset predeterminado.
- No cambiar color, forma, posición, número, proporción ni material sin autorización.
- Si el modelo no lo reproduce bien, corregir ese rasgo sin rediseñar el resto.

Ejemplo: `Hair color: LOCKED — muted violet #83818E.`

### 2.2. `AUTO` — decisión contextual

El usuario deja la decisión al sistema o el rasgo necesita resolverse para completar el diseño.

- Elegir una solución compatible con la identidad y las referencias.
- Priorizar la silueta, legibilidad y coherencia visual.
- Evitar recurrir siempre al mismo preset.
- No añadir detalles decorativos que cambien la personalidad del personaje.

Ejemplo: `Eye shape: AUTO — choose a shape that supports the character's calm expression.`

### 2.3. `UNSPECIFIED` — no definido

El usuario no ha indicado el rasgo y no es necesario inventarlo para completar la imagen.

- No convertirlo automáticamente en un detalle protagonista.
- Usar una solución neutral y discreta si el modelo necesita completar la zona.
- No inventar símbolos, logos, accesorios, patrones o rasgos distintivos.
- No interpretar `UNSPECIFIED` como una orden de dejar un hueco, deformar el personaje o eliminar anatomía necesaria.

### 2.4. Regla de extracción

Antes de compilar, extraer los rasgos del mensaje y clasificarlos. No mostrar al usuario una ficha extensa si no la necesita; usarla internamente para evitar omisiones.

Campos mínimos de la ficha:

| Campo | Estado habitual | Contenido |
|---|---|---|
| Identidad/nombre | LOCKED si se proporciona | Nombre o etiqueta del personaje |
| Tipo de ser | LOCKED o AUTO | Humano, criatura, híbrido, objeto animado, etc. |
| Silueta general | AUTO si no se especifica | Alta, compacta, ancha, estrecha, irregular, etc. |
| Cabeza y rostro | LOCKED/AUTO | Forma craneal, ojos, cejas, boca y rasgos distintivos |
| Cabello/cubierta | LOCKED/AUTO | Forma, estructura, largo, color y accesorios |
| Paleta | LOCKED si se proporciona | Colores y ubicaciones |
| Vestuario/superficie | LOCKED si se proporciona | Prendas, capas, materiales representados y detalles |
| Anatomía | LOCKED/AUTO | Proporciones, extremidades, manos, pies y uniones |
| Pose/expresión | LOCKED/AUTO | Acción y estado emocional visible |
| Fondo/encuadre | LOCKED/AUTO | Relación de aspecto, encuadre y fondo |

---

## 3.0. STYLE ENGINE — lenguaje visual FPE

Este módulo define cómo debe verse la ilustración. No define quién es el personaje.

### 3.1. Invariantes visuales

Usar las referencias aprobadas como fuente principal para concretar estos principios. La descripción siguiente conserva el lenguaje general de la v7.1 y debe afinarse tras revisar el ZIP.

1. **Ilustración 2D:** lectura plana, gráfica y claramente ilustrada.
2. **Geometría controlada:** combinar formas angulares, bloques orgánicos simplificados y masas grandes bien definidas. No convertir todo en triángulos o rectángulos rígidos.
3. **Silueta clara:** cabeza, cabello, torso, ropa y extremidades deben distinguirse incluso a tamaño reducido.
4. **Contorno consistente:** un sistema de línea limpio, estable y visualmente uniforme, ajustado al grosor observado en las referencias.
5. **Rellenos planos:** colores sólidos y opacos como base del acabado.
6. **Sombras gráficas:** si se usan, deben ser masas planas de borde definido, con una función anatómica o de separación; no manchas aleatorias.
7. **Simplificación selectiva:** los detalles se reducen sin borrar las características esenciales del diseño original.
8. **Rostro estilizado:** ojos, cejas y boca construidos con formas claras; su geometría puede variar entre personajes.
9. **Acabado limpio:** evitar ruido visual, trazos accidentales, líneas duplicadas y detalles que no aporten lectura.

### 3.2. Lo que NO debe convertirse en regla universal

No imponer automáticamente:
- Cabeza de un tercio de la altura.
- Piernas extremadamente largas, rectas o delgadas.
- Cintura estrecha.
- Manos sobredimensionadas.
- Ojos entrecerrados.
- Pupilas pequeñas.
- Botas geométricas.
- Cuello flotante o espacio entre barbilla y cuello.
- Exactamente tres o cuatro polígonos por prenda.
- Una cantidad fija de sombras o colores.
- Una pose frontal simétrica.

Estos recursos pueden usarse cuando la referencia o el diseño del personaje los justifique. No son requisitos para pertenecer al estilo.

### 3.3. Contorno y líneas internas

- Preferir un contorno principal limpio y coherente, con grosor similar en todo el personaje.
- Mantener el contorno exterior claramente separado de las líneas interiores.
- Usar líneas interiores solo para describir estructura, pliegues esenciales, dedos, rasgos faciales o separación entre piezas.
- En superficies oscuras contiguas, separar las formas mediante una línea interna clara, una variación de valor o una separación de silueta; elegir la solución que mejor se ajuste a la referencia.
- No añadir líneas claras a todas las zonas oscuras automáticamente: solo cuando ayuden a leer la forma.
- No describir cada línea como un contorno independiente si la imagen de referencia usa masas de color para resolver esa separación.

**Frase base adaptable para el prompt:**

`Clean, crisp and consistent dark outlines, controlled geometric shapes, clearly separated flat color regions, deliberate interior lines, and a polished 2D FPE art style.`

La frase es una base, no una fórmula rígida. Ajustarla al diseño y a las evidencias de las referencias.

### 3.4. Geometría de las formas

- Construir el personaje mediante masas principales antes de añadir detalles.
- Usar ángulos, terminaciones rectas y curvas simplificadas según la parte del cuerpo.
- Cabello, ropa y accesorios pueden tener siluetas distintas; no aplicar la misma geometría a todos.
- Evitar el aspecto de figura hecha exclusivamente con cajas.
- Evitar también el extremo contrario: anatomía excesivamente blanda, redondeada o realista si no corresponde al estilo.
- La geometría debe apoyar la personalidad del personaje, no uniformarla.

### 3.5. Sombras

- Las sombras son opcionales y deben responder a la referencia, a la iluminación gráfica y al volumen que se desea separar.
- Preferir bloques planos de bordes definidos.
- Especificar zona exacta, dirección y extensión cuando el área sea importante.
- No aplicar una sombra de rostro, cuello o falda a todos los personajes por defecto.
- No permitir que una sombra invada cabello, piel, ropa o accesorios no relacionados.
- Si el personaje debe verse sin sombras, declarar `flat base colors with no added shadow regions`.

### 3.6. Acabado y términos de prompt

Evitar términos que desvíen al motor hacia un acabado no solicitado, por ejemplo apariencia fotográfica, render volumétrico, pintura texturizada o boceto. Sin embargo, **no existe una lista negra global de palabras**: una palabra que describe una característica real del diseño puede usarse cuando sea necesaria.

No prohibir automáticamente palabras como `pink`, `tongue`, `teeth`, `draw`, `sketch` o cualquier otra característica solo porque aparecía en la lista de v7.1. Evaluar el significado y el efecto en el modelo. Si una característica está solicitada, describirla claramente sin introducirla como estilo alternativo.

---

## 4.0. COLOR ENGINE — paleta y distribución

### 4.1. Prioridad de color

1. Los colores especificados por el usuario son `LOCKED`.
2. Los colores de una referencia de identidad se conservan si el modo exige mantener identidad.
3. Una referencia de estilo puede orientar el tratamiento y el contraste, pero no sustituye una paleta bloqueada.
4. Si faltan colores, seleccionar una paleta coherente con el concepto y el lenguaje visual FPE.
5. No cambiar un color solo para encajarlo en una paleta prefabricada.

### 4.2. Paleta base heredada

Estos tonos se conservan como muestras útiles de la v7.1. Son una biblioteca orientativa, no una paleta obligatoria para todos los personajes.

| Rol sugerido | Nombre EN + HEX | Uso posible |
|---|---|---|
| Fondo papel | `paper gray #DBDCD7` | Fondo neutro |
| Blanco hueso | `bone white #DFDFDD` | Camisas, zonas claras, esclerótica si corresponde |
| Tinta oscura | `plum charcoal #312B3B` | Contornos, cabello y masas oscuras |
| Tinta alternativa | `slate ink #3D3744` | Contornos o masas menos contrastadas |
| Gris acero | `muted steel #7C7D83` | Piel gris, separaciones internas o prendas |
| Gris pizarra | `slate gray #6C6B74` | Piel o masas gris oscuro |
| Sombra salvia | `dusty sage #839395` | Sombra plana o separación, cuando proceda |
| Blanco tiza | `chalk white #E1E3E2` | Acentos claros |

### 4.3. Biblioteca heredada de microcolores

Seleccionar únicamente los tonos que el diseño necesite. No existe un límite rígido de tres colores. Evitar añadir muchos acentos pequeños sin función visual.

**Neutros, metales y petróleo**
- `petroleum slate #54686B`
- `silver mist #B4B8B9`
- `soft ash #A8AAAE`
- `dark graphite #3E3B46`
- `charcoal shadow #66666E`
- `stone gray #7B7C7E`
- `storm gray #6E777E`
- `forest slate #536669`
- `dark moss #57696C`

**Verdes y aguamarinas apagados**
- `pale eucalyptus #A3B4B0`
- `greenish abyss #53676B`
- `gray lichen #839595`
- `grayish water #819496`
- `pastel sage green #8CA68D`

**Azules y lavandas**
- `muted ice blue #88B0BE`
- `fjord blue #6A8E9B`
- `soft periwinkle #8899CD`
- `misty sky #B7D5E2`
- `slate lavender #888CA4`
- `violet smoke #83818E`
- `soft cerulean #7AA6C2`
- `cornflower blue #7B92C7`
- `pastel orchid #B18AC7`

**Tierras, ocres y cremas**
- `sand ochre #D1BC97`
- `pale terracotta #B49285`
- `pastel vanilla #DFD39E`
- `light parchment #DDD1C3`
- `warm taupe #9B7F79`
- `soft cinnamon #AE8C82`
- `sand taupe #AA9F8E`

**Rosas, malvas y vinos**
- `dry clay #9C6E6E`
- `antique rose #D39492`
- `dry mauve #A5757C`
- `dusty petal #DFBFC4`
- `ashen rose #B4999D`
- `dry wine #8D5C62`

### 4.4. Contraste y consistencia

- Mantener el mismo color de piel o superficie en todas las partes expuestas equivalentes, salvo que el diseño indique variaciones.
- Si pelo claro y piel clara están juntos, separarlos mediante contorno, valor, tono o una separación de forma clara.
- No asumir que toda piel es humana ni que debe usar tonos naturales.
- No asumir que el blanco puro o el negro puro están prohibidos universalmente; si el usuario los solicita, conservarlos. En ausencia de indicación, utilizar tonos suavizados que armonicen con el aspecto de referencia.
- La distribución porcentual de color es orientativa. Priorizar la paleta real y el balance visual del personaje, no una fórmula 50/35/10/5 fija.

### 4.5. Registro de colores en la ficha

Cada color importante debe tener:

- Nombre y HEX cuando se conozcan.
- Parte exacta donde aparece.
- Estado (`LOCKED`, `AUTO` o `UNSPECIFIED`).
- Regla de continuidad (por ejemplo, mismo color en rostro, cuello y manos).

---

## 5.0. ANATOMY ENGINE — construcción corporal modular

Este módulo evita que todo personaje humanoide herede automáticamente la misma complexión. La anatomía se decide antes de elegir ropa y accesorios.

### 5.1. Elegir un plan corporal

Seleccionar el plan que corresponda:

1. **Humanoide:** anatomía humana estilizada.
2. **Humanoide no estándar:** cuerpo humanoide con proporciones, extremidades o rasgos especiales.
3. **Criatura:** anatomía animal, monstruosa o fantástica.
4. **Híbrido:** combinación de estructuras humanas, animales, mecánicas u otras.
5. **Objeto animado:** objeto como cuerpo principal con rasgos de personaje.
6. **Mecánico/artificial:** cuerpo de piezas, placas, articulaciones o componentes.
7. **Otro:** describir la anatomía concreta sin forzarla dentro de un arquetipo existente.

No forzar a una criatura, objeto animado o personaje mecánico a tener torso, manos, piernas o rostro humano si su diseño no los necesita.

### 5.2. Variables anatómicas

Resolver independientemente:

- Altura general y proporción del personaje.
- Tamaño y forma de la cabeza.
- Anchura de hombros y torso.
- Longitud y volumen del torso.
- Forma de cintura, cadera y pelvis cuando existan.
- Longitud, grosor y ángulo de brazos y piernas.
- Tamaño, forma y número de dedos.
- Tamaño, forma y orientación de pies o calzado.
- Articulaciones, uniones, colas, alas, cuernos, placas o apéndices.
- Centro de gravedad y equilibrio de la pose.

No es necesario incluir medidas numéricas si una descripción clara es suficiente. Si se usan proporciones, deben servir al diseño concreto y no convertirse en medidas universales.

### 5.3. Perfiles de complexión — ejemplos, no presets obligatorios

- **Estilizado esbelto:** torso estrecho y extremidades largas; grosor variable según el personaje.
- **Compacto:** cabeza o torso relativamente grandes y extremidades cortas.
- **Alargado:** torso y/o extremidades extendidas, con silueta vertical.
- **Robusto:** torso, hombros, brazos o piernas más anchos.
- **Angular:** articulaciones y cambios de dirección marcados.
- **Redondeado:** masas más suaves, sin perder la simplificación gráfica.
- **Asimétrico:** lados corporales con diferencias intencionales.
- **No humano:** definir directamente la estructura y sus puntos de apoyo.

Se pueden combinar perfiles, por ejemplo: `compact torso + long thin legs + oversized forearms`.

### 5.4. Cabeza y cuello

- Definir la forma de cráneo, mandíbula, mejillas y frente según el diseño.
- El cuello puede ser visible, corto, largo, ancho, mecánico, parcialmente oculto o estilizado como bloque.
- La separación entre barbilla y cuello solo se utiliza si aparece en la referencia o en el diseño objetivo.
- No introducir cuernos, orejas, antenas, espirales, plumas o accesorios craneales por defecto.

### 5.5. Brazos, manos y extremidades especiales

- Definir el punto de unión y la dirección de cada extremidad.
- Describir la mano de acuerdo con el tamaño, función, pose y anatomía del personaje.
- Si se especifica una cantidad de dedos, respetarla de forma consistente en ambas manos, salvo asimetría intencional.
- Evitar manos cuadradas o cúbicas cuando no sean parte del diseño; construir la silueta mediante palma, pulgar y dedos diferenciados.
- Los guantes deben tener una forma y un borde de unión claros.
- Las garras deben separarse visualmente y tener un origen anatómico coherente.
- Las extremidades objeto deben estar integradas desde una articulación concreta y no flotar junto al brazo o pierna.

**Plantilla de extremidad-objeto:**

`The [viewer-left/viewer-right] [arm/forearm/hand/lower leg] is replaced by [object], attached cleanly at [exact joint]. Preserve the object's recognizable shape, flat graphic construction, and clear connection to the character's body.`

### 5.6. Piernas, pies y calzado

- Determinar primero la anatomía de la pierna; después decidir si lleva calzado.
- No imponer piernas largas y finas a todos los personajes.
- El calzado puede ser bajo, alto, ancho, estrecho, redondeado, puntiagudo, uniforme, deportivo, formal o no humano.
- Si se necesitan suelas planas, tacón cero o botas simétricas, indicarlo explícitamente.
- No eliminar tacones, plataformas, pliegues o accesorios si forman parte del diseño original.
- Para criaturas, considerar patas, pezuñas, garras u otras estructuras en lugar de zapatos humanos.

### 5.7. Control de equilibrio

En poses de cuerpo completo, comprobar:
- Los puntos de apoyo corresponden a la pose.
- El centro de gravedad parece estable, salvo que la acción requiera desequilibrio.
- Las extremidades se conectan al torso sin duplicarse ni desaparecer.
- La ropa no oculta por accidente una articulación o un elemento que debe leerse.
- Los objetos sostenidos tienen puntos de contacto físicos claros.

---

## 6.0. CHARACTER DESIGN ENGINE — diseño del personaje

### 6.1. Silueta antes del detalle

Definir la silueta exterior antes de describir elementos pequeños. Debe poder reconocerse por la combinación de cabeza, cabello, hombros, torso, ropa, extremidades y accesorios distintivos.

Orden recomendado:
1. Silueta general.
2. Cabeza y cabello.
3. Torso y vestuario principal.
4. Extremidades y calzado.
5. Rostro y expresión.
6. Accesorios y microdetalles.

### 6.2. Cabello y estructuras de cabeza

El cabello debe describirse por su geometría real, no solo por una etiqueta de largo.

Propiedades configurables:
- Largo: muy corto, corto, mandíbula, hombros, pecho, espalda media, cadera u otro.
- Volumen: pegado, medio, voluminoso, compacto o extendido.
- Textura representada: liso, ondulado, rizado, afro/coily, trenzado, mechones definidos u otra.
- Organización: masa única, capas, mechones, flequillo, raya, coleta, trenzas, moños, rastas, rapado o asimétrico.
- Terminaciones: rectas, puntiagudas, redondeadas, escalonadas o irregulares.
- Color y ubicación de acentos.

**Biblioteca orientativa:**
- `large angular hair masses` — masas amplias y simplificadas.
- `layered blunt hair sections` — capas con terminaciones rectas.
- `curved grouped locks` — grupos de mechones curvos simplificados.
- `large defined curls` — rizos agrupados en formas legibles.
- `braided geometric sections` — trenzas segmentadas y claras.
- `sharp spiked tufts` — mechones puntiagudos.
- `ribbon-like hair sections` — secciones largas tipo cinta.
- `asymmetrical side-swept bangs` — flequillo desplazado hacia un lado.

No limitar el cabello a un número fijo de masas. Utilizar la cantidad necesaria para reproducir su silueta sin crear ruido.

### 6.3. Ojos

Configurar por separado:
- Tamaño relativo.
- Forma exterior: circular, ovalada, almendrada, rectangular, triangular, estrecha, irregular u otra.
- Inclinación y orientación.
- Distancia entre ambos ojos.
- Altura y grosor de párpados.
- Esclerótica, iris y pupila, si existen.
- Forma, tamaño, color y ubicación de pupilas.
- Simetría o asimetría intencional.

No imponer siempre esclerótica clara, pupila pequeña o párpado superior grueso. Mantener estos rasgos cuando sean parte del diseño o de la referencia de identidad.

### 6.4. Cejas y expresión

- Definir cejas por forma, ángulo, posición y grosor.
- La expresión debe ser una combinación coherente de ojos, cejas y boca.
- No describir una emoción solo con una etiqueta como `angry` o `happy`; indicar qué cambia visualmente.
- Mantener asimetrías expresivas cuando sean intencionales.

### 6.5. Boca y detalles faciales

La boca puede ser una línea, una curva, una forma abierta, una sonrisa con dientes, una mueca o una estructura no humana.

- Describir forma, apertura, color interior y dientes/lengua solo cuando estén presentes y sean relevantes.
- No prohibir de manera global dientes, lengua, colmillos, labios o colores concretos.
- No añadir detalles anatómicos que no correspondan al personaje.
- Mantener la expresión legible a la escala final.

### 6.6. Ropa y capas

No limitar cada prenda a tres o cuatro polígonos. Simplificar la construcción sin perder la identidad del vestuario.

Por cada prenda importante, registrar:
- Tipo de prenda.
- Silueta y largo.
- Ajuste y volumen.
- Capas y orden de superposición.
- Mangas, cuello, puños, dobladillos y aberturas.
- Cierres, botones, tirantes, costuras gráficas o insignias si son importantes.
- Patrón, estampado o zona de color.
- Qué partes son `LOCKED`.

Usar formas planas y controladas; la simplificación no debe convertir una chaqueta en una camiseta genérica ni borrar un diseño distintivo.

### 6.7. Accesorios y objetos

Para cada accesorio, especificar:
- Qué es.
- Dónde está.
- Cómo está unido o sostenido.
- Escala y orientación.
- Color y forma.
- Si debe permanecer visible.

Los objetos sostenidos deben tocar la mano en puntos anatómicamente plausibles. Las correas, cintas, mochilas, alas y colas deben conectarse al cuerpo con una unión visible y coherente.

### 6.8. Microdetalles

Añadir solo detalles que tengan una función de identidad o lectura: insignias, notas, pines, botones, marcas en el pelo, pequeños símbolos, costuras seleccionadas o cierres. No llenar espacios vacíos con decoración aleatoria.

---

### 6.9. Biblioteca de presets opcionales heredados

Los siguientes presets se conservan como bloques reutilizables de la v7.1. Son **opciones**, nunca valores predeterminados universales. Si un preset contradice la ficha `LOCKED`, debe modificarse o descartarse.

**Cabello**
- `short angular masses`: cabello corto formado por varias masas planas grandes con terminaciones rectas.
- `shoulder-length layered hair`: cabello a los hombros, organizado en capas legibles.
- `long straight hair`: cabello largo y recto con grupos de mechones definidos.
- `ribbon-like hair sheets`: mechones largos y planos con apariencia de cintas.
- `wild spiky hair`: mechones grandes, angulares y puntiagudos.
- `two side ponytails`: dos coletas laterales con mechones principales diferenciados.
- `high angular ponytail`: coleta alta formada por masas orientadas en una dirección clara.
- Adaptaciones disponibles: trenzas, rizos, ondas, rastas, cabello afro/coily, rapado, capas asimétricas y peinados mixtos.

**Rasgos de cabeza y accesorios craneales**
- `smooth clean crown`: coronilla lisa sin cuernos ni apéndices adicionales.
- `small angular horns`: cuernos pequeños y angulares.
- `large pointed horns`: cuernos grandes con silueta definida.
- `pointed hair tufts`: mechones superiores que forman orejas puntiagudas.
- `flat animal ears`: orejas animales planas y angulares.
- `single spiral strand`: mechón en espiral si pertenece al diseño.
- `geometric feather ornaments`: plumas geométricas como accesorios.
- `block headband`: diadema compuesta por bloques o símbolos.
- `small palette hair clip`: pin pequeño con forma de paleta de artista.
- `square hair note`: nota cuadrada fijada al flequillo con símbolo solicitado.
- `vertical bang mark` / `diagonal bang mark`: marca geométrica en el flequillo.

**Ojos — opciones de geometría**
- `relaxed half-lidded eyes`: ojos medianos o grandes, parcialmente cubiertos por párpados superiores planos.
- `sharp confident eyes`: ojos estrechos, inclinados y con esquinas marcadas.
- `large expressive eyes`: ojos grandes, redondeados o angulares, con pupilas visibles.
- `tired serious eyes`: ojos pesados y parcialmente cerrados.
- `feline-shaped eyes`: ojos almendrados o felinos; adaptar la pupila a la especie.
- `wide alert eyes`: ojos muy abiertos para sorpresa o atención.
- `narrow irritated eyes`: ojos entornados para molestia o sospecha.
- Modificadores de pupila: normal, espiral, estrella, punto, vertical, ovalada o personalizada.
- Estos nombres describen ejemplos. La forma, el tamaño, la separación y la pupila deben ajustarse a la identidad.

**Cejas y boca**
- Cejas: rectas/neutras, inclinadas hacia el centro, elevadas hacia el centro, arqueadas o asimétricas.
- Boca: línea recta, sonrisa simple, smirk asimétrica, forma W, línea ondulada, abertura triangular, sonrisa con dientes o boca no humana.
- Detalles opcionales: líneas de rubor, gota de sudor, monoculo, pecas, marcas, colmillos u otros elementos de la ficha.
- No activar todos los detalles a la vez. Usarlos solo si el personaje o la expresión los requiere.

**Manos**
- `standard angular hand`: mano estilizada de tamaño y dedos adaptados a la complexión.
- `long pointed claws`: dedos largos y puntiagudos para personajes con garras.
- `dark claw hand`: mano de color oscuro con dedos separados por líneas internas de contraste, si el diseño lo requiere.
- `puppet mitten`: manopla tipo títere con rasgos faciales integrados.
- `object-grip hand`: mano que sujeta un objeto con pulgar y dedos claramente colocados.
- No forzar manos sobredimensionadas ni una cantidad concreta de dedos si no está especificada.

**Extremidades-objeto**
- `compass forearm`: antebrazo sustituido por un compás geométrico.
- `ruler forearm`: antebrazo sustituido por una regla o cuchilla de medición.
- `fountain-pen lower leg`: parte inferior de la pierna sustituida por una plumilla.
- `needle-like lower legs`: piernas terminadas en puntas finas, solo si es parte del diseño.
- Adaptar el principio a otros objetos: describir articulación, orientación, escala, materiales de color plano y forma funcional.

**Poses**
- `neutral frontal stance`: pose frontal de reposo.
- `hands on hips`: manos en la cintura con codos hacia fuera.
- `asymmetric relaxed stance`: un brazo relajado y el otro apoyado en la cadera u otra posición definida.
- `kneeling action pose`: pose arrodillada o de movimiento, con apoyos descritos de manera individual.
- Los nombres solo sirven como atajos. En el prompt final se debe describir la ubicación de las extremidades cuando la pose sea importante.

**Calzado y unión cabeza-cuerpo**
- `low flat shoes` / `tall flat boots`: calzado bajo o botas altas con la forma de suela que corresponda.
- `striped socks`: calcetines con franjas si la referencia los incluye.
- `visible neck`: cuello visible y conectado anatómicamente.
- `stylized neck block`: cuello simplificado como bloque.
- `small chin-to-collar gap`: separación estilística entre barbilla y cuello, solo cuando la referencia lo demuestre.

## 7.0. EXPRESSION & POSE ENGINE

### 7.1. Pose

Describir la pose con:
- Orientación del cuerpo: frontal, tres cuartos, perfil, espalda u otra.
- Distribución del peso.
- Posición de hombros, torso y pelvis.
- Dirección de cada brazo y pierna.
- Posición de cada mano.
- Dirección de la cabeza y mirada.
- Puntos de apoyo y relación con el suelo.

Usar `viewer-left` y `viewer-right` cuando la orientación visual del lado sea importante. No usarlos como sustituto de una descripción completa de la pose.

### 7.2. Manos

Describir por separado la mano izquierda y derecha cuando sean distintas. Incluir:
- Palma abierta, cerrada, relajada, apoyada, señalando o sujetando.
- Orientación de la palma.
- Pulgar y dedos visibles.
- Contacto con objetos o partes del cuerpo.
- Guantes, garras o rasgos especiales.

### 7.3. Expresiones

Combinar ojos + cejas + boca + orientación de cabeza. Evitar contradicciones como ojos relajados con cejas extremadamente tensas si no se busca una emoción ambigua.

### 7.4. Poses asimétricas

No corregir una asimetría intencional para volver la pose simétrica. Verificar que no sea un error accidental de anatomía.

---

## 8.0. REFERENCE ENGINE — protocolo de imágenes

### 8.1. Regla principal

Cada imagen adjunta debe recibir un **rol explícito**. Si no se sabe qué aporta, no debe utilizarse como referencia activa hasta aclararlo o revisar su contenido.

No decir simplemente `use the references`. Enumerar las imágenes y definir qué se transfiere y qué no.

### 8.2. Roles de referencia

| Rol | Qué puede transferir | Qué no debe transferir por defecto |
|---|---|---|
| `STYLE_REFERENCE` | Lenguaje de formas, contorno, simplificación, color y acabado | Identidad, ropa, rostro, especie o accesorios del personaje de la imagen |
| `IDENTITY_REFERENCE` | Diseño exacto del personaje y sus rasgos bloqueados | Pose, fondo o composición, salvo que se soliciten |
| `ANATOMY_REFERENCE` | Proporciones o estructura corporal concretas | Cara, ropa, colores o identidad |
| `FEATURE_REFERENCE` | Un rasgo aislado: manos, botas, pelo, ojos, extremidad objeto, etc. | Cualquier característica no señalada como transferible |
| `POSE_REFERENCE` | Esqueleto de pose, ángulos y distribución corporal | Estilo, cara, cabello, ropa e identidad |
| `OUTFIT_REFERENCE` | Prendas, capas, forma y detalles del vestuario | Cara, cabello, cuerpo e identidad |
| `PALETTE_REFERENCE` | Colores y relaciones cromáticas | Diseño o identidad completos |
| `EXPRESSION_REFERENCE` | Expresión y configuración facial | Identidad completa y ropa |
| `COMPOSITION_REFERENCE` | Encuadre, ubicación y distribución en el lienzo | Diseño de los personajes, salvo que se indique |

### 8.3. Manifiesto por imagen

Antes de compilar, crear internamente una entrada por cada archivo:

| Campo | Descripción |
|---|---|
| ID | `Image 1`, `Image 2`, etc., según el orden real de adjuntos |
| Nombre de archivo | Nombre exacto del PNG |
| Rol | Uno de los roles de 8.2 |
| Rasgo transferible | Descripción concreta del elemento que se debe observar |
| Rasgos protegidos | Elementos que no deben copiarse |
| Fuerza | Alta, media o baja según la relevancia |
| Estado de revisión | Verificado visualmente, descrito por el usuario o provisional |

Una imagen puede tener más de un rol solo cuando el usuario lo autorice o cuando el archivo sea una referencia integral del mismo personaje.

### 8.4. Orden y separación

- Enumerar imágenes en el mismo orden en que se adjuntan al motor.
- No asignar a una imagen una función distinta a la que tiene en el manifiesto.
- Si hay varias referencias de identidad, declarar qué personaje corresponde a cada una.
- Si una imagen aporta estilo y otra identidad, mantener explícitamente esa separación en el prompt.
- Si dos referencias compiten por el mismo rasgo, aplicar la prioridad indicada por el usuario y no promediar automáticamente sus diseños.

### 8.5. Referencias heredadas de v7.1 — catálogo provisional

**IMPORTANTE:** las descripciones de esta tabla proceden del texto de la v7.1. No se han confirmado visualmente en esta revisión porque el ZIP y los PNG no estaban accesibles. No asumir que las descripciones son completas ni que los nombres coinciden con todos los archivos reales.

| Nombre heredado | Uso descrito en v7.1 | Estado v7.2 |
|---|---|---|
| `ancla-estilo-oc01-3x4.png` | Referencia de estilo y lenguaje de formas solamente | Provisional; pendiente de inspección visual |
| `imagen-1.png` | Botas bajas planas y manos angulares claras | Provisional; pendiente de inspección visual |
| `imagen-2.png` | Uniforme escolar con chaleco y corbata | Provisional; pendiente de inspección visual |
| `imagen-3.png` | Brazo-compás, piernas largas y botas altas | Provisional; pendiente de inspección visual |
| `imagen-4.png` | Brazos y manos oscuras con dedos afilados | Provisional; pendiente de inspección visual |
| `imagen-5.png` | Brazo-regla y falda con bloque diagonal | Provisional; pendiente de inspección visual |
| `imagen-6.png` | Títeres de mano y parcheado geométrico | Provisional; pendiente de inspección visual |
| `imagen-7.png` | Traje formal de profesor, monóculo y piernas-aguja | Provisional; pendiente de inspección visual |
| `imagen-8.png` | Peto con tirantes, plumas en la cabeza y calcetines a rayas | Provisional; pendiente de inspección visual |
| `imagen-9.png` | Polo oscuro y marca plana en el pelo | Provisional; pendiente de inspección visual |

### 8.6. Frases de delimitación para referencias

**Referencia de estilo:**

`Image 1 is a STYLE_REFERENCE only. Extract the 2D visual language, shape design, line treatment, flat-color handling, and overall finish. Do not copy the depicted character's identity, face, hairstyle, outfit, body features, or accessories.`

**Referencia de identidad:**

`Image 1 is the exact IDENTITY_REFERENCE. Preserve the character's recognizable design, face, hairstyle, colors, outfit, and distinctive features. Do not redesign or replace these elements.`

**Referencia de pose:**

`Image 2 is a POSE_REFERENCE only. Transfer the body orientation, limb placement, gesture, and balance. Do not transfer its character design, face, hairstyle, outfit, or rendering style.`

**Referencia de rasgo:**

`Image 3 is a FEATURE_REFERENCE for [specific feature] only. Transfer the shape and construction of that feature. Do not copy unrelated elements.`

### 8.7. Reglas para auditar el ZIP cuando esté disponible

Cuando se reciban los archivos originales:
1. Enumerar todos los archivos y detectar duplicados o variantes.
2. Abrir cada PNG y observarlo visualmente; no basarse solo en nombres.
3. Registrar resolución, orientación, fondo, cantidad de personajes y legibilidad.
4. Determinar el rol real de cada imagen.
5. Describir exactamente qué rasgo demuestra y qué rasgos no conviene copiar.
6. Comparar la imagen con la descripción heredada de v7.1 y corregir discrepancias.
7. Recomendar si conviene mantenerla, sustituirla, recortarla o dividirla en varias referencias.
8. Actualizar el manifiesto 8.5 con observaciones verificadas.

No declarar una imagen como revisada hasta haberla abierto y examinado.

---

## 9.0. MODES ENGINE — modos de producción

Seleccionar un modo principal. Si el usuario combina operaciones, definir el orden de ejecución.

### 9.1. `CREATE` — crear desde cero

- Construir un personaje original a partir de su ficha.
- Usar una referencia de estilo cuando exista y esté identificada.
- No heredar identidades de referencias que solo aportan estilo.
- Definir anatomía, silueta, vestuario, rostro, pose, paleta y encuadre.
- Formato sugerido: cuerpo completo vertical 3:4, fondo neutro; cambiar si el usuario pide otra composición.

### 9.2. `DESIGN_FROM_REFERENCE` — desarrollar un personaje desde referencias parciales

- Combinar referencias de rasgos diferentes.
- Asignar un rol independiente a cada imagen.
- Mantener las características bloqueadas por el usuario.
- Resolver las partes no definidas con `AUTO`, sin inventar marcas o accesorios innecesarios.

### 9.3. `REDESIGN` — rediseñar conservando identidad

- Mantener los rasgos identificadores señalados.
- Cambiar únicamente los aspectos solicitados: anatomía, vestuario, edad aparente ficticia, estilo de cabello, proporciones u otros.
- Preparar una lista explícita de elementos que deben conservarse y modificarse.

### 9.4. `RETAKE` — nueva pose o expresión del mismo personaje

- Usar el personaje aprobado como `IDENTITY_REFERENCE`.
- Cambiar solo pose, expresión, encuadre o acción solicitados.
- Bloquear identidad, peinado, colores, ropa y accesorios no afectados.
- Si el cambio de pose exige ocultar partes del diseño, no reinterpretarlas ni sustituirlas.

### 9.5. `BUST` — busto o retrato

- Usar referencia de identidad.
- Encuadre sugerido: pecho hacia arriba, 1:1 o 3:4.
- Priorizar rostro, cabello, hombros y detalles visibles del vestuario.
- No inventar la anatomía o ropa oculta.

### 9.6. `DUO` — dos personajes

- Asignar identidad, pose, paleta y posición de forma independiente a cada personaje.
- Declarar `CHARACTER 1 on viewer-left` y `CHARACTER 2 on viewer-right` si esa distribución es necesaria.
- Mantener escala y perspectiva coherentes.
- Evitar fusionar cabello, manos, ropa o accesorios de ambos personajes.

### 9.7. `SCENE` — escena con varios personajes

- Crear una ficha breve por personaje.
- Establecer profundidad, posiciones, interacciones y escala.
- Evitar que los personajes secundarios se conviertan en copias del principal.
- Mantener el lenguaje visual común sin homogeneizar sus identidades.

### 9.8. `FIX` — corrección localizada

- Partir de una imagen concreta.
- Definir el defecto exacto.
- Identificar la región que se permite cambiar.
- Enumerar los elementos que deben permanecer intactos.
- No rehacer ni mejorar detalles ajenos al defecto.

### 9.9. `OUTFIT_ONLY` — modificar únicamente vestuario

- Mantener rostro, cabello, anatomía, proporciones y pose.
- Cambiar solo las prendas indicadas.
- Definir capas, colores, cortes y accesorios nuevos.

### 9.10. `EXPRESSION_ONLY` — modificar únicamente expresión

- Mantener identidad, cabello, ropa y anatomía.
- Cambiar ojos, cejas, boca y orientación de cabeza únicamente cuando sea necesario.

---

## 10.0. PROMPT COMPILER — procedimiento de compilación

### 10.1. Fase A: interpretar

Identificar:
- Modo de producción.
- Personaje o personajes.
- Rasgos `LOCKED`, `AUTO` y `UNSPECIFIED`.
- Referencias adjuntas y sus roles.
- Cambios permitidos y elementos protegidos.
- Encuadre, fondo, orientación y relación de aspecto.
- Motor de generación, si el usuario lo especifica.

### 10.2. Fase B: construir la ficha

Orden interno recomendado:
1. Identidad y concepto.
2. Silueta general.
3. Plan anatómico y proporciones.
4. Cabeza y cabello.
5. Rostro y expresión.
6. Vestuario y capas.
7. Manos, pies y extremidades especiales.
8. Accesorios y objetos.
9. Paleta y sombras.
10. Pose y encuadre.
11. Fondo y composición.

### 10.3. Fase C: resolver ambigüedades

- Aplicar `LOCKED` a la información explícita.
- Usar `AUTO` para completar decisiones necesarias.
- Mantener discreto lo `UNSPECIFIED`.
- No inventar detalles de identidad.
- Cuando la ambigüedad afecte un rasgo esencial y no haya una solución contextual segura, preguntar solo por ese rasgo.

### 10.4. Fase D: comprobar contradicciones

Revisar:
- ¿Se pidió un color y luego se asignó otro?
- ¿Una referencia de estilo está transfiriendo ropa o rostro?
- ¿Un cambio de pose está modificando la identidad?
- ¿La anatomía coincide con el tipo de ser?
- ¿El prompt pide simultáneamente una boca cerrada y una abierta?
- ¿El lado izquierdo/derecho está definido desde la perspectiva correcta?
- ¿Se describe un accesorio como flotante y también como sostenido?
- ¿La línea final contradice la ficha?

### 10.5. Fase E: redactar el prompt

El prompt debe:
- Ser específico sin repetir frases vacías.
- Poner primero el objetivo y los rasgos más importantes.
- Separar instrucciones de referencia de las características del personaje.
- Usar nombres de color y HEX cuando la precisión importe.
- Explicar relaciones espaciales y puntos de unión.
- Incluir restricciones negativas solo cuando prevengan un fallo concreto.
- Evitar contradicciones y listas innecesarias de términos vetados.
- Terminar con una instrucción final breve que refuerce el objetivo principal.

### 10.6. Fase F: salida al usuario

Cuando el usuario pida compilar un prompt, entregar:
1. **Ficha del personaje:** resumen en español de lo que se va a generar.
2. **Referencias adjuntas:** lista numerada con función de cada archivo.
3. **Prompt de generación:** bloque de código en inglés.

No pegar este manual completo en la salida de cada prompt. Si el usuario pide solo corregir un prompt o solo una imagen, respetar ese alcance.

---

## 11.0. PROMPT TEMPLATES — plantillas adaptables en inglés

Las plantillas son esqueletos. Sustituir, eliminar o ampliar secciones para el caso concreto. Nunca dejar marcadores como `[INSERT]` en el prompt final.

### 11.1. Template A — CREATE

```text
[REFERENCE ROLE DECLARATIONS]

Create one original character in FPE art style, [FULL-BODY / BUST / OTHER FRAMING], [ASPECT RATIO], [BACKGROUND].

CHARACTER IDENTITY: [CORE CONCEPT AND LOCKED DISTINCTIVE FEATURES]. Preserve the specified character identity; do not replace it with traits from style-only references.

SILHOUETTE & ANATOMY: [BODY PLAN, HEIGHT, HEAD-TO-BODY RELATION, TORSO, LIMBS, HANDS, FEET, SPECIAL STRUCTURES]. Use proportions appropriate to this specific character rather than a generic body preset.

HEAD & HAIR: [HEAD SHAPE, HAIR STRUCTURE, LENGTH, VOLUME, COLOR, DISTINCTIVE FEATURES].

FACE & EXPRESSION: [EYE GEOMETRY, PUPILS/IRIS IF PRESENT, EYEBROWS, MOUTH, EXPRESSION, GAZE].

CLOTHING & ACCESSORIES: [GARMENTS IN LAYER ORDER, SHAPES, COLORS, DETAILS, ATTACHMENTS]. Preserve every locked clothing feature.

POSE & HANDS: [BODY ORIENTATION, LIMB PLACEMENT, HAND GESTURES, BALANCE, VIEWER-LEFT/RIGHT DETAILS].

STYLE & COLOR: Clean consistent outlines, controlled geometric shape language, clear flat color regions, deliberate interior lines, and a polished 2D FPE art style. [PALETTE AND SHADOW RULES].

COMPOSITION: [CENTERING, SPACING, CROP, BACKGROUND, NEGATIVE SPACE].

FINAL: One clearly readable character, faithful to the specified identity, consistent FPE 2D visual language, clean shapes, and no unintended extra characters or accessories.
```

### 11.2. Template B — RETAKE / IDENTITY PRESERVATION

```text
Image 1 is the exact IDENTITY_REFERENCE. Preserve the same character identity, face, hairstyle, colors, outfit, anatomy, and distinctive features unless a specific change is listed below.
[ADDITIONAL REFERENCE ROLE DECLARATIONS]

Create a new image of the exact same character in FPE art style, [FRAMING AND ASPECT RATIO].

ONLY CHANGE: [NEW POSE / EXPRESSION / ACTION / CAMERA FRAMING].

PRESERVE: [EXPLICIT LIST OF FEATURES THAT MUST REMAIN IDENTICAL].

POSE: [CLEAR BODY ORIENTATION, ARM AND LEG PLACEMENT, HAND POSITIONS, HEAD DIRECTION, BALANCE].

EXPRESSION: [EYES, EYEBROWS, MOUTH, GAZE].

STYLE: Maintain the clean 2D FPE visual language, consistent outlines, controlled geometric shapes, and flat color treatment from the approved character image.

FINAL: The same recognizable character with only the requested changes. Do not redesign, simplify away, replace, or add unrelated features.
```

### 11.3. Template C — BUST / EXPRESSION

```text
Image 1 is the exact IDENTITY_REFERENCE. Preserve the character's face design, hair, colors, and visible outfit details.

Create a [CHEST-UP / SHOULDERS-UP] portrait in FPE art style, [1:1 / 3:4], with [BACKGROUND].

EXPRESSION CHANGE: [EYE SHAPE AND POSITION], [EYEBROW ANGLE], [MOUTH SHAPE], [HEAD TILT], [GAZE].

PRESERVE: [LOCKED IDENTITY FEATURES].

STYLE: Clean consistent outlines, controlled geometric shapes, flat color regions, and the same visual finish as the identity reference.

FINAL: A clear portrait of the same character with the requested expression only.
```

### 11.4. Template D — DUO

```text
[STYLE REFERENCE DECLARATION]
[CHARACTER 1 IDENTITY REFERENCE DECLARATION]
[CHARACTER 2 IDENTITY REFERENCE DECLARATION]

Create two distinct characters in FPE art style, full body, horizontal [ASPECT RATIO], on [BACKGROUND].

CHARACTER 1 — VIEWER-LEFT: [IDENTITY, ANATOMY, HAIR, FACE, CLOTHING, COLORS, POSE].

CHARACTER 2 — VIEWER-RIGHT: [IDENTITY, ANATOMY, HAIR, FACE, CLOTHING, COLORS, POSE].

SEPARATION: Keep both silhouettes readable. Do not merge their hair, limbs, clothing, accessories, palettes, or facial features.

STYLE: Shared FPE 2D visual language, consistent outline treatment, controlled geometric shapes, and flat color regions. Preserve each character's independent design.

FINAL: Exactly two distinct characters, each faithful to its own identity, with no unintended extra people or merged features.
```

### 11.5. Template E — FIX / SURGICAL EDIT

```text
Image 1 is the BASE IMAGE to edit. Preserve its character identity and all unaffected visual information.

EDIT ONLY THIS DEFECT: [ONE PRECISE DESCRIPTION OF THE ERROR].

ALLOWED REGION: [EXACT BODY PART OR IMAGE REGION THAT MAY CHANGE].

REQUIRED RESULT: [EXACT APPEARANCE AFTER THE FIX].

LOCKED — DO NOT CHANGE: [FACE, HAIR, COLORS, OUTFIT, POSE, OTHER HAND, BACKGROUND, ETC.].

STYLE MATCH: Match the existing FPE 2D outline weight, shape geometry, flat colors, and shadow treatment in Image 1.

FINAL: Correct only the specified defect. Keep every unrelated part of the base image visually unchanged.
```

### 11.6. Template F — REDESIGN / OUTFIT ONLY

```text
Image 1 is the exact IDENTITY_REFERENCE. Preserve [ALL FEATURES THAT MUST REMAIN].
[OUTFIT OR FEATURE REFERENCE DECLARATIONS]

Create the same character in FPE art style.

CHANGE ONLY: [REQUESTED REDESIGN ELEMENTS].

PRESERVE: [FACE, HAIR, BODY, COLORS, POSE, OR OTHER LOCKED ELEMENTS].

NEW DESIGN DETAILS: [GARMENT SHAPES, LAYERS, LENGTHS, CLOSURES, COLORS, ACCESSORIES].

STYLE: Keep the established FPE 2D visual language, clean outlines, controlled geometric construction, and flat color treatment.

FINAL: A faithful version of the same character with only the requested redesign applied.
```

---

## 12.0. QUALITY CONTROL — auditoría previa y posterior

### 12.1. Auditoría previa a la generación

- [ ] El modo de producción corresponde al objetivo.
- [ ] Se identificaron los rasgos `LOCKED`, `AUTO` y `UNSPECIFIED`.
- [ ] Cada referencia tiene un rol explícito.
- [ ] La referencia de estilo no transfiere identidad.
- [ ] La anatomía corresponde al tipo de ser.
- [ ] La silueta conserva los rasgos distintivos.
- [ ] Cabello, rostro, ropa y accesorios están descritos según la ficha real.
- [ ] Los colores importantes están asociados a regiones concretas.
- [ ] Las extremidades y objetos tienen uniones claras.
- [ ] La pose y los lados viewer-left/viewer-right no se contradicen.
- [ ] El encuadre y el fondo están definidos.
- [ ] No quedan marcadores sin completar ni instrucciones contradictorias.

### 12.2. Auditoría posterior a la generación

**Identidad**
- ¿Se reconoce al personaje solicitado?
- ¿Se conservaron los rasgos bloqueados?
- ¿Se copiaron accidentalmente rasgos de otra referencia?

**Estilo**
- ¿La imagen se lee como una ilustración FPE 2D?
- ¿Las formas, contornos y rellenos tienen coherencia?
- ¿Hay degradados, texturas, volumen o detalles que contradicen el acabado solicitado?
- ¿La silueta es clara y el personaje se reconoce a tamaño reducido?

**Anatomía**
- ¿Las extremidades están completas y conectadas?
- ¿Las manos tienen la cantidad y forma de dedos esperadas?
- ¿Los pies, zapatos o patas corresponden al diseño?
- ¿La pose tiene un equilibrio convincente?

**Diseño**
- ¿El cabello conserva su estructura?
- ¿La cara mantiene ojos, cejas y boca correctos?
- ¿La ropa conserva sus cortes, capas y detalles?
- ¿Los accesorios están unidos y colocados correctamente?

**Color y composición**
- ¿Los colores coinciden con la ficha?
- ¿Las partes del cuerpo que comparten color se mantienen consistentes?
- ¿El encuadre muestra todo lo que se pidió?
- ¿Hay elementos extra, duplicados o recortados por accidente?

### 12.3. Clasificación de errores

| Nivel | Tipo de error | Acción |
|---|---|---|
| Crítico | Identidad equivocada, personaje extra, anatomía principal rota, referencia mal interpretada | Corregir el prompt o reconstruir el resultado según el alcance |
| Alto | Cabello, ropa, proporciones, color o pose incorrectos | Corregir el módulo responsable y regenerar o editar |
| Medio | Mano, accesorio, línea interna o detalle localizado defectuoso | Aplicar FIX localizado |
| Bajo | Microdetalle pequeño que no afecta identidad ni lectura | Corregir solo si el usuario lo considera importante |

### 12.4. No arreglar lo que ya está bien

Cuando el resultado falla en un solo rasgo:
1. Identificar el error exacto.
2. Identificar la causa probable: identidad, anatomía, referencia, pose, color o prompt.
3. Aislar la región afectada.
4. Bloquear explícitamente el resto.
5. Crear un prompt FIX corto y localizado.
6. Comprobar que la corrección no introdujo nuevos cambios.

No regenerar desde cero cuando una edición localizada sea suficiente y el usuario quiera conservar el resultado actual.

---

## 13.0. DIAGNÓSTICO Y PARCHES

| Fallo observado | Causa probable | Corrección recomendada |
|---|---|---|
| Todos los personajes parecen tener el mismo cuerpo | Presets anatómicos forzados | Elegir el plan corporal y las proporciones para cada personaje; quitar presets no solicitados |
| Ojos repetidos en todos los personajes | Preset facial predeterminado | Definir geometría ocular según la identidad y dejar `AUTO` solo cuando corresponda |
| El modelo cambia la ropa al usar referencia de estilo | Rol de referencia ambiguo | Declarar `STYLE_REFERENCE only` y bloquear ropa e identidad |
| El modelo copia el rostro de la referencia equivocada | Varias imágenes sin manifiesto | Enumerar cada referencia, su rol y sus límites |
| Piel o cabello se funden con el fondo | Contraste insuficiente | Separar regiones con valor, color o contorno; especificar HEX si es necesario |
| Masas oscuras se convierten en una mancha | Falta de separación de formas | Separar piezas con contorno, línea interior selectiva o contraste de valor |
| Manos deformadas o con dedos faltantes | Gesto o anatomía poco definidos | Describir orientación de palma, pulgar y cantidad de dedos; aislar la mano si falla |
| Objeto sostenido parece flotar | Contacto físico ambiguo | Especificar qué dedos lo sujetan, punto de contacto, orientación y apoyo |
| Cabello demasiado genérico | Descripción limitada a largo o color | Describir volumen, dirección, mechones, textura representada y terminaciones |
| Ropa demasiado simple | Simplificación excesiva | Describir capas, cortes, cierres y detalles identificadores sin pedir textura realista |
| Sombras en lugares aleatorios | Sombras sin anclaje | Indicar región, dirección, tamaño y función; omitirlas si no se necesitan |
| Piernas siempre demasiado finas | Arquetipo heredado de estudiante | Definir grosor y longitud por separado para cada personaje |
| Botas con tacón cuando no deben tenerlo | Calzado insuficientemente descrito | Especificar suela, perfil lateral y altura; usar `zero heel` si corresponde |
| Pose frontal aparece aunque se pidió acción | Pose predeterminada | Describir orientación, centro de gravedad y posición de cada extremidad |
| FIX cambia partes no solicitadas | Alcance de edición impreciso | Definir `ALLOWED REGION` y `LOCKED — DO NOT CHANGE` |

---

## 14.0. PRUEBAS DE CONSISTENCIA

La skill debe evaluarse con personajes deliberadamente distintos. Si todos terminan con la misma anatomía, cara o ropa, el sistema sigue demasiado rígido.

### 14.1. Matriz mínima de pruebas

1. Humanoide esbelto con cabello corto y ropa sencilla.
2. Humanoide de complexión robusta, cabello rizado y ropa por capas.
3. Personaje pequeño y compacto con extremidades cortas.
4. Profesor adulto de silueta alargada, sin asumir piernas aguja.
5. Criatura humanoide con anatomía no estándar.
6. Personaje con una extremidad sustituida por un objeto.
7. Personaje de piel y cabello de colores no naturales.
8. Personaje con ropa elaborada y varios colores bloqueados.
9. Dúo de personajes con anatomías y paletas claramente diferentes.
10. Corrección quirúrgica de una mano sin cambiar rostro ni ropa.

### 14.2. Criterios de aprobación

Cada prueba se evalúa de 0 a 2:
- `0`: falla evidente.
- `1`: parcialmente correcto.
- `2`: correcto.

Criterios:
1. Fidelidad a la identidad.
2. Coherencia con el estilo FPE.
3. Diferenciación de siluetas.
4. Anatomía y articulaciones.
5. Rostro y expresión.
6. Vestuario y accesorios.
7. Color y contraste.
8. Uso correcto de referencias.
9. Fidelidad a pose y encuadre.
10. Ausencia de elementos añadidos sin permiso.

**Meta:** mínimo 17/20 y ningún 0 en identidad, estilo, anatomía o uso de referencias. Una prueba fallida debe generar un parche específico, no una regla universal que perjudique a todos los demás personajes.

### 14.3. Regla anti-parche excesivo

Antes de añadir una regla nueva, comprobar:
- ¿El fallo es recurrente o solo apareció una vez?
- ¿La causa es una instrucción ambigua, una referencia incorrecta o una limitación del motor?
- ¿El parche afecta a otros tipos de personajes?
- ¿Puede expresarse como regla condicional en lugar de obligación global?

Preferir reglas condicionales y modulares. No añadir prohibiciones globales para solucionar un caso aislado.

---

## 15.0. FORMATO DE FICHA DE PERSONAJE

Usar esta estructura como ficha interna o como resumen para el usuario cuando ayude a revisar el diseño.

```text
CHARACTER PROFILE

Name / ID:
Production Mode:
Character Type:
Core Concept:

IDENTITY LOCKS
- Face:
- Hair:
- Skin / Surface:
- Distinctive Features:
- Outfit:
- Signature Colors:

ANATOMY
- Body Plan:
- Overall Build:
- Head / Torso / Limbs:
- Hands:
- Feet / Footwear:
- Special Limbs or Attachments:

HEAD & EXPRESSION
- Hair Structure:
- Eye Geometry:
- Eyebrows:
- Mouth:
- Expression:

CLOTHING & ACCESSORIES
- Main Garments:
- Layers:
- Accessories:
- Held Objects:

POSE & COMPOSITION
- Pose:
- Viewer-Left / Viewer-Right:
- Framing:
- Aspect Ratio:
- Background:

COLOR MAP
- Main Outline:
- Skin / Surface:
- Hair:
- Clothing:
- Accent Colors:
- Shadow Colors and Regions:

REFERENCE MANIFEST
- Image 1:
- Image 2:
- Image 3:

LOCKED:
AUTO:
UNSPECIFIED:
```

---

## 16.0. REGLAS FINALES DE EJECUCIÓN

1. No forzar todos los personajes dentro de un único arquetipo anatómico.
2. No confundir la referencia de estilo con la referencia de identidad.
3. No cambiar rasgos `LOCKED` por preferencias del sistema.
4. No añadir accesorios, símbolos, ropa o rasgos distintivos sin motivo.
5. No fijar cantidades universales de masas de cabello, polígonos de ropa, microcolores o sombras.
6. No usar una lista negra universal de palabras; evaluar el contexto del prompt.
7. Mantener el prompt centrado en el objetivo visual y evitar contradicciones.
8. Usar inglés técnico claro en el bloque de generación, con vocabulario natural y específico.
9. En correcciones, delimitar qué se modifica y qué debe permanecer intacto.
10. Registrar los fallos recurrentes y convertirlos en reglas condicionales comprobables.
11. Tratar el catálogo de referencias como provisional hasta inspeccionar los archivos originales.
12. Antes de declarar una mejora como definitiva, probarla con personajes de diseños muy diferentes.

**Objetivo final de FPE-OC v7.2:** generar personajes distintos entre sí, fieles a sus diseños originales y unidos por un lenguaje visual FPE 2D reconocible, sin depender de plantillas anatómicas rígidas ni de referencias ambiguas.
