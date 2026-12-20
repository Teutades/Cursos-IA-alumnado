# 🧪 Módulo 6. Proyecto práctico final comercio/PYME — Ejercicios prácticos por sesión

**Duración:** 110 horas · **Sesiones globales 59–80** (22 sesiones de 5 h) · **Sesiones del módulo 1–22**

Estas fichas **no repiten** los ejercicios E6.01–E6.15 del libro del alumnado: convierten el proyecto final en un trabajo real guiado por **hitos y entregables acumulativos**. Cada sesión produce una pieza que se reutiliza en la siguiente, hasta cerrar con la presentación y defensa del proyecto. La duración de la defensa la asigna el centro; estas fichas no la fijan y se adaptan al tiempo que el centro comunique.

## 🛍️ Dos vías de trabajo

- **Vía comercio real:** trabajas sobre tu propio comercio o PYME (o uno que te autorice por escrito). Nunca traigas a clase datos personales reales de clientes: trabaja con datos **anonimizados o seudonimizados** (códigos C001, C002…), cifras agregadas y ejemplos inventados. Si una actividad necesitara datos de personas, primero se pide **consentimiento** informado y se registra; sin consentimiento, se usan datos ficticios.
- **Vía EUSKAL DENDA (caso ficticio):** quien no tenga comercio usa **EUSKAL DENDA, comercio ficticio** creado para el curso. Todos sus datos son inventados y deben etiquetarse como ficticios en cada entregable. La exigencia y la rúbrica son las mismas que en la vía real.

En ambas vías: ninguna decisión sobre personas se delega por completo a una IA; una persona revisa, puede modificar y responde. No subas datos reales identificables a herramientas externas de IA.

## 🗂️ Carpeta del proyecto y hitos acumulativos

Crea una carpeta `proyecto-final/` con subcarpetas `01-alcance`, `02-diseno`, `03-implantacion`, `04-pruebas`, `05-documentacion`, `06-defensa`. Cada entregable se guarda con fecha y versión (`v1`, `v2`…). Hitos que se revisan en clase:

| Hito | Sesión global | Qué se entrega |
|:--|:--|:--|
| H0 | 59 | Ficha de proyecto y vía elegida |
| H1 | 61 | Acta de alcance con objetivos y criterios de aceptación |
| H2 | 63 | Decisión de herramientas justificada |
| H3 | 65 | Diseño de datos y flujos aprobado |
| H4 | 66 | Plan: riesgos, recursos y cronograma |
| H5 | 71 | Prototipo funcional (datos + documentos + panel + CRM) |
| H6 | 75 | Versión candidata probada y corregida |
| H7 | 77 | Documentación técnica y de uso |
| H8 | 79–80 | Defensa y entrega final con plan de continuidad |

## 🕘 Reparto de cada sesión (300 minutos, descanso incluido)

| Bloque | Minutos |
|:--|:--|
| Arranque | 15 |
| Práctica guiada | 90 |
| Descanso | 30 |
| Práctica en parejas o autónoma | 105 |
| Puesta en común | 40 |
| Cierre | 20 |
| **Total** | **300** |

En las sesiones de defensa los bloques se adaptan (orden de defensas, preguntas y feedback) manteniendo la suma de 300 minutos.

---

## Sesión 59 (Módulo 6 · Sesión 1). Arranque del proyecto: vía, ficha y reglas de datos

- **Objetivo:** elegir la vía de trabajo (comercio real anonimizado o EUSKAL DENDA ficticio), abrir la carpeta del proyecto y firmar las reglas de uso de datos.
- **Materiales:** libro del alumnado (Módulo 6), ordenador, plantilla de ficha de proyecto, carpeta `proyecto-final/`.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.1.1. Ficha de proyecto (H0)**
1. Escribe nombre del proyecto, comercio (real anonimizado o «EUSKAL DENDA — caso ficticio») y persona responsable.
2. Describe en 5 líneas qué hace el comercio, qué vende y a quién (sin datos personales reales).
3. Anota qué materiales de módulos anteriores reutilizarás (diagnóstico, datos de práctica, plantillas…).

**P6.1.2. Reglas de datos y consentimiento**
1. Lista qué datos necesitará tu proyecto y clasifícalos: públicos, internos, personales.
2. Para cada dato personal, escribe cómo lo anonimizarás o qué consentimiento pedirías y cómo lo registrarías.
3. Firma la hoja de reglas: sin datos reales identificables en clase ni en herramientas externas de IA.

**P6.1.3. Mapa de partida**
1. Dibuja cómo se trabaja hoy en 3 procesos del comercio (p. ej. pedidos, atención, campaña).
2. Marca dónde se pierde tiempo, dónde hay errores y dónde falta información.
3. Guarda el mapa en `01-alcance/` como línea de partida para comparar al final.

- **Entregable comprobable:** ficha de proyecto H0 + hoja de reglas de datos firmada + mapa de partida, en `01-alcance/`.
- **Rúbrica /10:** ficha completa y vía etiquetada 3 · reglas de datos y consentimiento correctas 3 · mapa de partida claro 2 · carpeta y versiones ordenadas 2.
- **Refuerzo:** usa la ficha de EUSKAL DENDA ya rellenada como modelo y adapta solo los campos marcados.
- **Ampliación:** añade una foto o croquis anonimizado del proceso actual y una estimación de horas semanales por proceso.
- **Referencia del libro:** Módulo 6, apartado 1 (Análisis de necesidades y alcance); complementa E6.01 sin repetirlo.

---

## Sesión 60 (Módulo 6 · Sesión 2). Diagnóstico de necesidades con evidencia

- **Objetivo:** recoger necesidades reales (o simuladas en EUSKAL DENDA) con evidencia, sin inventar hechos.
- **Materiales:** mapa de partida (sesión 59), guion de entrevista, hoja de observación, datos agregados anonimizados.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.2.1. Entrevistas y observación**
1. Prepara 8 preguntas abiertas sobre problemas, tiempos y errores (sin pedir datos personales de clientes).
2. Entrevista a una persona del comercio o, en la vía ficticia, simula la entrevista con un compañero que haga de responsable de EUSKAL DENDA y etiqueta el acta como ficticia.
3. Registra respuestas literales breves y separa hechos de opiniones.

