# Módulo 5. Ética y seguridad en procesos IA — Ejercicios prácticos complementarios

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (Bizkaia/CECOBI)  
**Duración del módulo:** 45 horas · **Sesiones globales:** 50–58 · **Sesiones del módulo:** 1–9 · Cada sesión: 5 horas (300 minutos)

> **Caso de trabajo:** EUSKAL DENDA es una tienda **ficticia**. Todas las personas, mensajes, cuentas, registros e incidentes de este cuaderno son **simulaciones etiquetadas como ficticias**. No se usan datos personales reales, contraseñas reales, códigos reales ni documentos reales de clientes, plantilla o proveedores.

## Cómo usar este cuaderno

- Estos ejercicios **complementan** los ejercicios E5.01–E5.15 del *Libro del Alumnado* (págs. 142–154); no los repiten literalmente. Cuando una sesión los cita, es como lectura previa o de contraste.
- **Regla de oro del aula:** si un ejercicio pidiera un dato real para funcionar, se detiene, se sustituye por un dato ficticio etiquetado o no se hace. Nunca escribas una contraseña, un código de un solo uso, una clave API o un token, ni siquiera «de ejemplo» si es el tuyo.
- **No es asesoramiento jurídico.** RGPD y Reglamento de IA se trabajan aquí con fines formativos y con casos ficticios. Ante un caso real —base jurídica dudosa, derechos, evaluación de impacto, brecha— se documenta la duda y se deriva a la persona responsable, al delegado o delegada de protección de datos si lo hay, o a un profesional cualificado. Ninguna respuesta de aula cierra una cuestión legal.
- **Ninguna decisión sobre personas se delega por completo a una IA** en este curso: una persona con capacidad, información, autoridad y tiempo revisa, puede modificar o rechazar, y deja registro.
- Guarda cada entregable con el código del ejercicio (por ejemplo, `P5.3.2-consentimiento`) y la palabra **FICTICIO** en el nombre o en la primera línea.

## Estructura de cada sesión (300 minutos)

| Bloque | Minutos | Qué ocurre |
|---|---:|---|
| Apertura y objetivo | 15 | Repaso, objetivo, reglas de seguridad de la sesión |
| Bloque práctico 1 | 90 | Primeros ejercicios, en parejas o grupos pequeños |
| Descanso | 30 | Fuera de pantalla; equipos bloqueados |
| Bloque práctico 2 | 105 | Ejercicios restantes y caso aplicado |
| Puesta en común y corrección | 40 | Contraste entre grupos, errores frecuentes |
| Cierre y registro | 20 | Entregable, autoevaluación breve, avance del protocolo |
| **Total** | **300** | **Incluye 30 minutos de descanso** |

## Mapa de sesiones

| Sesión global | Sesión del módulo | Título | Referencia principal en el libro |
|---:|---:|---|---|
| 50 | 5.1 | Ética y control humano: aceptar, limitar o rechazar | §1, pág. 133; Figura 5.1, pág. 137 |
| 51 | 5.2 | Principios RGPD en el mostrador | §2, págs. 133–134; Figura 5.2, pág. 138 |
| 52 | 5.3 | Bases jurídicas e información clara | §3, pág. 134; Figura 5.3, pág. 139 |
| 53 | 5.4 | Derechos y solicitudes con trazabilidad | §4, pág. 134 |
| 54 | 5.5 | Evaluación de impacto: cribado, riesgos y medidas | §5, págs. 134–135; Figura 5.4, pág. 139 |
| 55 | 5.6 | Sesgos, alucinaciones, opacidad, suplantación y Reglamento de IA | §6–§7, pág. 135; Figura 5.5, pág. 140 |
| 56 | 5.7 | Cuentas seguras: contraseñas, 2FA y phishing | §8, pág. 135; Figura 5.6, pág. 140 |
| 57 | 5.8 | Malware, ransomware, copias y privacidad en IA generativa | §9–§10, págs. 135–136; Figura 5.7, pág. 141 |
| 58 | 5.9 | Incidentes, brechas en 72 h y protocolo de IA de EUSKAL DENDA (ficticio) | §11–§12, pág. 136; Figura 5.8, pág. 141 |

---

## Sesión 50 · Módulo 5.1 — Ética y control humano: aceptar, limitar o rechazar

**Objetivo:** decidir con criterios explícitos qué casos de IA se aceptan, se limitan o se rechazan en una tienda ficticia, asignando responsable humano y registro de revisión.

**Materiales:** *Libro del Alumnado* §1 (pág. 133) y Figura 5.1 (pág. 137); tarjetas de casos ficticios preparadas por el profesorado; plantilla de semáforo; ordenador con procesador de textos u hoja de cálculo. Sin herramientas de IA externas con datos reales.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.1.1–P5.1.2) · descanso 30 · bloque 2: 105 (P5.1.3–P5.1.4) · puesta en común 40 · cierre 20.

### P5.1.1. Semáforo de casos de IA (SIMULACIÓN)

