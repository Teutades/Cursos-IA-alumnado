# Módulo 4 · Ejercicios prácticos complementarios
## Herramientas IA en las actividades del negocio / CRM SuiteCRM — 85 h
> Material complementario del curso «Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad» (Bizkaia/CECOBI). Complementa los ejercicios E4.01–E4.15 del libro del alumnado sin duplicarlos literalmente: aquí cada sesión se trabaja con ejercicios nuevos P4.x.y.
**Sesiones:** 17 sesiones de 5 h (85 h), sesiones globales 33–49 del curso y sesiones 1–17 del módulo.
### Normas de práctica (todas las sesiones)
- **Solo entorno de práctica** aislado, nunca producción ni un servidor público.
- **Datos ficticios de EUSKAL DENDA**, siempre etiquetados como [FICTICIO]; ningún dato real de clientes, alumnado o comercio.
- **Sin credenciales reales**: se usan marcadores como `<SECRETO_TEMPORAL_DEL_CENTRO>` y secretos temporales gestionados por el centro, que nunca se escriben en entregables, apuntes ni capturas.
- **Privilegios mínimos**: cada usuario y rol accede solo a lo que necesita; nada de administrador compartido ni permisos totales «para que funcione».
- **IA con límites**: no se afirma que SuiteCRM incluya funciones de IA nativas ni integraciones concretas sin verificarlas en la documentación de la versión exacta; en el aula el flujo asistido es manual y revisado por una persona.
- Sin grabaciones de llamadas reales y sin envíos a clientes reales.
### Mapa de sesiones
| Sesión global | Sesión del módulo | Título | Ejercicios |
|---:|---:|---|---|
| 33 | 1 | Procesos y CRM antes de la herramienta | P4.1.1, P4.1.2, P4.1.3, P4.1.4 |
| 34 | 2 | CRM inteligente y análisis predictivo con límites | P4.2.1, P4.2.2, P4.2.3, P4.2.4 |
| 35 | 3 | Inventario y análisis comercial | P4.3.1, P4.3.2, P4.3.3, P4.3.4 |
| 36 | 4 | Arquitectura que hay que entender antes de instalar | P4.4.1, P4.4.2, P4.4.3, P4.4.4 |
| 37 | 5 | Versión y entorno elegido para el curso | P4.5.1, P4.5.2, P4.5.3, P4.5.4 |
| 38 | 6 | Descarga y verificación del paquete | P4.6.1, P4.6.2, P4.6.3, P4.6.4 |
| 39 | 7 | Servidor web, módulos PHP y DocumentRoot | P4.7.1, P4.7.2, P4.7.3, P4.7.4 |
| 40 | 8 | Base de datos, usuario y privilegios mínimos de práctica | P4.8.1, P4.8.2, P4.8.3, P4.8.4 |
| 41 | 9 | Archivos, permisos y asistente web | P4.9.1, P4.9.2, P4.9.3, P4.9.4 |
| 42 | 10 | Comprobaciones posteriores y procesos en segundo plano | P4.10.1, P4.10.2, P4.10.3, P4.10.4 |
| 43 | 11 | Configuración básica I: usuarios, roles, equipos, módulos y campos | P4.11.1, P4.11.2, P4.11.3, P4.11.4 |
| 44 | 12 | Configuración básica II: importación, duplicados, filtros, informes y flujos | P4.12.1, P4.12.2, P4.12.3, P4.12.4 |
| 45 | 13 | IA en SuiteCRM sin afirmar integraciones inexistentes | P4.13.1, P4.13.2, P4.13.3, P4.13.4 |
| 46 | 14 | Llamadas y WhatsApp con IA: atención trazable | P4.14.1, P4.14.2, P4.14.3, P4.14.4 |
| 47 | 15 | Copias y restauración | P4.15.1, P4.15.2, P4.15.3, P4.15.4 |
| 48 | 16 | Operación integradora del negocio con CRM e IA limitada | P4.16.1, P4.16.2, P4.16.3, P4.16.4 |
| 49 | 17 | Cierre: evaluación práctica y transferencia prudente | P4.17.1, P4.17.2, P4.17.3, P4.17.4 |

**Total de ejercicios complementarios del módulo: 68** (P4.1.1–P4.17.4).

---

## Sesión global 33 · Sesión 1 del módulo 4 — Procesos y CRM antes de la herramienta
- **Objetivo:** Diseñar el proceso comercial y de atención de EUSKAL DENDA [FICTICIO] antes de tocar SuiteCRM, con estados, evidencias y responsables.
- **Materiales:** Libro del alumnado; plantilla de proceso; tarjetas de situaciones ficticias etiquetadas [FICTICIO]; hoja de cálculo o papel.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §1 «Procesos y CRM antes de la herramienta», p. 101. Complementa E4.01 y E4.02 sin reproducirlos.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.1.1 y P4.1.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.1.3 y P4.1.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.1.1. Mapa captación–posventa
1. Dibuja captación, seguimiento, propuesta, reserva/compra y posventa para EUSKAL DENDA [FICTICIO].
2. Indica entrada y salida de cada fase.
3. Marca dónde interviene una persona y dónde solo se registra información.