**P6.2.2. Cuantificar el problema**
1. Elige 3 problemas del diagnóstico y busca una cifra de partida para cada uno (tiempo, errores, consultas sin responder…), con fuente y fecha.
2. Si no hay cifra fiable, define cómo la medirás durante una semana sin recoger datos personales.
3. Anota la línea base: será el «antes» de tus indicadores.

**P6.2.3. Priorización**
1. Puntúa cada problema por impacto, frecuencia y facilidad de mejora (1–5).
2. Ordena la lista y justifica en 3 líneas el problema elegido como principal.
3. Descarta explícitamente un problema que no requiera IA y di por qué.

- **Entregable comprobable:** acta de diagnóstico con evidencia, línea base de 3 problemas y priorización justificada, en `01-alcance/`.
- **Rúbrica /10:** evidencia sin hechos inventados 3 · línea base medible 3 · priorización razonada 2 · anonimización/consentimiento respetados 2.
- **Refuerzo:** trabaja con la tabla de problemas de EUSKAL DENDA y completa solo impacto y frecuencia.
- **Ampliación:** cruza dos fuentes (entrevista + observación) y señala una discrepancia y cómo la resuelves.
- **Referencia del libro:** Módulo 6, apartado 1; complementa E6.01.

---

## Sesión 61 (Módulo 6 · Sesión 3). Objetivos, alcance y criterios de aceptación (H1)

- **Objetivo:** convertir el diagnóstico en objetivos medibles y un alcance cerrado: qué entra, qué queda fuera y cómo se sabrá que funciona.
- **Materiales:** diagnóstico (sesión 60), plantilla de acta de alcance.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.3.1. Objetivos medibles**
1. Redacta 2–3 objetivos con la fórmula: mejorar [indicador] de [línea base] a [meta] en [plazo del proyecto].
2. Comprueba que cada objetivo depende de tu trabajo y no de factores externos (ventas totales, clima…).
3. Asigna a cada objetivo una forma de comprobación.

**P6.3.2. Alcance dentro/fuera**
1. Lista qué incluye el proyecto (procesos, herramientas, datos) y qué excluye expresamente.
2. Marca dependencias: accesos, permisos, personas que deben aprobar.
3. Estima si el alcance cabe en las sesiones restantes; recorta lo no esencial y registra el recorte.

**P6.3.3. Criterios de aceptación**
1. Escribe al menos 5 criterios comprobables («se acepta si…») ligados a los objetivos.
2. Incluye un criterio de datos/privacidad y uno de revisión humana.
3. Pide a un compañero que intente «romper» un criterio: si no puede comprobarse, reescríbelo.

- **Entregable comprobable:** acta de alcance H1 firmada (objetivos, dentro/fuera, criterios de aceptación), en `01-alcance/`.
- **Rúbrica /10:** objetivos medibles con línea base 3 · alcance realista y cerrado 3 · criterios comprobables 2 · dependencias y recortes registrados 2.
- **Refuerzo:** completa el acta de EUSKAL DENDA con objetivos ya redactados y añade solo los criterios.
- **Ampliación:** añade una tabla de «si sobra tiempo» con mejoras opcionales ordenadas.
- **Referencia del libro:** Módulo 6, apartado 1; complementa E6.02.

---

## Sesión 62 (Módulo 6 · Sesión 4). Requisitos y casos de uso: dónde sí y dónde no IA

- **Objetivo:** traducir el alcance a requisitos y decidir, caso a caso, qué hará la IA, qué hará una persona y qué no se automatizará.
- **Materiales:** acta de alcance H1, plantilla de requisitos, protocolo de IA del Módulo 5.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.4.1. Requisitos funcionales y no funcionales**
1. Lista requisitos funcionales (qué debe hacer el sistema) numerados RF-01, RF-02…
2. Lista requisitos no funcionales (seguridad, permisos, copias, accesibilidad, coste) RNF-01…
3. Relaciona cada requisito con un objetivo del acta de alcance.

**P6.4.2. Casos de uso con y sin IA**
1. Describe 4 casos de uso paso a paso: actor, entrada, proceso, salida, revisión humana.
2. Clasifica cada caso: IA aceptada, IA con revisión obligatoria o sin IA, y justifica.
3. Para los casos con IA, escribe qué datos puede ver y cuáles tiene prohibidos.

**P6.4.3. Alternativa manual**
1. Para cada caso crítico, describe cómo se trabaja si la herramienta falla o no hay conexión.
2. Define quién decide pasar a modo manual y cómo se registra.
3. Comprueba que ningún caso deja al comercio bloqueado.

- **Entregable comprobable:** tabla de requisitos RF/RNF + 4 casos de uso clasificados + alternativa manual, en `01-alcance/`.
- **Rúbrica /10:** requisitos trazables a objetivos 3 · clasificación IA/no IA justificada 3 · datos permitidos/prohibidos claros 2 · alternativa manual viable 2.
- **Refuerzo:** clasifica los casos de EUSKAL DENDA ya descritos en la plantilla.
- **Ampliación:** añade un caso límite (dato ambiguo o petición delicada) y su regla de derivación a persona.
- **Referencia del libro:** Módulo 6, apartados 1 y 3; complementa E6.11.

---

## Sesión 63 (Módulo 6 · Sesión 5). Selección de herramientas justificada (H2)

- **Objetivo:** elegir herramientas por requisitos, datos, coste y capacidad del equipo, con alternativa y plan de salida.
- **Materiales:** requisitos (sesión 62), acceso a fuentes oficiales de las herramientas candidatas, hoja de cálculo de matriz.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.5.1. Matriz ponderada**
1. Define criterios y pesos: encaje con requisitos, datos que exige, coste total, soporte, accesibilidad, facilidad para el equipo.
2. Evalúa al menos 3 opciones (incluye una sin IA o local) con fuente oficial y fecha de consulta.
3. Descarta cualquier opción que exija datos no permitidos o mantenimiento inviable, y regístralo.