1. Lee las ocho tarjetas ficticias: resumir reseñas inventadas, ordenar turnos, denegar devoluciones automáticamente, redactar carteles, priorizar clientes por «valor», clasificar consultas, imitar la voz de una persona conocida, sugerir precios.
2. Clasifica cada caso en **aceptar / limitar / rechazar** y escribe el criterio usado: efecto sobre personas, datos implicados, posibilidad de rectificar, transparencia.
3. Para cada caso «limitar», define la condición que lo haría aceptable (revisión humana, datos ficticios o agregados, aviso a la persona, registro).
4. Marca qué casos no delegarías nunca por completo a una IA y por qué.

**Entregable parcial:** tabla semáforo con criterio y condición por caso.

### P5.1.2. ¿Quién responde? Mapa de roles

1. Elige dos casos «limitar» de P5.1.1.
2. Completa para cada uno: quién propone, quién revisa, quién decide, quién puede rectificar y quién atiende una reclamación (roles ficticios, no nombres reales).
3. Señala qué información necesita quien revisa para no limitarse a pulsar «aceptar»: entrada permitida, salida, límites conocidos, alternativa manual.
4. Detecta un hueco (por ejemplo, revisa la misma persona que vende) y propón una salvaguarda proporcional para una tienda pequeña.

**Entregable parcial:** mapa de roles de dos casos con un hueco y su salvaguarda.

### P5.1.3. Revisión humana efectiva frente a clic vacío

1. Analiza el flujo ficticio entregado: «la IA puntúa solicitudes → se acepta la puntuación → se archiva». Subraya dónde la revisión es solo formal.
2. Reescribe el flujo con revisión efectiva: qué se comprueba, qué se puede cambiar, cuánto tiempo se reserva, qué se registra (entrada permitida, salida, cambio y motivo).
3. Añade una vía de rectificación para la persona afectada y un criterio de parada («si ocurre X, se suspende el caso de IA»).
4. Compara tu flujo con la Figura 5.1 del libro y anota una diferencia que mantendrías y por qué.

**Entregable parcial:** flujo reescrito de una página.

### P5.1.4. Transparencia en tienda: aviso breve y honesto

1. Redacta un aviso ficticio de máximo 60 palabras para clientela: qué IA se usa, para qué, qué no hace y cómo pedir atención humana.
2. Redacta la versión interna (máximo 120 palabras): responsable, registro y rectificación.
3. Intercambia con otra pareja y comprueba: ¿se entiende sin tecnicismos?, ¿promete más de lo que el sistema hace?, ¿oculta una limitación relevante?
4. Reescribe incorporando una corrección y deja constancia del cambio.

**Entregable de la sesión:** dossier 5.1 con semáforo, mapa de roles, flujo reescrito y avisos, todo etiquetado como ficticio.

**Rúbrica /10:** criterios de clasificación explícitos y coherentes (3) · roles y revisión efectiva con autoridad y registro (3) · transparencia clara sin promesas excesivas (2) · vía de rectificación y criterio de parada (2).

**Refuerzo:** clasifica solo cuatro tarjetas usando la plantilla guiada (efecto / datos / rectificación). **Ampliación:** añade un caso límite propio, ficticio, y defiende ante el grupo por qué no es «aceptar» sin condiciones.

**Referencia al libro:** §1 «Ética y control humano», pág. 133; Figura 5.1, pág. 137. Contraste opcional con E5.01 (pág. 142), sin repetirlo.

---

## Sesión 51 · Módulo 5.2 — Principios RGPD en el mostrador

**Objetivo:** aplicar los principios del artículo 5 del RGPD (licitud y transparencia, finalidad, minimización, exactitud, conservación, integridad y confidencialidad, responsabilidad proactiva) a tratamientos ficticios de una tienda.

**Materiales:** *Libro del Alumnado* §2 (págs. 133–134) y Figura 5.2 (pág. 138); formulario ficticio con campos excesivos; fichas de tratamientos ficticios; hoja de cálculo.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.2.1–P5.2.2) · descanso 30 · bloque 2: 105 (P5.2.3 y cierre del dossier) · puesta en común 40 · cierre 20.

### P5.2.1. Inventario de tratamientos ficticios

1. A partir de las fichas entregadas (pedidos ficticios, club de fidelización ficticio, boletín ficticio, grabación de llamadas ficticia), completa: finalidad, datos, personas afectadas, destinatarios, conservación prevista.
2. Para cada tratamiento, señala el principio RGPD más tensionado y la evidencia que convendría conservar para demostrar cumplimiento.
3. Marca con «DUDA → DERIVAR» cualquier tratamiento cuya finalidad no puedas explicar en una frase.
4. Ordena los tratamientos de menor a mayor riesgo para las personas y justifica el primero y el último.

**Entregable parcial:** inventario ficticio con principio tensionado y evidencia por fila.

### P5.2.2. Minimización: podar un formulario

1. Examina el formulario ficticio de alta en el club de fidelización: contiene campos innecesarios para su finalidad declarada.
2. Clasifica cada campo en **necesario / opcional justificado / eliminar** y escribe la justificación en una frase.
3. Reescribe el formulario podado e indica qué información se ofrece antes de recoger los datos.
4. Explica qué harías con los datos ya recogidos en exceso en la simulación: no reutilizarlos para otra finalidad sin análisis; documentar y derivar la decisión.