#### P4.1.2. Estados con evidencia
1. Para cada etapa escribe estado, evidencia que lo acredita y responsable.
2. Añade la siguiente acción y su plazo ficticio.
3. Señala qué ocurre si falta la evidencia.

#### P4.1.3. Clasificar registros en módulos
1. Clasifica 8 tarjetas ficticias en contacto, cuenta, oportunidad, tarea, llamada, reunión, nota/documento o campaña.
2. Justifica cada elección con el dato mínimo.
3. Relaciona al menos tres registros entre sí.

#### P4.1.4. Minimizar datos del proceso
1. Revisa tu mapa y tacha datos innecesarios para la finalidad.
2. Sustituye identificadores por códigos ficticios tipo CLI-FIC-01.
3. Anota qué dato no recogerías y por qué.

### Entregable comprobable

Mapa de proceso de una página + tabla de estados/evidencias/responsables, con todos los datos marcados [FICTICIO].

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Proceso completo y ordenado | 3 |
| Estados con evidencia comprobable | 3 |
| Responsables y siguiente acción | 2 |
| Datos mínimos y etiquetado ficticio | 2 |
| **Total** | **10** |

- **Refuerzo:** Rehacer el mapa con solo tres etapas y una evidencia por etapa.
- **Ampliación:** Añadir el proceso de incidencias y posventa con tiempos objetivo ficticios.

---

## Sesión global 34 · Sesión 2 del módulo 4 — CRM inteligente y análisis predictivo con límites
- **Objetivo:** Evaluar qué puede aportar la IA a un CRM y qué no debe decidir, con criterios de aceptación y revisión humana.
- **Materiales:** Libro del alumnado; fichas de casos ficticios; plantilla de criterios de aceptación.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §2 «CRM inteligente y análisis predictivo con límites», p. 102. Complementa E4.03 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.2.1 y P4.2.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.2.3 y P4.2.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.2.1. Semáforo de casos de uso
1. Clasifica en permitido / condicionado / no permitido: resumir una nota ficticia, clasificar una incidencia, fijar un precio, denegar una devolución, proponer un borrador, excluir clientes.
2. Justifica cada color por impacto y reversibilidad.
3. Indica quién revisa los condicionados.

#### P4.2.2. Auditar una predicción
1. Lee una predicción ficticia de compra con su historial inventado.
2. Lista datos usados, datos que faltan y posibles sesgos.
3. Escribe qué decisión NO tomarías solo con esa salida.

#### P4.2.3. Priorizar sin excluir
1. Diseña una regla de ordenación de tareas ficticias por fecha y compromiso previo.
2. Añade revisión humana diaria de la lista.
3. Garantiza que ningún caso desaparece de la cola.

#### P4.2.4. Criterios de aceptación
1. Define 5 criterios para aceptar un resumen asistido (hechos, fechas, tono, datos no inventados, siguiente acción).
2. Aplícalos a un resumen ficticio con dos errores plantados.
3. Decide aceptar, corregir o rechazar y regístralo.

### Entregable comprobable

Ficha de casos clasificados + criterios de aceptación firmados por la persona revisora ficticia.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Clasificación de casos razonada | 3 |
| Límites y riesgos identificados | 3 |
| Criterios de aceptación comprobables | 2 |
| Revisión humana definida | 2 |
| **Total** | **10** |

- **Refuerzo:** Clasificar solo 4 casos usando la pregunta «¿qué pasa si la IA se equivoca?».
- **Ampliación:** Diseñar una prueba con casos límite y medir errores antes de usar el caso.

---

## Sesión global 35 · Sesión 3 del módulo 4 — Inventario y análisis comercial
- **Objetivo:** Analizar stock, rotación y ventas ficticias distinguiendo reglas automáticas de IA y evitando conclusiones sin periodo ni contexto.
- **Materiales:** Hoja de cálculo; tabla ficticia de productos [FICTICIO] con altas, bajas, stock y mínimo; calculadora.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §3 «Inventario y análisis comercial», p. 102, y Figura 4.8, p. 110. Complementa E4.04 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.3.1 y P4.3.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.3.3 y P4.3.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.3.1. Rotación con periodo
1. Con la tabla ficticia calcula salidas, stock medio y rotación de 6 productos en un mes ficticio.
2. Deja las fórmulas visibles.
3. Ordena de mayor a menor rotación.

#### P4.3.2. Alerta por regla, no IA
1. Define alerta cuando stock ≤ mínimo ficticio.
2. Simula tres movimientos y comprueba cuándo salta.
3. Escribe por qué es una regla y no IA.

#### P4.3.3. Ventas agregadas
1. Agrupa ventas ficticias por producto, canal y temporada usando códigos, sin nombres.
2. Detecta el canal con más unidades y el producto estacional.
3. Anota dos explicaciones alternativas antes de concluir.