**P6.5.2. Coste y capacidad reales**
1. Calcula el coste del primer año: licencias, horas de implantación, formación y mantenimiento.
2. Comprueba quién del equipo puede mantenerla y qué pasa si esa persona falta.
3. Anota límites de planes gratuitos que afecten a tu alcance.

**P6.5.3. Decisión y plan de salida**
1. Redacta la decisión H2: herramienta elegida, alternativa y motivos ligados a la matriz.
2. Escribe cómo exportarías los datos si hubiera que cambiar (formatos abiertos) y pruébalo con datos ficticios.
3. Registra qué NO harás con la herramienta aunque lo permita.

- **Entregable comprobable:** matriz ponderada con fuentes + coste anual + decisión H2 con plan de salida probado, en `02-diseno/`.
- **Rúbrica /10:** matriz con fuentes y pesos 3 · coste y capacidad realistas 3 · decisión trazable a requisitos 2 · plan de salida comprobado 2.
- **Refuerzo:** completa la matriz de EUSKAL DENDA con dos opciones ya precargadas.
- **Ampliación:** prueba la exportación/importación completa entre la elegida y la alternativa con datos ficticios.
- **Referencia del libro:** Módulo 6, apartado 2 (Selección justificada de herramientas); complementa E6.03.

---

## Sesión 64 (Módulo 6 · Sesión 6). Arquitectura de datos: inventario, minimización y anonimización

- **Objetivo:** diseñar qué datos guarda el proyecto, dónde, quién accede, cuánto tiempo y cómo se anonimizan.
- **Materiales:** casos de uso (sesión 62), herramientas elegidas (sesión 63), plantilla de diccionario de datos.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.6.1. Inventario y diccionario de datos**
1. Lista cada conjunto de datos (clientes seudonimizados, productos, pedidos, consultas…) y su finalidad.
2. Para cada campo: tipo, obligatorio sí/no, origen y quién puede verlo.
3. Elimina campos que no sirvan a un objetivo: minimización aplicada, no declarada.

**P6.6.2. Anonimización y consentimiento**
1. Define la seudonimización: código C001… y dónde se guarda la clave de correspondencia (fuera de clase, acceso mínimo).
2. Redacta el texto breve de información y consentimiento para los casos que lo necesiten, con finalidad y retirada.
3. Prepara el registro de consentimientos (fecha, finalidad, prueba, retirada) sin datos reales en clase.

**P6.6.3. Conservación, acceso y copias**
1. Fija plazo de conservación por conjunto de datos y qué se hace al vencer (borrado o anonimización).
2. Define roles con acceso mínimo: quién ve, quién edita, quién administra.
3. Describe la copia de seguridad: qué, dónde, cada cuánto y cómo se comprueba que restaura.

- **Entregable comprobable:** diccionario de datos minimizado + procedimiento de anonimización/consentimiento + tabla de conservación, roles y copias, en `02-diseno/`.
- **Rúbrica /10:** diccionario completo y minimizado 3 · anonimización y consentimiento correctos 3 · conservación y roles definidos 2 · copia comprobable 2.
- **Refuerzo:** depura el diccionario de EUSKAL DENDA eliminando 5 campos innecesarios justificados.
- **Ampliación:** simula una solicitud de acceso y de supresión sobre datos ficticios y documenta los pasos.
- **Referencia del libro:** Módulo 6, apartado 3 (Arquitectura de datos y flujos); complementa E6.04.

---

## Sesión 65 (Módulo 6 · Sesión 7). Arquitectura de flujos con revisión humana (H3)

- **Objetivo:** dibujar los flujos completos del proyecto (entradas, procesos, IA, revisión humana, salidas y errores) y aprobar el diseño.
- **Materiales:** diccionario de datos (sesión 64), casos de uso, herramienta de diagramas o papel.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.7.1. Diagrama de flujo principal**
1. Dibuja el flujo principal de principio a fin con símbolos consistentes y leyenda.
2. Marca en cada paso: persona o herramienta, datos que entran y salen, y registro que queda.
3. Señala los puntos de revisión humana obligatoria.

**P6.7.2. Flujos de error y excepción**
1. Dibuja qué ocurre si un dato falta, es erróneo o la IA responde mal.
2. Define la derivación a persona: quién, en qué plazo interno y con qué información.
3. Incluye el paso a alternativa manual definido en la sesión 62.

**P6.7.3. Revisión cruzada del diseño (H3)**
1. Intercambia tu diseño con un compañero: debe encontrar un hueco (dato sin origen, paso sin responsable, salida sin revisión).
2. Corrige los huecos y registra cambios con versión.
3. Marca el diseño como H3 aprobado solo si todos los casos de uso tienen flujo.

- **Entregable comprobable:** diagramas de flujo principal y de excepciones con revisión humana + registro de correcciones H3, en `02-diseno/`.
- **Rúbrica /10:** flujo completo y legible 3 · revisión humana en los puntos críticos 3 · excepciones y modo manual cubiertos 2 · correcciones de la revisión cruzada aplicadas 2.
- **Refuerzo:** completa el diagrama de EUSKAL DENDA al que le faltan los pasos de revisión.
- **Ampliación:** añade tiempos estimados por paso y detecta el cuello de botella.
- **Referencia del libro:** Módulo 6, apartado 3; complementa E6.04 y E6.12.

---

## Sesión 66 (Módulo 6 · Sesión 8). Riesgos, recursos y cronograma (H4)

- **Objetivo:** cerrar el plan del proyecto: riesgos con mitigación, recursos reales y cronograma por fases con evidencias.
- **Materiales:** diseño H3, calendario de sesiones restantes, plantilla de registro de riesgos.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.8.1. Registro de riesgos**
1. Lista al menos 8 riesgos (datos, herramienta, personas, tiempo, seguridad, aceptación del equipo…).
2. Valora probabilidad e impacto y define mitigación y señal de alerta para cada uno.
3. Asigna responsable de vigilar cada riesgo.