**Entregable parcial:** formulario antes/después con justificación por campo.

### P5.2.3. Exactitud y conservación: calendario de revisión

1. Con la tabla ficticia de registros (fechas y tipos inventados), detecta datos inexactos, duplicados y vencidos.
2. Propón para cada tipo: plazo orientativo de revisión, acción al vencer (borrado, anonimización o conservación justificada) y responsable ficticio.
3. Redacta el procedimiento breve para corregir un dato inexacto y avisar a quien lo recibió, si procede en la simulación.
4. Añade una nota: los plazos reales dependen de obligaciones legales y del caso concreto; se confirman con profesional antes de aplicarlos.

**Entregable de la sesión:** dossier 5.2 con inventario, formulario podado y calendario de revisión, etiquetado como ficticio.

**Rúbrica /10:** principios bien relacionados con cada tratamiento (3) · minimización justificada campo a campo (3) · conservación y exactitud con acciones y responsables (2) · dudas marcadas y derivadas, sin conclusiones jurídicas cerradas (2).

**Refuerzo:** trabaja solo dos tratamientos con la tabla de principios del libro al lado. **Ampliación:** añade una columna de «evidencia» completa y un indicador de revisión trimestral ficticio.

**Referencia al libro:** §2 «Principios RGPD aplicados al comercio», págs. 133–134; Figura 5.2, pág. 138. Contraste opcional con E5.02 (pág. 142), sin repetirlo.

---

## Sesión 52 · Módulo 5.3 — Bases jurídicas e información clara

**Objetivo:** relacionar finalidades ficticias con posibles bases jurídicas del artículo 6 del RGPD sin generalizar el consentimiento, y redactar información clara para las personas (artículos 13 y 14).

**Materiales:** *Libro del Alumnado* §3 (pág. 134) y Figura 5.3 (pág. 139); tarjetas de finalidades ficticias; ejemplos ficticios de casillas y avisos.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.3.1–P5.3.2) · descanso 30 · bloque 2: 105 (P5.3.3–P5.3.4) · puesta en común 40 · cierre 20.

### P5.3.1. Finalidad y base: emparejar con dudas

1. Empareja cada finalidad ficticia (gestionar un pedido, conservar una factura, enviar un boletín, videovigilancia ficticia, encuesta de satisfacción) con la base que *podría* encajar: contrato, obligación legal, consentimiento, interés legítimo u otra.
2. Escribe qué hecho concreto sostiene tu elección y qué dato adicional necesitarías para confirmarla.
3. Marca «DUDA → DERIVAR» en al menos un caso y formula la pregunta exacta que harías a un profesional.
4. Comprueba que no has usado el consentimiento como comodín para todo; si lo has hecho, corrige una fila.

**Entregable parcial:** tabla finalidad–base–hecho–duda. Es un ejercicio formativo, no una determinación legal.

### P5.3.2. Consentimiento válido o inválido (SIMULACIÓN)

1. Clasifica las tarjetas ficticias: casilla premarcada, inacción, texto agrupado para varias finalidades, casilla libre y específica, retirada tan fácil como el alta, consentimiento condicionado a un servicio que no lo necesita.
2. Para cada tarjeta inválida, reescribe el mecanismo o indica que el consentimiento no es la base adecuada en esa simulación.
3. Diseña el registro de prueba ficticio: texto mostrado, fecha y hora inventadas, finalidad, medio y retirada.
4. Redacta el mensaje de confirmación de retirada en lenguaje llano.

**Entregable parcial:** tarjetas clasificadas y corregidas con registro de prueba ficticio.

### P5.3.3. Información por capas

1. Redacta la capa breve (cartel o primera pantalla ficticia, máximo 50 palabras): responsable ficticio, finalidad y dónde ampliar información.
2. Redacta la capa completa ficticia con los elementos de los artículos 13 y 14 que apliquen en la simulación: responsable y contacto ficticios, finalidades y base, destinatarios o categorías, conservación o criterios, derechos y reclamación ante la autoridad de control.
3. Revisa que no haya lenguaje oscuro, enlaces escondidos ni promesas que el caso no sostiene.
4. Pide a otra pareja que localice en menos de un minuto: para qué, cuánto tiempo y cómo ejercer derechos. Corrige lo que no se encuentre.

**Entregable parcial:** información por capas ficticia, probada por otra pareja.

### P5.3.4. Interés legítimo: ponderación simplificada

1. Toma el caso ficticio entregado (por ejemplo, recordatorios de recogida frente a publicidad encubierta) y separa qué parte podría analizarse por interés legítimo y cuál no.
2. Completa la ponderación formativa: interés perseguido, necesidad, expectativas razonables de las personas, impacto y salvaguardas (información, oposición fácil, minimización).
3. Concluye solo en clave de aula: «viable con salvaguardas / no viable / duda → derivar», sin presentarlo como dictamen jurídico.
4. Redacta cómo se atendería una oposición en la simulación y qué registro quedaría.

**Entregable de la sesión:** dossier 5.3 con tabla de bases, consentimientos corregidos, información por capas y ponderación, etiquetado como ficticio.