#### P4.3.4. Plan de reposición prudente
1. Propón reposición para productos bajo mínimo con cantidades ficticias.
2. Incluye plazo, proveedor ficticio y revisión humana.
3. Marca qué pasaría si la demanda cambia.

### Entregable comprobable

Libro de cálculo con rotación, alertas y análisis agregado, con periodo y fórmulas visibles.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Cálculos correctos y trazables | 3 |
| Alertas por regla bien definidas | 2 |
| Análisis agregado sin identificar personas | 3 |
| Conclusiones con límites | 2 |
| **Total** | **10** |

- **Refuerzo:** Calcular la rotación de 3 productos guiado paso a paso.
- **Ampliación:** Comparar dos periodos ficticios y explicar por qué no basta un solo mes.

---

## Sesión global 36 · Sesión 4 del módulo 4 — Arquitectura que hay que entender antes de instalar
- **Objetivo:** Explicar los componentes del entorno SuiteCRM y separar entorno de práctica, pruebas y producción.
- **Materiales:** Libro del alumnado; plantilla de diagrama; fichas de componentes.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §4 «Arquitectura que hay que entender antes de instalar», p. 102, y Figura 4.2, p. 107. Complementa E4.05 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.4.1 y P4.4.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.4.3 y P4.4.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.4.1. Diagrama de componentes
1. Dibuja navegador, servidor web, PHP, SuiteCRM, base de datos y copias.
2. Flechas con qué viaja en cada sentido.
3. Marca el directorio public como única zona web.

#### P4.4.2. Práctica, pruebas, producción
1. Completa tabla con finalidad, datos permitidos, acceso y copias de cada entorno.
2. Sitúa el aula en práctica.
3. Escribe qué revisión extra exige producción.

#### P4.4.3. Riesgos y controles
1. Lista 5 riesgos (exposición de archivos, credenciales compartidas, permisos amplios, sin copia, datos reales).
2. Asigna un control a cada uno.
3. Prioriza por impacto.

#### P4.4.4. Dominio, hosting y TLS: decidir
1. Compara acceso local del aula frente a dominio público ficticio.
2. Indica cuándo hace falta certificado SSL/TLS.
3. Decide y justifica para el curso.

### Entregable comprobable

Diagrama de arquitectura comentado + tabla práctica/pruebas/producción.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Componentes y flujos correctos | 3 |
| Separación de entornos | 3 |
| Riesgos y controles | 2 |
| Claridad del diagrama | 2 |
| **Total** | **10** |

- **Refuerzo:** Etiquetar un diagrama dado en lugar de dibujarlo desde cero.
- **Ampliación:** Añadir flujo de copia de seguridad y de procesos en segundo plano.

---

## Sesión global 37 · Sesión 5 del módulo 4 — Versión y entorno elegido para el curso
- **Objetivo:** Verificar la compatibilidad oficial del entorno documentado y registrar la elección sin dar por vigente lo no comprobado.
- **Materiales:** Libro del alumnado; acceso de solo lectura a la documentación oficial indicada por el profesorado; plantilla de ficha de entorno.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §5 «Versión y entorno elegido para el curso», p. 103. Complementa E4.06 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.5.1 y P4.5.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.5.3 y P4.5.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.5.1. Contrastar la matriz
1. Localiza en la documentación oficial la compatibilidad de SuiteCRM 8.10.2.
2. Comprueba Ubuntu 24.04 LTS, Apache 2.4, PHP 8.3 y MariaDB 10.11.
3. Anota fuente y fecha de consulta.

#### P4.5.2. Ficha del entorno del aula
1. Rellena componente, versión elegida, fundamento y quién lo mantiene.
2. Indica que el paquete precompilado no requiere Node, Angular CLI ni Yarn.
3. Marca el entorno como práctica.

#### P4.5.3. Cazar incompatibilidades
1. Revisa tres propuestas ficticias de entorno con una incompatibilidad cada una.
2. Señala el componente en conflicto.
3. Propón la corrección dentro de la matriz.

#### P4.5.4. Vigencia y revisión
1. Escribe qué comprobarías antes de repetir el curso.
2. Incluye versiones soportadas y cambios de procedimiento.
3. Deja constancia de que la elección vale para esta edición.

### Entregable comprobable

Ficha de entorno verificada con fecha de consulta y fuente oficial por componente.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Compatibilidad contrastada | 3 |
| Ficha completa con fuentes | 3 |
| Incompatibilidades detectadas | 2 |
| Fecha y vigencia tratadas con cautela | 2 |
| **Total** | **10** |

- **Refuerzo:** Verificar solo PHP y base de datos contra la matriz.
- **Ampliación:** Redactar el procedimiento de revisión antes de una nueva edición del curso.

---