**P6.8.2. Recursos y dependencias**
1. Lista recursos: personas y horas, equipos, cuentas, licencias, accesos que debes pedir.
2. Marca dependencias externas y fecha límite para resolverlas.
3. Prepara el plan B si un recurso clave falla (herramienta alternativa de la sesión 63).

**P6.8.3. Cronograma por fases (H4)**
1. Reparte las sesiones 67–80 en fases: entorno, datos, documentos, campaña/panel, CRM, IA, atención, pruebas, indicadores, documentación, defensa.
2. Para cada fase: entregable, evidencia de fin y dependencia de la anterior.
3. Deja margen: al menos una sesión de corrección antes de la defensa y registra qué recortarías primero.

- **Entregable comprobable:** registro de riesgos + lista de recursos/dependencias + cronograma H4 con evidencias por fase, en `02-diseno/`.
- **Rúbrica /10:** riesgos con mitigación y responsable 3 · recursos y plan B realistas 3 · cronograma con evidencias y margen 2 · coherencia con alcance H1 2.
- **Refuerzo:** ordena el cronograma desordenado de EUSKAL DENDA y añade las evidencias.
- **Ampliación:** crea el diagrama de Gantt del cronograma y marca el camino crítico.
- **Referencia del libro:** Módulo 6, apartado 4 (Riesgos, recursos y cronograma); complementa E6.02 y E6.05.

---

## Sesión 67 (Módulo 6 · Sesión 9). Implantación fase 1: entorno, permisos y copia probada

- **Objetivo:** preparar el entorno de trabajo seguro: cuentas, permisos mínimos, estructura de carpetas y copia de seguridad restaurada de prueba.
- **Materiales:** plan H4, herramientas elegidas, datos ficticios de prueba, gestor de contraseñas o procedimiento de claves del centro.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.9.1. Entorno y cuentas**
1. Crea o verifica cuentas con contraseñas robustas y segundo factor donde sea posible; no compartas claves en clase.
2. Configura idioma, zona horaria, moneda y formatos según el diseño.
3. Registra en una tabla qué cuenta es de quién y para qué, sin escribir contraseñas.

**P6.9.2. Permisos mínimos**
1. Crea los roles definidos en la sesión 64 y asigna usuarios de prueba ficticios.
2. Comprueba con cada rol qué puede ver y qué no puede; corrige excesos.
3. Deja un único rol administrador y documenta quién lo ostenta.

**P6.9.3. Copia y restauración de prueba**
1. Haz la primera copia del entorno vacío/configurado siguiendo tu procedimiento.
2. Restaura la copia en un espacio de prueba y comprueba que abre y contiene lo esperado.
3. Registra fecha, tamaño, ubicación y resultado de la restauración.

- **Entregable comprobable:** tabla de cuentas/roles verificada + registro de copia restaurada con éxito, en `03-implantacion/`.
- **Rúbrica /10:** entorno configurado según diseño 3 · permisos mínimos comprobados por rol 3 · restauración probada y registrada 2 · sin claves expuestas 2.
- **Refuerzo:** sigue la lista de comprobación guiada de EUSKAL DENDA paso a paso.
- **Ampliación:** automatiza o programa la copia y documenta la alerta si falla.
- **Referencia del libro:** Módulo 6, apartado 5 (Implantación por fases); complementa E6.06.

---

## Sesión 68 (Módulo 6 · Sesión 10). Implantación fase 2: datos finales, calidad y congelación v1

- **Objetivo:** dejar el conjunto de datos del proyecto limpio, validado y congelado en una versión v1 reproducible.
- **Materiales:** diccionario de datos (sesión 64), datos anonimizados o ficticios de EUSKAL DENDA, hoja de cálculo.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.10.1. Limpieza con reglas escritas**
1. Aplica las reglas de calidad del diccionario: formatos, obligatorios, duplicados, valores imposibles.
2. Registra cada corrección: qué había, qué queda y por qué; nada se borra sin anotar.
3. Verifica que no queda ningún dato personal real identificable.

**P6.10.2. Validación automática**
1. Crea comprobaciones (conteos, sumas de control, rangos, códigos únicos C001…).
2. Ejecútalas y corrige hasta que todas pasen o queden excepciones justificadas.
3. Guarda el informe de validación con fecha.

**P6.10.3. Congelación v1**
1. Exporta el conjunto validado en formato abierto y nómbralo con versión y fecha.
2. Haz copia de la v1 y anota su huella o tamaño para detectar cambios.
3. Escribe qué cambios exigirían una v2 y quién los aprueba.

- **Entregable comprobable:** datos v1 congelados en formato abierto + registro de limpieza + informe de validación, en `03-implantacion/`.
- **Rúbrica /10:** limpieza trazable 3 · validaciones superadas 3 · anonimización verificada 2 · congelación y control de cambios 2.
- **Refuerzo:** limpia la tabla de EUSKAL DENDA con las reglas ya escritas en la plantilla.
- **Ampliación:** añade una tabla de calidad con porcentaje de campos completos por conjunto.
- **Referencia del libro:** Módulo 6, apartado 5; complementa E6.07.

---

## Sesión 69 (Módulo 6 · Sesión 11). Implantación fase 3: documentos y flujos administrativos

- **Objetivo:** construir las plantillas y el flujo administrativo del proyecto (pedidos, presupuestos, respuestas tipo…) con revisión humana.
- **Materiales:** flujos H3, datos v1, procesador de textos/hoja de cálculo, herramienta elegida.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.11.1. Plantillas con campos controlados**
1. Crea las plantillas del alcance con campos variables marcados y textos fijos revisados.
2. Incluye en cada plantilla quién la revisa antes de enviarla y qué datos no debe contener.
3. Genera un ejemplo completo con datos ficticios y revísalo como si fueras el cliente.

**P6.11.2. Flujo administrativo de principio a fin**
1. Ejecuta el flujo completo con un caso ficticio: entrada → documento → revisión → envío simulado → archivo.
2. Mide el tiempo y compáralo con la línea base de la sesión 60.
3. Registra fricciones y corrige la plantilla o el flujo.