**Rúbrica /10:** bases relacionadas con hechos, sin comodín del consentimiento (3) · consentimiento libre, específico, informado, inequívoco y revocable (2) · información completa y localizable (3) · ponderación con salvaguardas y dudas derivadas (2).

**Refuerzo:** empareja solo tres finalidades con apoyo de la Figura 5.3. **Ampliación:** redacta la misma información en lectura fácil y en euskera o inglés, manteniendo el contenido.

**Referencia al libro:** §3 «Bases jurídicas e información a las personas», pág. 134; Figura 5.3, pág. 139. Contraste opcional con E5.03 (pág. 143), sin repetirlo.

---

## Sesión 53 · Módulo 5.4 — Derechos y solicitudes con trazabilidad

**Objetivo:** tramitar en simulación solicitudes de derechos (artículos 12 a 22 del RGPD) con registro, identidad proporcional, plazos orientativos y respuestas claras, derivando lo que exceda el aula.

**Materiales:** *Libro del Alumnado* §4 (pág. 134); buzón ficticio de solicitudes impresas; plantilla de registro; calendario ficticio.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.4.1–P5.4.2) · descanso 30 · bloque 2: 105 (P5.4.3 y simulación de respuesta) · puesta en común 40 · cierre 20.

### P5.4.1. Triaje de un buzón ficticio

1. Lee seis solicitudes ficticias mezcladas: acceso, rectificación, supresión, oposición a publicidad, portabilidad y una queja genérica que esconde un derecho.
2. Identifica el derecho o derechos de cada una y qué información falta para tramitarla.
3. Prioriza por plazo y riesgo para la persona, no por facilidad, y justifica el orden.
4. Señala qué solicitud no se resolvería borrando sin más y por qué en la simulación.

**Entregable parcial:** tabla de triaje con derecho, falta de información y prioridad.

### P5.4.2. Identidad proporcional y registro trazable

1. Para dos solicitudes ficticias, decide qué verificación de identidad es proporcional y cuál sería excesiva; nunca pidas copias de documentos «por si acaso» sin justificarlo en la simulación.
2. Crea el registro: fecha de recepción inventada, canal, derecho, responsable ficticio, estado, plazo orientativo de respuesta y comunicaciones.
3. Simula una prórroga o una petición de aclaración: redacta el aviso breve a la persona ficticia explicando el motivo.
4. Indica dónde se guarda el registro, quién accede y qué no debe contener (por ejemplo, datos innecesarios de terceros).

**Entregable parcial:** registro trazable ficticio con dos expedientes completos.

### P5.4.3. Respuesta difícil: supresión frente a conservación

1. Estudia el caso ficticio: una persona pide supresión total, pero parte de los datos simulados debe conservarse por obligación legal y otra parte ya no es necesaria.
2. Separa en tres columnas: suprimir, conservar con motivo, limitar u anonimizar.
3. Redacta el borrador de respuesta en lenguaje llano: qué se ha hecho, qué se conserva y por qué, durante cuánto tiempo orientativo, y vía de reclamación.
4. Marca el punto exacto en el que, en un caso real, derivarías a un profesional antes de enviar la respuesta.

**Entregable de la sesión:** dossier 5.4 con triaje, registro trazable y borrador de respuesta, etiquetado como ficticio.

**Rúbrica /10:** derechos correctamente identificados, incluido el oculto (3) · identidad proporcional y registro completo y protegido (3) · respuesta clara con motivos y reclamación (2) · plazos y límites tratados sin cerrar la cuestión jurídica (2).

**Refuerzo:** triaje guiado de tres solicitudes con la lista de derechos del libro. **Ampliación:** diseña el acuse de recibo automático ficticio sin prometer plazos que no puedas cumplir.

**Referencia al libro:** §4 «Derechos y solicitudes», pág. 134. Contraste opcional con E5.04 (pág. 144) y E5.07 (pág. 147), sin repetirlos.

---

## Sesión 54 · Módulo 5.5 — Evaluación de impacto: cribado, riesgos y medidas

**Objetivo:** decidir en simulación cuándo una evaluación de impacto en protección de datos (EIPD, artículo 35 del RGPD) es necesaria o dudosa, y construir una EIPD formativa con riesgos para las personas y medidas.

**Materiales:** *Libro del Alumnado* §5 (págs. 134–135) y Figura 5.4 (pág. 139); tarjetas de casos ficticios; matriz probabilidad/impacto en papel u hoja de cálculo.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.5.1–P5.5.2) · descanso 30 · bloque 2: 105 (P5.5.3 y revisión cruzada) · puesta en común 40 · cierre 20.

### P5.5.1. Cribado: ¿EIPD sí, no o duda?

1. Clasifica seis casos ficticios: clasificar consultas inventadas, perfilar clientela para precios, biometría ficticia en acceso, boletín con consentimiento, priorización automatizada de reclamaciones, panel de ventas agregadas.
2. Justifica cada clasificación por riesgo probable para derechos y libertades, no por el solo hecho de usar IA.
3. Para cada «duda», escribe qué información pedirías y a quién derivarías antes de implantar.
4. Elige el caso de mayor riesgo para trabajarlo en P5.5.2 y P5.5.3.