## Sesión global 38 · Sesión 6 del módulo 4 — Descarga y verificación del paquete
- **Objetivo:** Descargar el paquete oficial en el entorno de práctica y verificar procedencia e integridad sin inventar referencias.
- **Materiales:** Entorno de práctica; navegador; herramienta de suma de comprobación del sistema; registro de descarga.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §6 «Descarga y verificación del paquete», p. 103. Complementa E4.06 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.6.1 y P4.6.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.6.3 y P4.6.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.6.1. Procedencia oficial
1. Abre https://suitecrm.com/releases y localiza SuiteCRM 8.10.2.
2. Registra versión y fecha de publicación según la página.
3. Descarta repositorios de terceros y anota por qué.

#### P4.6.2. Registro de descarga
1. Anota nombre de archivo, procedencia, fecha de descarga y destino en práctica.
2. Etiqueta el registro como entorno de práctica.
3. Guarda el registro junto a la ficha de entorno.

#### P4.6.3. Suma de comprobación
1. Calcula la suma del archivo con la herramienta del sistema.
2. Archívala en el registro.
3. Si la publicación ofrece referencia, contrástala; si no, escribe «sin referencia publicada comprobada».

#### P4.6.4. Integridad y custodia
1. Comprueba que el ZIP se abre y lista su contenido sin extraer aún.
2. Verifica que el directorio de instalación de práctica está vacío.
3. Copia el original a la carpeta de solo lectura indicada.

### Entregable comprobable

Registro de descarga completo + suma de comprobación local archivada.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Procedencia oficial | 3 |
| Registro completo | 2 |
| Verificación de integridad | 3 |
| Custodia del paquete original | 2 |
| **Total** | **10** |

- **Refuerzo:** Completar el registro con el paquete ya descargado por el profesorado.
- **Ampliación:** Comparar qué harías si la suma no coincide con una referencia oficial publicada.

---

## Sesión global 39 · Sesión 7 del módulo 4 — Servidor web, módulos PHP y DocumentRoot
- **Objetivo:** Comprobar Apache, módulos PHP y DocumentRoot apuntando a public en el entorno de práctica.
- **Materiales:** Entorno de práctica con Apache 2.4 y PHP 8.3; herramienta de información de PHP; configuración del vhost del aula.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §7 «Servidor web, módulos PHP y DocumentRoot», pp. 103-104. Complementa E4.08 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.7.1 y P4.7.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.7.3 y P4.7.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.7.1. Inventario de módulos PHP
1. Comprueba cli, curl, common, intl, json, gd, mbstring, mysqli, pdo_mysql, openssl, soap, xml y zip.
2. Marca imap y ldap como opcionales según configuración.
3. Registra ausencias sin instalar nada fuera del procedimiento del centro.

#### P4.7.2. DocumentRoot a public
1. Localiza el vhost de práctica y verifica que apunta al directorio public (ejemplo del libro: /var/www/html/suitecrm/public).
2. Comprueba AllowOverride All en el directorio público.
3. Anota la URL del aula sin credenciales.

#### P4.7.3. Reescritura de URL
1. Verifica que el módulo de reescritura de Apache está habilitado.
2. Prueba una ruta interna ficticia de la aplicación.
3. Registra resultado y, si falla, el síntoma exacto.

#### P4.7.4. Qué quedaría expuesto
1. Con un esquema ficticio, lista qué se vería si el DocumentRoot fuera la raíz.
2. Clasifica por gravedad.
3. Escribe la corrección y cómo se verifica.

### Entregable comprobable

Lista de comprobación del servidor firmada con evidencias (salidas recortadas sin secretos).

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Módulos PHP verificados | 3 |
| DocumentRoot seguro | 3 |
| Reescritura comprobada | 2 |
| Evidencias sin secretos | 2 |
| **Total** | **10** |

- **Refuerzo:** Verificar 5 módulos con la lista dada.
- **Ampliación:** Explicar qué expondría un DocumentRoot en la raíz de la instalación.

---

## Sesión global 40 · Sesión 8 del módulo 4 — Base de datos, usuario y privilegios mínimos de práctica
- **Objetivo:** Crear la base de práctica y su usuario con privilegios limitados a esa base y host local, sin credenciales reales.
- **Materiales:** Entorno de práctica con MariaDB 10.11; consola de base de datos del aula; marcador <SECRETO_TEMPORAL_DEL_CENTRO> gestionado por el centro.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §8 «Base de datos, usuario y privilegios mínimos de práctica», p. 104. Complementa E4.07 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.8.1 y P4.8.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.8.3 y P4.8.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.8.1. Diseñar antes de ejecutar
1. Escribe nombre de base suitecrm_formacion, usuario suitecrm_user@localhost y finalidad.
2. Justifica utf8mb4 y utf8mb4_unicode_ci según el libro.
3. Confirma que es práctica, no producción.

#### P4.8.2. Crear con privilegio mínimo
1. Ejecuta en práctica la creación usando el marcador de secreto temporal del centro, nunca una clave real ni escrita en apuntes.
2. Concede privilegios solo sobre suitecrm_formacion.*.
3. Aplica FLUSH PRIVILEGES.

#### P4.8.3. Verificar grants
1. Muestra los privilegios de suitecrm_user@localhost.
2. Comprueba que no hay permisos globales.
3. Registra la salida recortada sin secretos.