**P6.11.3. Registro y archivo**
1. Define la nomenclatura de archivos y dónde se archiva cada documento generado.
2. Crea el registro de documentos emitidos (fecha, tipo, código de cliente seudonimizado, revisor).
3. Comprueba que puedes localizar un documento concreto en menos de un minuto.

- **Entregable comprobable:** plantillas + ejemplo generado y revisado + registro de documentos funcionando, en `03-implantacion/`.
- **Rúbrica /10:** plantillas correctas y seguras 3 · flujo ejecutado y medido 3 · revisión humana incorporada 2 · archivo localizable 2.
- **Refuerzo:** completa la plantilla de presupuesto de EUSKAL DENDA con los campos guiados.
- **Ampliación:** automatiza la generación desde la hoja de datos y documenta el paso manual que permanece.
- **Referencia del libro:** Módulo 6, apartado 5; complementa E6.08.

---

## Sesión 70 (Módulo 6 · Sesión 12). Implantación fase 4: campaña y panel de indicadores

- **Objetivo:** preparar una campaña (borrador, sin envío a personas reales sin consentimiento) y el panel que medirá el proyecto.
- **Materiales:** objetivos H1, datos v1 agregados, herramienta de diseño/contenido, hoja de cálculo o panel de la herramienta elegida.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.12.1. Campaña en borrador**
1. Define público agregado (sin listas de personas reales), mensaje, canal y llamada a la acción.
2. Genera las piezas con ayuda de IA si el caso está aceptado; revisa textos, precios y afirmaciones: nada inventado.
3. Deja la campaña en borrador y escribe qué consentimientos harían falta para enviarla de verdad.

**P6.12.2. Panel de indicadores**
1. Crea el panel con los indicadores de tus objetivos: definición, fuente, frecuencia y meta.
2. Carga la línea base de la sesión 60 y deja preparada la columna de resultados.
3. Comprueba que el panel se actualiza con datos ficticios sin tocar fórmulas.

**P6.12.3. Revisión de afirmaciones**
1. Lista cada afirmación de la campaña y su fuente comprobable.
2. Retira o corrige lo que no puedas demostrar (descuentos, plazos, «el mejor…»).
3. Registra quién aprueba la campaña antes de cualquier envío.

- **Entregable comprobable:** campaña en borrador revisada + panel con línea base y metas + lista de afirmaciones verificadas, en `03-implantacion/`.
- **Rúbrica /10:** campaña coherente con el alcance 3 · panel correcto y actualizable 3 · afirmaciones verificadas 2 · consentimiento para envío identificado 2.
- **Refuerzo:** monta el panel de EUSKAL DENDA con indicadores ya definidos.
- **Ampliación:** añade una segunda versión de la pieza (A/B) y cómo decidirías cuál funciona.
- **Referencia del libro:** Módulo 6, apartados 5 y 7; complementa E6.09.

---

## Sesión 71 (Módulo 6 · Sesión 13). Implantación fase 5: CRM y prototipo funcional (H5)

- **Objetivo:** implantar el registro de clientes/consultas (CRM o equivalente) con roles e importación controlada, y cerrar el prototipo funcional H5.
- **Materiales:** datos v1, roles (sesión 67), herramienta CRM elegida o hoja estructurada equivalente.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.13.1. Estructura y campos**
1. Crea los módulos/tablas del diseño (clientes seudonimizados, consultas, tareas…) con los campos del diccionario.
2. Configura campos obligatorios, listas de valores y vistas por rol.
3. Comprueba que no existe ningún campo de datos personales innecesario.

**P6.13.2. Importación controlada**
1. Importa los datos v1 primero en un espacio de prueba; revisa errores de correspondencia.
2. Importa en el entorno del proyecto y verifica conteos contra el informe de validación.
3. Registra la importación: fecha, archivo, registros, errores y correcciones.

**P6.13.3. Recorrido del prototipo (H5)**
1. Ejecuta el recorrido completo: alta de consulta ficticia → documento → tarea → panel actualizado.
2. Invita a un compañero a usarlo sin ayuda y anota dónde se atasca.
3. Lista los fallos encontrados: serán entrada de las sesiones de pruebas.

- **Entregable comprobable:** CRM/registro funcionando con datos v1 y roles + registro de importación + lista de fallos del recorrido H5, en `03-implantacion/`.
- **Rúbrica /10:** estructura fiel al diccionario 3 · importación verificada por conteos 3 · roles respetados en el uso 2 · recorrido H5 ejecutado y fallos listados 2.
- **Refuerzo:** importa la tabla preparada de EUSKAL DENDA siguiendo la guía de correspondencias.
- **Ampliación:** crea un informe o vista guardada que responda a una pregunta de tus objetivos.
- **Referencia del libro:** Módulo 6, apartado 5; complementa E6.10.

---

## Sesión 72 (Módulo 6 · Sesión 14). Implantación fase 6: caso de IA aceptado con criterios de aceptación

- **Objetivo:** implantar el caso de IA aprobado en el diseño, con datos permitidos, revisión humana y criterios de aceptación medibles.
- **Materiales:** casos de uso (sesión 62), criterios de aceptación H1, herramienta de IA elegida, batería de ejemplos ficticios.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.14.1. Configuración del caso de IA**
1. Escribe la instrucción/plantilla del caso: tarea, tono, formato de salida, qué debe rechazar o derivar.
2. Define los datos permitidos de entrada y comprueba que no incluye datos personales reales.
3. Guarda la instrucción versionada junto a ejemplos de entrada/salida correctos.

**P6.14.2. Batería de aceptación**
1. Prepara al menos 10 casos de prueba ficticios: normales, límite y «trampa» (dato falso, petición delicada, fuera de alcance).
2. Ejecútalos y puntúa cada salida contra los criterios de aceptación.
3. Ajusta la instrucción o el flujo y repite los casos fallados; registra cada iteración.