**Entregable parcial:** cribado justificado de seis casos ficticios.

### P5.5.2. Riesgos para las personas, no solo para la tienda

1. Describe el caso elegido: finalidad, datos ficticios, personas afectadas, decisiones que se tomarían y alternativas menos invasivas.
2. Analiza necesidad y proporcionalidad: ¿se puede lograr lo mismo con menos datos o sin automatizar la decisión?
3. Completa la matriz de riesgos para las personas (exclusión, error, discriminación, pérdida de control, exposición de datos) con probabilidad e impacto orientativos y su justificación.
4. Distingue riesgo para las personas de riesgo reputacional o económico para la tienda; no los mezcles en la misma fila.

**Entregable parcial:** descripción, proporcionalidad y matriz de riesgos.

### P5.5.3. Medidas y decisión condicionada

1. Propón medidas por riesgo: minimización, revisión humana efectiva, información y derechos, accesos mínimos, registro, pruebas con datos ficticios, criterio de parada.
2. Reevalúa el riesgo residual tras las medidas y decide en clave formativa: implantar, implantar con condiciones, rediseñar o no implantar.
3. Si el riesgo alto no se puede mitigar en la simulación, escribe expresamente «no se implanta» y qué alternativa manual queda.
4. Deja constancia de qué parte exigiría, en un caso real, asesoramiento profesional o consulta previa.

**Entregable de la sesión:** EIPD formativa ficticia completa (cribado, descripción, riesgos, medidas, decisión), etiquetada como simulación.

**Rúbrica /10:** cribado basado en riesgo para las personas (3) · necesidad y proporcionalidad argumentadas (2) · matriz de riesgos completa y justificada (2) · medidas concretas, riesgo residual y decisión coherente (3).

**Refuerzo:** matriz guiada con tres riesgos ya redactados para completar probabilidad e impacto. **Ampliación:** compara dos alternativas de diseño y demuestra cuál reduce más el riesgo con menos coste operativo ficticio.

**Referencia al libro:** §5 «Evaluación de impacto en protección de datos», págs. 134–135; Figura 5.4, pág. 139. Contraste opcional con E5.05 (pág. 145), sin repetirlo.

---

## Sesión 55 · Módulo 5.6 — Sesgos, alucinaciones, opacidad, suplantación y Reglamento de IA

**Objetivo:** detectar y contener sesgos, alucinaciones, opacidad y suplantación en salidas ficticias, y situar el caso en el Reglamento (UE) 2024/1689 con supervisión humana y alfabetización en IA, sin afirmar que todo uso tiene el mismo régimen.

**Materiales:** *Libro del Alumnado* §6–§7 (pág. 135) y Figura 5.5 (pág. 140); salidas ficticias preparadas; fuentes de contraste del aula; mensajes simulados de suplantación.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.6.1–P5.6.2) · descanso 30 · bloque 2: 105 (P5.6.3–P5.6.4) · puesta en común 40 · cierre 20.

### P5.6.1. Detectar un sesgo sin usar atributos sensibles

1. Analiza la muestra ficticia de recomendaciones: compara resultados entre grupos definidos por variables no sensibles del ejercicio (por ejemplo, barrio ficticio o canal) y busca diferencias sistemáticas.
2. Formula una hipótesis de causa: datos de entrenamiento simulados, diseño de la regla, muestra pequeña o casualidad; indica qué prueba adicional la confirmaría.
3. Propón una corrección que no consista en recoger atributos sensibles sin base: revisar datos y reglas, ampliar muestra ficticia, revisión humana, suspender el caso.
4. Registra hallazgo, evidencia y decisión en la plantilla de trazabilidad.

**Entregable parcial:** informe breve de sesgo ficticio con hipótesis y corrección.

### P5.6.2. Cazar alucinaciones y opacidad

1. Verifica cinco afirmaciones ficticias generadas por IA (cifra, referencia, plazo, característica de producto, cita) contra las fuentes del aula; marca verificada, falsa o no comprobable.
2. Para cada afirmación falsa o no comprobable, escribe la acción: corregir, retirar o escalar, y a quién afectaría si se publicara.
3. Ante una salida opaca («el sistema lo recomienda» sin motivos), redacta las preguntas que harías al proveedor ficticio y el límite de uso mientras no haya explicación suficiente.
4. Redacta la nota de corrección pública ficticia si una alucinación ya se hubiera publicado en la simulación.

**Entregable parcial:** tabla de verificación y preguntas al proveedor ficticio.

### P5.6.3. Suplantación y contenido sintético (SIMULACIÓN)

1. Analiza tres mensajes simulados: voz clonada ficticia pidiendo un pago, vídeo sintético de una oferta, correo de un «proveedor» con cuenta cambiada.
2. Aplica la verificación por canal conocido: no responder al mismo canal, contactar por el número o dirección habituales, pedir confirmación fuera de banda.
3. Decide el etiquetado o aviso de contenido sintético cuando proceda en la simulación y qué nunca harías (imitar a una persona real para vender).
4. Redacta el aviso interno ficticio para que el equipo no caiga ni reenvíe el contenido fraudulento.