#### P4.8.4. Errores y rotación
1. Analiza tres guiones ficticios con errores (root diario, privilegio global, secreto en claro).
2. Corrige cada uno.
3. Escribe el plan de rotación/baja al final del curso.

### Entregable comprobable

Acta de creación con grants comprobados; ningún secreto escrito en el entregable.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Base y usuario correctos | 3 |
| Privilegios mínimos | 3 |
| Verificación de grants | 2 |
| Secretos no expuestos | 2 |
| **Total** | **10** |

- **Refuerzo:** Revisar un guion ya escrito y señalar dónde van base, usuario y host.
- **Ampliación:** Diseñar la rotación del secreto temporal y la baja del usuario al terminar el curso.

---

## Sesión global 41 · Sesión 9 del módulo 4 — Archivos, permisos y asistente web
- **Objetivo:** Desplegar los archivos en práctica, ajustar permisos según el usuario real del servidor web y superar el asistente de instalación.
- **Materiales:** Paquete oficial verificado; entorno de práctica; URL del instalador del aula; registro de incidencias.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §9 «Archivos, permisos y asistente web», p. 104. Complementa E4.08 y E4.15 sin reproducirlos.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.9.1 y P4.9.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.9.3 y P4.9.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.9.1. Descomprimir en práctica
1. Extrae el paquete oficial en el directorio previsto de práctica.
2. Verifica estructura y directorio public.
3. Conserva el original de solo lectura intacto.

#### P4.9.2. Permisos con criterio
1. Identifica el usuario real del servidor web.
2. Aplica las comprobaciones del libro (directorios 2755, archivos 0644, bin/console ejecutable) adaptadas a ese usuario.
3. Verifica una muestra.

#### P4.9.3. Asistente web y RECHECK
1. Abre el instalador con la URL del aula (añade /public solo si el vhost no apunta a public).
2. Corrige cada error obligatorio y pulsa RECHECK.
3. Continúa solo con requisitos obligatorios correctos.

#### P4.9.4. Administrador sin exponer secretos
1. Completa base de datos, administrador y URL sin proyectar secretos.
2. Usa credenciales temporales del centro, no personales.
3. Registra incidencias y cómo se resolvieron.

### Entregable comprobable

Instalación completada en práctica + registro de comprobaciones del asistente sin secretos.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Despliegue en destino correcto | 2 |
| Permisos ajustados al usuario real | 3 |
| Asistente superado con RECHECK | 3 |
| Registro sin secretos | 2 |
| **Total** | **10** |

- **Refuerzo:** Comprobar permisos de una carpeta de ejemplo antes del despliegue completo.
- **Ampliación:** Explicar cuándo 0664/2775 pueden ser necesarios según la guía y qué riesgo añaden.

---

## Sesión global 42 · Sesión 10 del módulo 4 — Comprobaciones posteriores y procesos en segundo plano
- **Objetivo:** Verificar acceso, registros, copia inicial y procesos schedulers/Messenger en práctica sin crear servicios permanentes no autorizados.
- **Materiales:** SuiteCRM de práctica instalado; terminal del aula; registro de comprobaciones.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §10 «Comprobaciones posteriores y procesos en segundo plano», pp. 104-105. Complementa E4.14 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.10.1 y P4.10.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.10.3 y P4.10.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.10.1. Acceso y cierre de sesión
1. Accede con el administrador de práctica y cierra sesión.
2. Comprueba que una clave errónea ficticia es rechazada.
3. Registra resultado sin anotar credenciales.

#### P4.10.2. Registros sin secretos
1. Revisa registros de instalación y errores del servidor.
2. Recorta cualquier dato sensible antes de compartir.
3. Anota un hallazgo y su acción.

#### P4.10.3. Schedulers manual
1. Ejecuta en práctica php bin/console schedulers:run con el usuario del servidor web.
2. Comprueba allowed_cron_users.
3. Explica la configuración cada minuto prevista para producción sin activarla sin autorización.

#### P4.10.4. Messenger acotado
1. Explica para qué sirve php bin/console messenger:consume internal-async --time-limit=3600 --memory-limit=256M desde SuiteCRM 8.10.
2. Comprueba el comando en práctica con límites.
3. Anota qué quedaría pendiente sin trabajador.

### Entregable comprobable

Lista de comprobación posterior completa con evidencias y pendientes explícitos.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Acceso y registros verificados | 3 |
| Schedulers comprobado | 3 |
| Messenger entendido y acotado | 2 |
| Copia inicial registrada | 2 |
| **Total** | **10** |

- **Refuerzo:** Ejecutar solo la comprobación manual de schedulers con guion dado.
- **Ampliación:** Diseñar la configuración de producción (cron + systemd/Supervisor) solo sobre papel, sin aplicarla.

---