**P6.14.3. Revisión humana en el flujo**
1. Incorpora el paso de revisión: quién revisa, qué comprueba y cómo corrige o rechaza.
2. Crea el registro de salidas revisadas (fecha, caso, decisión, corrección).
3. Define el umbral: si la IA falla más de X, se suspende el caso y se pasa a manual.

- **Entregable comprobable:** caso de IA configurado y versionado + batería de 10 casos con resultados + registro de revisión humana, en `03-implantacion/`.
- **Rúbrica /10:** instrucción clara y segura 3 · batería ejecutada con criterios 3 · revisión humana real en el flujo 2 · umbral de suspensión definido 2.
- **Refuerzo:** ejecuta la batería preparada de EUSKAL DENDA y clasifica las salidas.
- **Ampliación:** compara dos instrucciones o dos herramientas con la misma batería y decide con datos.
- **Referencia del libro:** Módulo 6, apartados 5 y 6; complementa E6.11.

---

## Sesión 73 (Módulo 6 · Sesión 15). Implantación fase 7: atención multicanal con trazabilidad

- **Objetivo:** dejar funcionando la atención por canales (llamada, mensajería, correo, mostrador) con guiones, registro y derivación a persona.
- **Materiales:** flujos H3, CRM (sesión 71), guiones tipo, casos ficticios de consulta.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.15.1. Guiones por canal**
1. Redacta guiones breves por canal: saludo, identificación del comercio, aviso si interviene IA, cierre.
2. Incluye respuestas tipo revisadas para las 5 consultas más frecuentes del diagnóstico.
3. Escribe qué nunca se promete por estos canales (plazos, precios, datos de terceros).

**P6.15.2. Registro y trazabilidad manual**
1. Define qué se anota de cada atención: fecha, canal, código de cliente seudonimizado, tema, resolución, responsable.
2. Simula 6 atenciones ficticias (incluida una queja y una petición de datos personales) y regístralas en el CRM.
3. Comprueba que otra persona puede continuar cualquier caso solo con el registro.

**P6.15.3. Derivación y escalado**
1. Define reglas de derivación: queja, dato personal, importe, urgencia, duda de la IA.
2. Simula una derivación completa con traspaso de información mínima necesaria.
3. Mide tiempos de respuesta simulados y compáralos con la línea base.

- **Entregable comprobable:** guiones por canal + 6 atenciones ficticias registradas y trazables + reglas de derivación, en `03-implantacion/`.
- **Rúbrica /10:** guiones claros y honestos 3 · trazabilidad completa en el CRM 3 · derivación correcta en simulaciones 2 · sin datos personales reales 2.
- **Refuerzo:** registra las atenciones de EUSKAL DENDA usando la plantilla de campos guiada.
- **Ampliación:** añade un cuadro de tiempos por canal y una propuesta de mejora con coste.
- **Referencia del libro:** Módulo 6, apartado 5; complementa E6.12.

---

## Sesión 74 (Módulo 6 · Sesión 16). Pruebas funcionales y registro de defectos

- **Objetivo:** probar el proyecto completo contra requisitos y criterios de aceptación, registrando y priorizando defectos.
- **Materiales:** requisitos RF/RNF, criterios H1, prototipo H5 con IA y atención, plantilla de casos de prueba.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.16.1. Plan de pruebas**
1. Escribe casos de prueba numerados ligados a cada requisito y criterio de aceptación.
2. Incluye casos negativos: datos vacíos, formatos erróneos, usuario sin permiso, sin conexión.
3. Define resultado esperado antes de ejecutar cada caso.

**P6.16.2. Ejecución y defectos**
1. Ejecuta la batería completa con datos ficticios y anota pasa/no pasa con evidencia.
2. Registra cada defecto: descripción, pasos para reproducirlo, gravedad y responsable.
3. Prioriza: bloqueantes primero; lo cosmético puede esperar y se anota como deuda.

**P6.16.3. Prueba de usuario realista**
1. Un compañero ejecuta 3 tareas típicas sin tu ayuda mientras observas en silencio.
2. Anota atascos, errores y preguntas; no expliques durante la prueba.
3. Convierte cada atasco en defecto o mejora de documentación.

- **Entregable comprobable:** plan de pruebas ejecutado con evidencias + registro de defectos priorizado, en `04-pruebas/`.
- **Rúbrica /10:** cobertura de requisitos y criterios 3 · ejecución con evidencias 3 · defectos reproducibles y priorizados 2 · prueba de usuario realizada 2.
- **Refuerzo:** ejecuta la batería preparada de EUSKAL DENDA y completa la columna de resultados.
- **Ampliación:** automatiza una comprobación repetible (fórmula, consulta o script sencillo) y documenta su uso.
- **Referencia del libro:** Módulo 6, apartado 6 (Pruebas y corrección de errores); complementa E6.13.

---

## Sesión 75 (Módulo 6 · Sesión 17). Corrección, seguridad/privacidad y versión candidata (H6)

- **Objetivo:** corregir los defectos bloqueantes, pasar las pruebas de datos/seguridad y congelar la versión candidata H6.
- **Materiales:** registro de defectos (sesión 74), roles y copias (sesión 67), diccionario de datos.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.17.1. Corrección y regresión**
1. Corrige los defectos bloqueantes y graves en orden de prioridad.
2. Repite los casos fallados y una muestra de los que pasaban (regresión).
3. Actualiza el registro: defecto, corrección, versión y resultado de la repetición.

**P6.17.2. Pruebas de seguridad y privacidad**
1. Comprueba accesos por rol, sesiones abiertas, enlaces compartidos y exportaciones.
2. Busca datos personales reales en todo el proyecto: debe dar cero; si aparece alguno, elimínalo y registra la incidencia.
3. Prueba la restauración de la copia más reciente y el paso a alternativa manual.

**P6.17.3. Versión candidata (H6)**
1. Congela la versión: exporta datos y configuración, anota versión y fecha.
2. Lista defectos conocidos no bloqueantes y su plan (corregir, asumir, retirar función).
3. Decide con criterios H1: ¿se acepta el proyecto? Registra la decisión y sus condiciones.