**Entregable parcial:** análisis de suplantación simulada con verificación y aviso interno.

### P5.6.4. Reglamento de IA y supervisión: situar el caso

1. Toma un caso ficticio de la sesión y describe: sistema, papel de la tienda (por ejemplo, usuaria o responsable del despliegue en la simulación), personas afectadas y efecto de la decisión.
2. Identifica qué obligaciones podrían entrar en juego de forma orientativa: alfabetización en IA del equipo, transparencia, marcado de contenido sintético (artículo 50) o supervisión en sistemas de alto riesgo, según el caso.
3. Diseña la supervisión humana: quién, con qué información, autoridad para anular, registro y formación mínima.
4. Cierra con las dudas que derivarías a un profesional antes de un despliegue real; no cierres la clasificación jurídica en el aula.

**Entregable de la sesión:** dossier 5.6 con informe de sesgo, verificación de alucinaciones, análisis de suplantación y ficha de supervisión, todo ficticio.

**Rúbrica /10:** sesgo detectado con evidencia e hipótesis prudente (3) · alucinaciones verificadas contra fuentes y corregidas (2) · suplantación contenida con verificación por canal conocido (2) · Reglamento de IA situado sin generalizar y supervisión efectiva diseñada (3).

**Refuerzo:** verifica solo tres afirmaciones con las fuentes ya subrayadas. **Ampliación:** diseña una prueba periódica ficticia de sesgos y alucinaciones con umbrales de parada.

**Referencia al libro:** §6 «Sesgos, alucinaciones, opacidad y suplantación» y §7 «Reglamento de IA y supervisión humana», pág. 135; Figura 5.5, pág. 140. Contraste opcional con E5.06 (pág. 146) y E5.07 (pág. 147), sin repetirlos.

---

## Sesión 56 · Módulo 5.7 — Cuentas seguras: contraseñas, 2FA y phishing

**Objetivo:** proteger cuentas ficticias con contraseñas únicas y gestor, segundo factor y recuperación segura, y responder a phishing y falso soporte sin exponer secretos.

**Materiales:** *Libro del Alumnado* §8 (pág. 135) y Figura 5.6 (pág. 140); gestor de contraseñas en modo demostración o plantilla simulada; mensajes de phishing simulados e impresos. **Prohibido** usar cuentas, contraseñas o códigos reales.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.7.1–P5.7.2) · descanso 30 · bloque 2: 105 (P5.7.3 y plan de cuentas) · puesta en común 40 · cierre 20.

### P5.7.1. Gestor y frases de paso sin secretos reales

1. Inventaría las cuentas ficticias de EUSKAL DENDA (correo ficticio, tienda en línea ficticia, redes ficticias, proveedor ficticio) y clasifica su criticidad.
2. Con el generador de demostración, crea frases de paso **ficticias** para practicar el procedimiento; no las reutilices en ningún servicio real ni escribas ninguna contraseña tuya.
3. Simula guardarlas en el gestor: nombre claro, usuario ficticio, notas sin secretos adicionales y carpeta por rol.
4. Explica qué ocurre si se reutiliza la misma contraseña y una cuenta ficticia se filtra: efecto dominó y orden de cambio.

**Entregable parcial:** inventario de cuentas ficticias y procedimiento de gestor, sin ningún secreto real.

### P5.7.2. Segundo factor y recuperación

1. Para cada cuenta ficticia crítica, elige método de segundo factor disponible en la simulación (aplicación autenticadora, llave física, código por otro canal) y justifica la elección.
2. Diseña la recuperación: códigos de respaldo ficticios guardados fuera de la proyección y del equipo principal, persona responsable ficticia y revisión periódica.
3. Simula la pérdida del teléfono ficticio: orden de pasos para recuperar acceso sin pedir códigos a nadie ni compartirlos.
4. Redacta la regla del equipo: «un código recibido no se comparte; quien lo pide con urgencia es señal de parada» y dónde se coloca.

**Entregable parcial:** plan 2FA y recuperación ficticio.

### P5.7.3. Phishing y falso soporte (SIMULACIÓN)

1. Analiza cuatro mensajes simulados: urgencia y código, adjunto inesperado, enlace con dominio parecido, llamada de falso soporte pidiendo control remoto.
2. Marca las señales en cada mensaje y la acción segura: detenerse, no pulsar, no descargar, no conceder control, verificar por canal conocido.
3. Simula que una persona del equipo ya pulsó en la ficción: primeros pasos (avisar, aislar según protocolo del centro, cambiar credenciales desde un equipo seguro, revisar sesiones) sin culpar a la persona.
4. Redacta el aviso al equipo ficticio conservando evidencias sin reenviar el contenido fraudulento a todos los contactos.

**Entregable de la sesión:** plan de cuentas seguras ficticio (inventario, gestor, 2FA, recuperación y respuesta a phishing).

**Rúbrica /10:** contraseñas únicas con gestor y sin secretos reales (3) · 2FA y recuperación viables y protegidos (3) · phishing detectado con señales y acción segura (2) · respuesta sin culpa y evidencias conservadas (2).