## Sesión global 43 · Sesión 11 del módulo 4 — Configuración básica I: usuarios, roles, equipos, módulos y campos
- **Objetivo:** Configurar accesos con privilegio mínimo y módulos/campos según el proceso ficticio.
- **Materiales:** SuiteCRM de práctica; matriz de roles en blanco; proceso de la sesión 1.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §11 «Configuración básica de SuiteCRM», p. 105, y Figura 4.4, p. 108. Complementa E4.09 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.11.1 y P4.11.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.11.3 y P4.11.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.11.1. Usuarios individuales ficticios
1. Crea usuarios de práctica con nombres de rol ficticios (p. ej. atencion-fic).
2. Asigna credenciales temporales del centro sin registrarlas.
3. Desactiva un usuario de prueba y comprueba el efecto.

#### P4.11.2. Matriz de roles y equipos
1. Define atención, marketing y administración con módulos y acciones permitidas/denegadas.
2. Aplica la matriz en práctica.
3. Verifica con un usuario de cada rol.

#### P4.11.3. Módulos según el proceso
1. Activa/ordena contactos, cuentas, oportunidades, tareas, llamadas, reuniones, notas, documentos y campañas según el proceso de la sesión 1.
2. Justifica cada módulo usado.
3. Oculta lo no usado si la configuración lo permite.

#### P4.11.4. Campo personalizado con gobierno
1. Propón un campo solo si no existe uno adecuado.
2. Documenta nombre, tipo, finalidad y obligatoriedad.
3. Créalo en práctica y prueba un registro ficticio.

### Entregable comprobable

Matriz de roles aplicada + usuarios ficticios de práctica creados y verificados.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Usuarios individuales | 2 |
| Roles/equipos de mínimo privilegio | 3 |
| Módulos según proceso | 2 |
| Campo personalizado justificado | 3 |
| **Total** | **10** |

- **Refuerzo:** Completar la matriz para un solo rol (atención).
- **Ampliación:** Añadir rol de marketing con acceso solo a campañas y agregados.

---

## Sesión global 44 · Sesión 12 del módulo 4 — Configuración básica II: importación, duplicados, filtros, informes y flujos
- **Objetivo:** Importar datos ficticios con control de calidad y explotarlos con filtros, informes reconciliados y un flujo básico.
- **Materiales:** SuiteCRM de práctica; CSV ficticio etiquetado [FICTICIO] con duplicados plantados; copia previa.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §11 «Configuración básica de SuiteCRM», p. 105, y Figura 4.5, p. 108. Complementa E4.10 y E4.11 sin reproducirlos.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.12.1 y P4.12.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.12.3 y P4.12.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.12.1. Importación con muestra
1. Haz copia previa en práctica.
2. Importa una muestra del CSV ficticio revisando correspondencia de campos y formato.
3. Corrige errores y repite antes de la carga completa.

#### P4.12.2. Duplicados con trazabilidad
1. Localiza duplicados plantados.
2. Revisa relaciones antes de fusionar.
3. Registra qué se conserva y qué cambia.

#### P4.12.3. Filtro e informe reconciliados
1. Crea un filtro por etapa y responsable ficticio.
2. Genera el informe correspondiente.
3. Reconcilia el total con un recuento manual de la muestra.

#### P4.12.4. Flujo básico seguro
1. Define desencadenante, condición, acción, responsable y alternativa manual para una tarea de seguimiento ficticia.
2. Prueba con un registro ficticio.
3. Verifica que no envía nada a clientes reales.

### Entregable comprobable

Importación validada + informe reconciliado + flujo documentado.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Importación con muestra y copia | 3 |
| Duplicados tratados con registro | 2 |
| Filtro/informe reconciliado | 3 |
| Flujo con alternativa manual | 2 |
| **Total** | **10** |

- **Refuerzo:** Importar solo la muestra de 5 filas y corregir errores.
- **Ampliación:** Diseñar un segundo informe por etapa y responsable con totales cruzados.

---

## Sesión global 45 · Sesión 13 del módulo 4 — IA en SuiteCRM sin afirmar integraciones inexistentes
- **Objetivo:** Diseñar un uso asistido manual, trazable y revisado, verificando vías de integración sin atribuir funciones nativas no comprobadas.
- **Materiales:** SuiteCRM de práctica; herramienta de IA autorizada por el centro; datos ficticios etiquetados; plantilla de trazabilidad.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §12 «Incorporación de IA a SuiteCRM sin afirmar integraciones inexistentes», pp. 105-106, y Figuras 4.7 y 4.11, pp. 109 y 111. Complementa E4.12 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.13.1 y P4.13.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.13.3 y P4.13.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.13.1. Tabla de vías verificada
1. Completa funciones nativas, extensiones oficiales, terceros y desarrollo personalizado con qué verificar en cada vía.
2. Marca «no verificado» lo no comprobado.
3. Cita la guía de la versión exacta cuando exista.

#### P4.13.2. Flujo manual con datos mínimos
1. Exporta solo campos permitidos de registros ficticios.
2. Pide un resumen a la herramienta autorizada.
3. No envíes datos a ninguna API ni servicio no autorizado.