- **Entregable comprobable:** defectos corregidos con regresión + informe de seguridad/privacidad + versión candidata H6 con decisión de aceptación, en `04-pruebas/`.
- **Rúbrica /10:** correcciones verificadas por regresión 3 · seguridad/privacidad comprobadas 3 · restauración y modo manual probados 2 · decisión H6 razonada con criterios 2.
- **Refuerzo:** sigue la lista de comprobación de seguridad de EUSKAL DENDA con el profesor.
- **Ampliación:** simula una incidencia (borrado accidental) y documenta la recuperación paso a paso.
- **Referencia del libro:** Módulo 6, apartado 6; complementa E6.13 y E6.15.

---

## Sesión 76 (Módulo 6 · Sesión 18). Indicadores: medición contra la línea base

- **Objetivo:** medir los resultados del proyecto contra la línea base, interpretar con honestidad y decidir ajustes.
- **Materiales:** panel (sesión 70), línea base (sesión 60), registros de pruebas y atenciones simuladas.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.18.1. Medición**
1. Calcula cada indicador con el mismo método usado para la línea base; si el método cambió, dilo y recalcula.
2. Rellena el panel: antes, meta, resultado, diferencia.
3. En la vía EUSKAL DENDA, etiqueta todos los resultados como simulados/ficticios.

**P6.18.2. Interpretación honesta**
1. Para cada indicador: ¿se alcanzó la meta? ¿qué parte se debe al proyecto y qué a otros factores?
2. Identifica un indicador que no mejoró y explica causas con evidencia, sin maquillar.
3. Revisa si algún indicador incentiva conductas malas (responder rápido pero mal) y propón corrección.

**P6.18.3. Ajustes y siguientes pasos**
1. Decide 3 ajustes concretos ordenados por impacto/esfuerzo.
2. Estima coste y responsable de cada ajuste.
3. Actualiza el registro de riesgos con lo aprendido en la medición.

- **Entregable comprobable:** panel completo antes/meta/resultado + interpretación escrita con límites + 3 ajustes priorizados, en `04-pruebas/`.
- **Rúbrica /10:** medición con método comparable 3 · interpretación honesta con factores externos 3 · indicador no alcanzado analizado 2 · ajustes viables y priorizados 2.
- **Refuerzo:** completa el panel de EUSKAL DENDA con los resultados simulados dados.
- **Ampliación:** añade un gráfico antes/después y una nota de qué medirías con más tiempo.
- **Referencia del libro:** Módulo 6, apartado 7 (Evaluación mediante indicadores); complementa E6.09 y E6.14.

---

## Sesión 77 (Módulo 6 · Sesión 19). Documentación técnica y de uso (H7)

- **Objetivo:** entregar la documentación que permite a otra persona usar, mantener y recuperar el proyecto sin ti.
- **Materiales:** diseño H3, registros de implantación y pruebas, plantilla de manual de uso.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.19.1. Manual de uso**
1. Escribe las tareas frecuentes paso a paso con capturas o ejemplos ficticios.
2. Incluye qué hacer ante los 5 errores más probables y cuándo derivar a persona.
3. Un compañero sigue el manual sin tu ayuda: corrige donde se atasque.

**P6.19.2. Documentación técnica**
1. Resume arquitectura, herramientas y versiones, roles, copias y cómo restaurar.
2. Documenta la instrucción de IA vigente, sus datos permitidos y su umbral de suspensión.
3. Lista cuentas y accesos (sin contraseñas), costes de renovación y plan de salida.

**P6.19.3. Plan de continuidad**
1. Define mantenimiento: copias, revisión de permisos, actualización de plantillas, revisión de indicadores.
2. Escribe qué pasa si la herramienta sube de precio, cierra o la persona clave falta.
3. Fija fecha de revisión del proyecto tras el curso y responsable.

- **Entregable comprobable:** manual de uso probado por un compañero + documentación técnica + plan de continuidad H7, en `05-documentacion/`.
- **Rúbrica /10:** manual usable sin ayuda 3 · documentación técnica completa 3 · continuidad y plan de salida claros 2 · sin claves ni datos reales en los documentos 2.
- **Refuerzo:** completa los huecos del manual de EUSKAL DENDA con tus pantallas.
- **Ampliación:** graba un vídeo breve de uso con datos ficticios y enlázalo desde el manual.
- **Referencia del libro:** Módulo 6, apartado 8 (Documentación técnica y de uso); complementa E6.14.

---

## Sesión 78 (Módulo 6 · Sesión 20). Presentación y ensayo de la defensa

- **Objetivo:** preparar la presentación y la demostración del proyecto, adaptadas al tiempo de defensa que asigne el centro.
- **Materiales:** entregables H1–H7, panel de indicadores, herramienta de presentaciones, temporizador.
- **Tiempos:** arranque 15 · práctica guiada 90 · descanso 30 · práctica autónoma 105 · puesta en común 40 · cierre 20 = **300 min**.

### Ejercicios

**P6.20.1. Guion de defensa**
1. Ordena el relato: necesidad, alcance, herramientas y por qué, datos y protección, pruebas y fallos, indicadores, límites y continuidad.
2. Prepara una versión que quepa en el tiempo que el centro asigne y una versión reducida por si se acorta.
3. Marca qué afirmación de cada diapositiva tiene evidencia en tus entregables.

**P6.20.2. Demostración con respaldo**
1. Prepara la demo en vivo con datos ficticios o anonimizados, nunca datos reales de clientes.
2. Graba o captura la demo como respaldo por si falla la conexión o la herramienta.
3. Ensaya el paso a respaldo sin detener la presentación.

**P6.20.3. Ensayo y preguntas difíciles**
1. Ensaya con temporizador ante un compañero que haga de tribunal.
2. Responde preguntas incómodas: ¿por qué no otra herramienta?, ¿qué falló?, ¿qué datos usa la IA?, ¿qué queda sin hacer?
3. Ajusta guion y diapositivas con el feedback; registra los cambios.