**Refuerzo:** clasifica señales de phishing con la lista guiada del libro. **Ampliación:** diseña el alta y baja de cuentas ficticias cuando una persona entra o sale del equipo.

**Referencia al libro:** §8 «Contraseñas, doble factor y phishing», pág. 135; Figura 5.6, pág. 140. Contraste opcional con E5.08 (pág. 148) y E5.09 (pág. 149), sin repetirlos.

---

## Sesión 57 · Módulo 5.8 — Malware, ransomware, copias y privacidad en IA generativa

**Objetivo:** mantener equipos ficticios actualizados y con permisos mínimos, responder a un ransomware simulado, probar copias y clasificar qué datos pueden entrar en IA generativa.

**Materiales:** *Libro del Alumnado* §9–§10 (págs. 135–136) y Figura 5.7 (pág. 141); checklist de equipo ficticio; archivo ficticio para copia y restauración; tarjetas de datos.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.8.1–P5.8.2) · descanso 30 · bloque 2: 105 (P5.8.3–P5.8.4) · puesta en común 40 · cierre 20.

### P5.8.1. Actualizaciones, permisos y bloqueo

1. Audita el equipo ficticio con la checklist: sistema y aplicaciones, antivirus o protección integrada, cuentas con permisos, bloqueo automático, descargas y extensiones.
2. Prioriza tres correcciones por riesgo y esfuerzo, y asigna responsable ficticio y fecha simulada.
3. Revisa quién tiene permisos de administrador en la ficción y reduce al mínimo necesario, explicando la excepción si la hay.
4. Redacta el recordatorio mensual ficticio de actualizaciones y revisión de accesos.

**Entregable parcial:** auditoría ficticia priorizada.

### P5.8.2. Ransomware en mesa (SIMULACIÓN)

1. Lee el parte ficticio: archivos renombrados, nota de rescate simulada, equipo compartido. No se ejecuta ningún archivo ni se contacta con nadie real.
2. Ordena la respuesta: aislar según protocolo del centro, no pagar por impulso, no conectar copias sin revisar, conservar evidencias, avisar a responsable y soporte.
3. Decide qué se comunica al equipo ficticio en la primera hora y qué no se afirma todavía por no estar comprobado.
4. Anota qué información necesitaría un profesional o las autoridades en un caso real y qué no debes borrar.

**Entregable parcial:** cronología de respuesta simulada de la primera hora.

### P5.8.3. Copia que se prueba, no que se supone

1. Diseña la copia ficticia de la tienda: qué se copia, frecuencia, dónde, acceso limitado y separación frente a sincronización que también sincroniza borrados o daños.
2. Aplica una regla tipo 3-2-1 adaptada a una tienda pequeña ficticia y justifica el coste y la simplicidad.
3. Restaura en el aula el archivo ficticio de prueba en una carpeta separada y comprueba integridad y fecha.
4. Registra la prueba: fecha inventada, resultado, tiempo empleado y próxima revisión.

**Entregable parcial:** plan de copias ficticio con registro de restauración probada.

### P5.8.4. Semáforo de datos en IA generativa

1. Clasifica tarjetas de datos en **permitido / permitido solo anonimizado o agregado / prohibido**: texto ficticio, KPI agregados, mensaje real de clientela, factura real, contraseña, código, clave API, foto de plantilla, reseña pública.
2. Reescribe un prompt ficticio que contenía datos personales simulados hasta dejarlo útil sin identificar a nadie.
3. Decide qué hacer si una salida contiene datos reales en la simulación: detener uso, no difundir, avisar y registrar la incidencia.
4. Redacta la norma de aula y de tienda ficticia en tres líneas visibles junto al equipo.

**Entregable de la sesión:** dossier 5.8 con auditoría, respuesta a ransomware simulado, plan de copias probado y semáforo de datos.

**Rúbrica /10:** actualizaciones y permisos mínimos priorizados (2) · ransomware simulado contenido sin pagos ni conexiones impulsivas (3) · copia separada, protegida y restauración probada (2) · clasificación de datos y prompt reescrito sin identificación (3).

**Refuerzo:** semáforo guiado con la tabla del §10 del libro. **Ampliación:** simula que la copia principal también está dañada y diseña el plan B ficticio.

**Referencia al libro:** §9 «Malware, ransomware, actualizaciones y copias», págs. 135–136; §10 «Privacidad y datos en herramientas de IA generativa», pág. 136; Figura 5.7, pág. 141. Contraste opcional con E5.10 (pág. 150) y E5.11 (pág. 150), sin repetirlos.

---

## Sesión 58 · Módulo 5.9 — Incidentes, brechas en 72 h y protocolo de IA de EUSKAL DENDA (ficticio)

**Objetivo:** integrar el módulo: responder a una brecha simulada con reloj de 72 horas, comunicar sin minimizar ni alarmar y cerrar el protocolo de IA de EUSKAL DENDA, tienda ficticia, listo para auditoría cruzada.

**Materiales:** *Libro del Alumnado* §11–§12 (pág. 136) y Figura 5.8 (pág. 141); dossiers de las sesiones 50–57; parte de incidente simulado; plantilla de protocolo.