#### P4.13.3. Revisar la salida
1. Coteja hechos, fechas y siguiente acción contra el registro ficticio.
2. Aplica los criterios de la sesión 2.
3. Corrige o rechaza lo no respaldado.

#### P4.13.4. Registrar con trazabilidad
1. Guarda en SuiteCRM de práctica el resultado revisado como nota ficticia.
2. Anota herramienta, fecha, campos usados y persona revisora ficticia.
3. Deja claro que fue flujo manual, no función nativa.

### Entregable comprobable

Caso asistido completo registrado en SuiteCRM con decisión aceptar/corregir/rechazar.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Vías verificadas sin afirmaciones falsas | 3 |
| Flujo manual con datos mínimos | 3 |
| Salida revisada con criterios | 2 |
| Trazabilidad registrada | 2 |
| **Total** | **10** |

- **Refuerzo:** Completar la tabla de vías con la documentación dada.
- **Ampliación:** Redactar requisitos que debería cumplir una integración de terceros antes de contratarla.

---

## Sesión global 46 · Sesión 14 del módulo 4 — Llamadas y WhatsApp con IA: atención trazable
- **Objetivo:** Diseñar atención por llamada y WhatsApp con clasificación asistida, derivación humana y registro mínimo, sin grabaciones ni integraciones afirmadas.
- **Materiales:** Guiones ficticios; SuiteCRM de práctica; plantilla de registro de llamada/mensaje.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §13 «Llamadas y WhatsApp con IA», p. 106, y Figuras 4.9 y 4.10, pp. 110-111. Complementa E4.13 sin reproducirlo.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.14.1 y P4.14.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.14.3 y P4.14.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.14.1. Distinguir productos WhatsApp
1. Diferencia WhatsApp, WhatsApp Business y WhatsApp Business Platform/API.
2. Anota que On-Premises API dejó de estar disponible el 23/10/2025 y corresponde Cloud API según el libro.
3. Lista qué verificar antes de contratar (producto, permisos, plantillas, precios, políticas, proveedor).

#### P4.14.2. Llamada ficticia registrada
1. Representa una llamada con guion ficticio, sin grabar.
2. Registra fecha, asunto, resultado, responsable y siguiente acción en práctica.
3. Resume con ayuda asistida solo sobre notas ficticias y revisa.

#### P4.14.3. Flujo WhatsApp revisado
1. Diseña saludo, identificación de necesidad, clasificación asistida, derivación, respuesta revisada, seguimiento y cierre.
2. Redacta un borrador ficticio y revísalo.
3. Registra tarea de seguimiento en práctica.

#### P4.14.4. Derivación obligatoria
1. Lista casos que siempre pasan a persona: precios, garantías, devoluciones, reclamaciones y datos personales.
2. Escribe la frase de derivación ficticia.
3. Comprueba que el flujo no decide esos casos.

### Entregable comprobable

Dos flujos (llamada y WhatsApp) registrados en práctica con derivaciones definidas.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Productos WhatsApp distinguidos | 2 |
| Registro de llamada mínimo y sin grabación | 3 |
| Flujo WhatsApp con revisión | 3 |
| Derivación obligatoria definida | 2 |
| **Total** | **10** |

- **Refuerzo:** Registrar una llamada ficticia con la plantilla guiada.
- **Ampliación:** Diseñar mensajes de información previa para un supuesto con grabación, solo sobre papel.

---

## Sesión global 47 · Sesión 15 del módulo 4 — Copias y restauración
- **Objetivo:** Crear una copia completa de práctica y demostrar su restauración en un entorno separado con verificación de registros.
- **Materiales:** Entorno de práctica; segundo entorno separado de restauración; acta de copia/restauración.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §14 «Copias y restauración», p. 106, y Figura 4.12, p. 112.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.15.1 y P4.15.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.15.3 y P4.15.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.15.1. Inventario de la copia
1. Lista archivos de aplicación, configuración y base de datos de práctica.
2. Anota versión, fecha y responsable ficticio.
3. Excluye secretos en claro del acta.

#### P4.15.2. Crear y custodiar la copia
1. Genera la copia en práctica.
2. Guárdala con acceso controlado según el procedimiento del centro.
3. Registra ubicación y retención ficticia.

#### P4.15.3. Restaurar en entorno separado
1. Restaura en el entorno separado, nunca sobre el de trabajo.
2. Ajusta solo lo necesario para abrirlo en práctica.
3. Registra incidencias.

#### P4.15.4. Verificar y levantar acta
1. Accede a la copia restaurada y comprueba algunos registros ficticios conocidos.
2. Compara totales con el origen.
3. Firma el acta con resultado y pendientes.

### Entregable comprobable

Copia etiquetada + restauración verificada en entorno separado con acta.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Copia completa archivos+configuración+BD | 3 |
| Custodia y acceso controlado | 2 |
| Restauración en entorno separado | 3 |
| Verificación y acta | 2 |
| **Total** | **10** |

- **Refuerzo:** Restaurar con guion paso a paso del profesorado.
- **Ampliación:** Simular una copia corrupta y documentar la detección y alternativa.