- **Entregable comprobable:** presentación final + guion con tiempos + demo de respaldo + lista de preguntas preparadas, en `06-defensa/`.
- **Rúbrica /10:** relato completo y con evidencias 3 · demo funcional con respaldo 3 · ensayo cronometrado y ajustes 2 · respuestas a preguntas difíciles preparadas 2.
- **Refuerzo:** usa la plantilla de presentación de EUSKAL DENDA y rellena cada diapositiva con tu evidencia.
- **Ampliación:** prepara un anexo con defectos conocidos y deuda técnica para preguntas del tribunal.
- **Referencia del libro:** Módulo 6, apartado 9 (Presentación y defensa); complementa E6.13.

---

## Sesión 79 (Módulo 6 · Sesión 21). Defensas I: presentación, demo y preguntas

- **Objetivo:** defender el proyecto ante el grupo/tribunal en el tiempo asignado por el centro y recoger feedback estructurado.
- **Materiales:** presentación y respaldo (sesión 78), carpeta del proyecto completa, hoja de feedback entre iguales.
- **Tiempos (adaptados a defensas, suma 300):** arranque y orden de defensas 15 · defensas bloque 1 (presentación + demo + preguntas) 90 · descanso 30 · defensas bloque 2 (presentación + demo + preguntas) 105 · puesta en común y feedback 40 · cierre 20 = **300 min**. El número de defensas por bloque y la duración de cada defensa los fija el centro según el tamaño del grupo.

### Ejercicios

**P6.21.1. Defensa del proyecto**
1. Presenta necesidad, alcance, decisiones, protección de datos, pruebas, indicadores y límites.
2. Ejecuta la demo con datos ficticios/anonimizados o el respaldo si algo falla.
3. Responde a las preguntas sin inventar: si no lo sabes, dilo y anota cómo lo comprobarías.

**P6.21.2. Feedback entre iguales**
1. Para cada defensa ajena, anota una fortaleza con evidencia y una mejora concreta.
2. Formula una pregunta sobre datos, riesgos o indicadores.
3. Entrega el feedback por escrito al compañero defendido.

**P6.21.3. Registro de observaciones**
1. Recoge las observaciones del tribunal y del grupo sobre tu proyecto.
2. Clasifícalas: corregir ya, anotar como deuda, o descartar con motivo.
3. Actualiza el plan de continuidad con lo aceptado.

- **Entregable comprobable:** defensa realizada + feedback escrito a compañeros + registro de observaciones clasificadas, en `06-defensa/`.
- **Rúbrica /10:** defensa clara y en tiempo 3 · demo y evidencias convincentes 3 · respuestas honestas a preguntas 2 · feedback útil a compañeros 2.
- **Refuerzo:** defiende con el guion impreso y la demo grabada como apoyo principal.
- **Ampliación:** responde además a una pregunta extra sobre plan de salida o costes de continuidad.
- **Referencia del libro:** Módulo 6, apartado 9; complementa E6.13.

---

## Sesión 80 (Módulo 6 · Sesión 22). Defensas II, entrega final y cierre del curso

- **Objetivo:** completar las defensas restantes, entregar el paquete final del proyecto y cerrar con autoevaluación y plan de continuidad.
- **Materiales:** carpeta `proyecto-final/` completa, acta de entrega, autoevaluación del libro.
- **Tiempos (adaptados a defensas y cierre, suma 300):** arranque y orden 15 · defensas restantes (presentación + demo + preguntas) 90 · descanso 30 · entrega final y revisión de carpetas 105 · puesta en común y cierre del curso 40 · autoevaluación y despedida 20 = **300 min**. Si todas las defensas terminaron en la sesión 79, los bloques de defensa se dedican a mejoras finales y revisión cruzada de entregas, manteniendo la suma.

### Ejercicios

**P6.22.1. Defensas restantes o revisión cruzada**
1. Defiende tu proyecto si te tocaba en esta sesión, con el mismo formato de la sesión 79.
2. Si ya defendiste, revisa la carpeta de un compañero con la lista de comprobación de entrega.
3. Registra observaciones y entrégalas por escrito.

**P6.22.2. Paquete final y acta de entrega**
1. Comprueba que la carpeta contiene H0–H8: alcance, diseño, implantación, pruebas, indicadores, documentación y defensa.
2. Verifica una última vez: sin datos personales reales, sin contraseñas, caso EUSKAL DENDA etiquetado como ficticio si aplica.
3. Firma el acta de entrega con índice de contenidos y versión final.

**P6.22.3. Autoevaluación y continuidad**
1. Completa la autoevaluación del módulo y compárala con tus objetivos de la sesión 59.
2. Escribe tu plan personal de continuidad: qué pondrás en marcha, qué aprenderás después y en qué plazo.
3. Deja programada la primera revisión de indicadores de tu proyecto.

- **Entregable comprobable:** paquete final completo con acta de entrega firmada + autoevaluación + plan de continuidad personal, en `06-defensa/`.
- **Rúbrica /10:** paquete completo H0–H8 3 · entrega limpia de datos reales y claves 3 · defensa o revisión cruzada realizada 2 · autoevaluación y continuidad realistas 2.
- **Refuerzo:** usa la lista de comprobación de entrega guiada y pide revisión al profesor antes de firmar.
- **Ampliación:** prepara una versión pública anonimizada del proyecto (portfolio) sin datos del comercio.
- **Referencia del libro:** Módulo 6, apartados 8 y 9; complementa E6.14.

---

## ✅ Comprobación del módulo

- Sesiones: 22 (globales 59–80) × 5 h = **110 horas**.
- Cada sesión suma 300 minutos con 30 de descanso (15 + 90 + 30 + 105 + 40 + 20; defensas adaptadas con la misma suma).
- Ejercicios prácticos: **66** (P6.1.1–P6.22.3, tres por sesión), complementarios a E6.01–E6.15 del libro, sin duplicarlos.
- Hitos acumulativos H0–H8 con entregable comprobable y rúbrica /10 en cada sesión.