**Tiempos (300 min):** apertura 15 · bloque 1: 90 (P5.9.1–P5.9.2) · descanso 30 · bloque 2: 105 (P5.9.3–P5.9.4) · puesta en común 40 · cierre 20.

### P5.9.1. Brecha simulada con reloj de 72 horas (SIMULACIÓN)

1. Recibe el parte ficticio con hora de constancia inventada: acceso indebido simulado a una carpeta de pedidos ficticios.
2. Construye la cronología: detectar, contener, identificar alcance sin copiar contenido sensible a nuevos lugares, conservar evidencias, avisar a responsable y soporte.
3. Evalúa el riesgo para las personas ficticias y decide, en clave formativa, si la simulación encajaría en notificación a la autoridad de control sin dilación indebida y, si es posible, en 72 horas desde la constancia (artículo 33 del RGPD), o si sería improbable el riesgo; justifica y marca la derivación profesional.
4. Si la información está incompleta, redacta qué se notificaría por fases y cómo se justificaría una dilación en la ficción.

**Entregable parcial:** cronología 72 h simulada con decisión formativa justificada.

### P5.9.2. Comunicar sin minimizar ni alarmar

1. Redacta el aviso interno ficticio: qué se sabe, qué no se sabe, qué debe hacer y no hacer el equipo.
2. Redacta el borrador para personas afectadas ficticias si el riesgo lo requiriera en la simulación: hechos, datos implicados en términos generales, medidas, recomendaciones y contacto ficticio.
3. Revisa que ningún borrador afirme «no ha pasado nada» sin evidencia ni prometa plazos o resultados no comprobados.
4. Indica quién aprobaría cada comunicación en un caso real y qué asesoramiento se pediría antes de enviarla.

**Entregable parcial:** dos borradores de comunicación ficticios.

### P5.9.3. Protocolo de IA de EUSKAL DENDA (tienda ficticia) v1

1. Integra los dossiers anteriores en un protocolo único: finalidad, casos aceptados, limitados y rechazados, datos permitidos y prohibidos.
2. Añade roles y revisión humana, información a las personas, derechos, EIPD cuando proceda, pruebas de sesgos y alucinaciones, etiquetado de contenido sintético.
3. Añade seguridad: cuentas y 2FA, actualizaciones y permisos, copias probadas, respuesta a incidentes y brechas, registro de decisiones.
4. Cierra con revisión periódica, indicadores, criterio de parada de un caso de IA y lista de dudas derivadas a profesional. Etiqueta la portada: «EUSKAL DENDA — tienda ficticia · Protocolo de aula».

**Entregable parcial:** protocolo ficticio v1 completo.

### P5.9.4. Auditoría cruzada y plan de mejora

1. Intercambia el protocolo con otro grupo y audítalo con la checklist: ¿falta responsable?, ¿datos prohibidos?, ¿derechos?, ¿copias probadas?, ¿reloj de 72 h?, ¿rectificación?
2. Formula tres hallazgos con evidencia de la página o apartado y riesgo para las personas.
3. El grupo autor responde aceptando, matizando o rechazando cada hallazgo con motivo y actualiza a v1.1.
4. Cierra con un plan ficticio 30-60-90 días: formación en IA del equipo, revisión de accesos y copias, prueba de incidentes.

**Entregable de la sesión y del módulo:** protocolo de IA de EUSKAL DENDA (ficticio) v1.1 auditado, con cronología de brecha simulada, comunicaciones y plan 30-60-90.

**Rúbrica /10:** cronología y reloj de 72 h correctos con riesgo evaluado (3) · comunicaciones honestas y aprobables (2) · protocolo completo e integrado con sesiones anteriores (3) · auditoría cruzada con hallazgos y mejora aplicada (2).

**Refuerzo:** protocolo guiado rellenando solo los apartados obligatorios de la plantilla. **Ampliación:** añade un anexo ficticio de proveedor de IA: preguntas de seguridad, datos, subencargados simulados y salida ordenada.

**Referencia al libro:** §11 «Respuesta a incidentes y brechas de datos» y §12 «Protocolo de IA de EUSKAL DENDA», pág. 136; Figura 5.8, pág. 141. Contraste opcional con E5.12–E5.15 (págs. 151–154), sin repetirlos.

---

## Cierre del módulo

Al terminar la sesión 58, cada participante conserva: semáforo de casos, inventario RGPD ficticio, información por capas, registro de derechos simulado, EIPD formativa, dossier de riesgos algorítmicos, plan de cuentas seguras, plan de copias probado y protocolo de IA de EUSKAL DENDA (ficticio) v1.1.

**Autoevaluación final (5 minutos):** marca de 1 a 5 — sé limitar o rechazar un caso de IA · sé relacionar finalidad y base sin abusar del consentimiento · sé tramitar una solicitud con registro · sé detectar sesgo, alucinación y suplantación · sé proteger cuentas y copias · sé activar la respuesta a incidentes y el reloj de 72 h. Anota una duda que derivarías a un profesional en un caso real.

> Recuerda: todo el material de este cuaderno es ficticio y formativo. No sustituye el asesoramiento jurídico ni técnico en un caso real.