---

## Sesión global 48 · Sesión 16 del módulo 4 — Operación integradora del negocio con CRM e IA limitada
- **Objetivo:** Recorrer un caso completo ficticio de oportunidad, atención e inventario auditando permisos, procesos en segundo plano y copia.
- **Materiales:** SuiteCRM de práctica configurado; caso ficticio integral etiquetado; listas de comprobación de sesiones anteriores.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §§1, 10, 11 y 14, pp. 101 y 104-106. Complementa E4.12 y E4.14 sin reproducirlos.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.16.1 y P4.16.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.16.3 y P4.16.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.16.1. Oportunidad de principio a fin
1. Crea contacto, cuenta y oportunidad ficticios relacionados.
2. Avanza etapas solo con evidencia.
3. Cierra con tarea de posventa ficticia.

#### P4.16.2. Atención e inventario conectados
1. Registra una llamada ficticia ligada a la oportunidad.
2. Comprueba una alerta de stock por regla.
3. Decide reposición con revisión humana.

#### P4.16.3. Auditoría exprés
1. Revisa usuarios/roles, schedulers/Messenger y fecha de última copia restaurada.
2. Anota hallazgos sin secretos.
3. Clasifica por riesgo.

#### P4.16.4. Plan de mejora
1. Convierte hallazgos en acciones con responsable ficticio y plazo.
2. Ordena por riesgo y esfuerzo.
3. Define cómo se verifica cada mejora.

### Entregable comprobable

Caso integral cerrado en práctica + auditoría breve con mejoras priorizadas.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Caso completo y coherente | 3 |
| IA limitada y revisada | 2 |
| Auditoría de accesos/procesos/copia | 3 |
| Mejoras priorizadas | 2 |
| **Total** | **10** |

- **Refuerzo:** Recorrer el caso con la lista de comprobación al lado.
- **Ampliación:** Añadir una incidencia simulada de permisos y resolverla con mínimo privilegio.

---

## Sesión global 49 · Sesión 17 del módulo 4 — Cierre: evaluación práctica y transferencia prudente
- **Objetivo:** Demostrar en práctica el proceso, el despliegue verificado y el uso limitado de IA, y planificar la transferencia a un comercio real sin usar datos reales.
- **Materiales:** SuiteCRM de práctica; checklist A4 del libro; caso ficticio nuevo etiquetado; rúbrica de la sesión.
- **Referencia al libro:** Libro del alumnado, Módulo 4, §§1-14, pp. 101-106, y Anexo A4 «Checklist de despliegue de SuiteCRM», p. 192. Complementa E4.14 y E4.15 sin reproducirlos.

### Tiempos (300 minutos)

| Bloque | Minutos | Contenido |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso breve, objetivo de la sesión y normas de práctica segura. |
| Práctica guiada | 90 | Ejercicios P4.17.1 y P4.17.2 con acompañamiento del profesorado. |
| Descanso | 30 | Pausa. |
| Práctica autónoma | 105 | Ejercicios P4.17.3 y P4.17.4. |
| Puesta en común y revisión | 40 | Contraste de entregables, errores frecuentes y corrección. |
| Cierre y autoevaluación | 20 | Entrega, rúbrica y siguiente paso. |
| **Total** | **300** | **15 + 90 + 30 + 105 + 40 + 20 = 300 minutos (5 h, descanso incluido).** |

### Ejercicios

#### P4.17.1. Caso práctico cronometrado
1. Resuelve un caso ficticio nuevo: proceso, registros y siguiente acción en SuiteCRM de práctica.
2. Documenta evidencias por etapa.
3. Entrega dentro del bloque asignado.

#### P4.17.2. Verificación de despliegue
1. Aplica el checklist A4 al entorno de práctica.
2. Comprueba DocumentRoot, privilegios, schedulers/Messenger y copia restaurada.
3. Registra no conformidades.

#### P4.17.3. Caso IA con límites
1. Resuelve un resumen/clasificación asistido con datos ficticios.
2. Aplica criterios de aceptación y derivación si procede.
3. Registra trazabilidad manual.

#### P4.17.4. Autoevaluación y transferencia
1. Autoevalúate contra los objetivos del módulo.
2. Escribe qué harías antes de llevarlo a un comercio real (entorno, datos, permisos, copias, formación).
3. Marca qué no harías sin asesoramiento.

### Entregable comprobable

Prueba práctica entregada + autoevaluación + plan de transferencia con condiciones previas.

### Rúbrica (/10)

| Criterio | Puntos |
|---|---:|
| Proceso y CRM demostrados | 3 |
| Despliegue y seguridad verificados | 3 |
| IA con límites y revisión | 2 |
| Autoevaluación y transferencia prudente | 2 |
| **Total** | **10** |

- **Refuerzo:** Repetir un ejercicio de la sesión con caso guiado y retroalimentación inmediata.
- **Ampliación:** Presentar el plan de transferencia como propuesta con riesgos y costes a verificar, sin cifras inventadas.
