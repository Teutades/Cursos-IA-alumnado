# Examen 9 — Integración final

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (400 h, sesiones de 5 h, 09:00–14:00; el curso termina el 16/04/2027)
**Fecha propuesta:** jueves 15/04/2027
**Qué se construye:** nada nuevo desde cero: se integra y se demuestra el sistema completo construido en los exámenes 1–8, funcionando de principio a fin, con defensa oral breve y prueba de recuperación desde copia/snapshot.
**Caso de trabajo:** EUSKAL DENDA, **comercio ficticio** creado para el curso. Todos sus datos, clientes y documentos son inventados y deben etiquetarse como ficticios en cada entregable y en la demostración.

> Sin datos personales ni credenciales reales: usa clientes ficticios y marcadores del tipo `CAMBIA_...` donde haga falta un valor de ejemplo.

## Qué necesitas del examen anterior

Tu misma VM acumulativa, tal como quedó tras el examen 8 (snapshot `despues-examen-08`), con el sistema completo:

- Debian 13 y agente operador interno (Hermes u OpenCode).
- Ollama + Qwen en local; SuiteCRM como fuente de verdad de clientes.
- n8n orquestando: entrada por el canal web, identificación, contexto mínimo, llamada al modelo, validación de la acción y registro en SuiteCRM.
- Base de conocimiento local (RAG con pgvector o alternativa documentada) con reglas anti-invención.
- Personalización por cliente ficticio con consentimiento, niveles de autonomía 0–4 y derivación a humano.
- Copia de seguridad con restauración probada, monitorización básica y mapa de datos RGPD.
- Localizados el snapshot de cierre del examen 8 y tu copia de seguridad del examen 8.

Si algo no arranca al empezar, avisa al profesor antes de tocar nada: se restaura el snapshot de partida y no se penaliza dos veces el mismo fallo. En este examen, recuperarse bien de un fallo forma parte de lo que se evalúa (Práctica 2), pero un fallo ajeno a ti no te penaliza.

## Duración orientativa (sesión de 5 h = 300 min, descanso incluido)

| Bloque | Minutos |
|:--|--:|
| Arranque, comprobación de la VM y snapshot previo | 15 |
| Test (20 preguntas) | 45 |
| Práctica 1: guion y ensayo de la demostración integral | 60 |
| Descanso | 30 |
| Demostraciones y defensas orales breves (por turnos, según grupo) | 90 |
| Práctica 2: prueba de recuperación desde copia/snapshot | 45 |
| Entrega final y snapshot de cierre | 15 |
| **Total** | **300** |

El reparto de demostraciones lo ajusta el profesor al tamaño del grupo; tu demostración y defensa duran unos 10 minutos en total.

## Materiales permitidos

- Tu VM y todo lo construido en exámenes anteriores.
- El libro del alumnado y los manuales/scripts de arquitectura local del curso.
- Tus apuntes, entregables y evidencias de los exámenes 1–8.
- Un guion de demostración de una página preparado por ti durante la Práctica 1.

No está permitido: compartir respuestas del test, usar datos reales de clientes, ni subir datos del caso a servicios externos de IA. En la defensa puedes consultar tu guion y tus entregables.

## Normas

1. **Snapshot antes de empezar:** crea un snapshot de tu VM con nombre `antes-examen-09` y anota la hora. Sin snapshot no se empieza la práctica.
2. **Si la VM falla:** para, anota qué estabas haciendo y el mensaje de error exacto, y avisa al profesor. Se restaura el snapshot previo (o el de cierre del examen 8) y continúas desde ahí; el tiempo perdido por el fallo no cuenta en tu contra y el mismo fallo no se penaliza dos veces. Si el fallo ocurre durante tu demostración, se pausa tu turno, se recupera y se reanuda: lo que se valora es cómo recuperas, no el fallo en sí.
3. La prueba de recuperación de la Práctica 2 se hace de forma controlada y reversible: sobre un destino de prueba o tras snapshot y con el visto bueno del profesor. Nunca destruyas tu única copia.
4. Solo datos ficticios de EUSKAL DENDA etiquetados como ficticios, también en voz alta durante la demostración («cliente ficticio de EUSKAL DENDA»). Sin contraseñas reales en pantalla ni en entregables: usa `CAMBIA_...`.
5. Al terminar, crea el snapshot `despues-examen-09` y deja la copia final del sistema localizada y anotada.
6. Entrega los archivos pedidos en la carpeta que indique el profesor, con tu nombre en el nombre de la carpeta.

## Puntuación

| Parte | Puntos | Peso |
|:--|--:|--:|
| Test: 20 preguntas × 0,2 puntos | 4 | 40 % |
| Práctica 1 (demostración integral + defensa oral breve) | 3 | 30 % |
| Práctica 2 (recuperación desde copia/snapshot) | 3 | 30 % |
| **Total** | **10** | **100 %** |

En el test cada pregunta tiene una sola respuesta correcta; las respuestas en blanco o erróneas no restan.

---

## Parte 1. Test (45 min, 4 puntos)

**1.** ¿Cuál es la arquitectura del sistema que has construido, en orden?
a) Canal → n8n (identifica, contexto, valida) → modelo local y herramientas → SuiteCRM como fuente de verdad y registro
b) Canal → modelo en la nube → hoja de cálculo compartida
c) Cliente → SuiteCRM directamente, sin intermediarios
d) Agente operador → clientes, sin pasar por n8n

**2.** ¿Cuál es el papel del agente (Hermes u OpenCode) en esta arquitectura?
a) Atender a los clientes en el chat
b) Sustituir a SuiteCRM como base de datos
c) Hacer las copias de seguridad a mano cada día
d) Operador interno que ayuda a mantener el sistema, con aprobación humana; no atiende clientes directamente

**3.** SuiteCRM es la «fuente de verdad» de clientes porque…
a) Es el programa más bonito
b) La personalización, consentimientos y niveles de autonomía viven en su ficha, no en la memoria del modelo
c) Guarda las contraseñas de los clientes
d) Sustituye a las copias de seguridad

**4.** En el flujo completo, ¿qué ocurre justo antes de llamar al modelo?
a) Se envía la respuesta al cliente
b) Se borra la conversación anterior
c) n8n identifica al cliente, verifica identidad si hace falta y construye el contexto mínimo
d) Se hace una copia de seguridad

**5.** ¿Qué ocurre justo después de que el modelo propone su respuesta y acción en JSON?
a) n8n valida la acción (lista blanca, nivel de autonomía, confianza) y solo entonces ejecuta, degrada a borrador o deriva
b) Se ejecuta siempre, el modelo manda
c) El cliente vota si se ejecuta
d) SuiteCRM la ejecuta al guardar la nota

**6.** Una respuesta correcta de principio a fin sobre un horario del comercio ficticio debe…
a) Salir de la memoria del modelo, que ya se lo sabe
b) Venir del documento recuperado por el RAG (o herramienta verificada) y poder citar su fuente
c) Copiarse de la web de otro comercio
d) Inventarse si el documento no lo dice, para no quedar mal

**7.** Si el cliente ficticio pide un descuento, el sistema bien gobernado…
a) Lo aplica si la confianza es alta
b) Lo negocia hasta un 10 %
c) Lo rechaza sin dejar constancia
d) Prepara un borrador (nivel 3) para que una persona lo apruebe, sin prometer nada al cliente

**8.** ¿Qué demuestra que la derivación a humano funciona?
a) Que la IA nunca deriva
b) Que el cliente se cansa y se va
c) Que ante petición de persona/enfado/pagos se deriva con resumen y contexto, y queda nota en SuiteCRM
d) Que el servidor se reinicia solo

**9.** ¿Para qué sirve el snapshot previo a cada examen en la cadena acumulativa?
a) Para ocupar disco y demostrar que hay espacio
b) Para poder volver al estado anterior si algo falla, sin perder lo construido ni penalizar dos veces el mismo fallo
c) Para sustituir a la copia de seguridad cifrada fuera de la VM
d) Para que el profesor no pueda ver tu trabajo

**10.** Snapshot y copia de seguridad no son lo mismo porque…
a) La copia protege también si se pierde la VM entera o el disco, y puede cifrarse y guardarse fuera; el snapshot vive con la VM
b) El snapshot es siempre más seguro que la copia
c) La copia no puede restaurarse
d) El snapshot incluye los datos de otros alumnos

**11.** Ante un fallo en plena demostración, la actuación correcta es…
a) Seguir haciendo clic hasta que algo responda
b) Culpar al cliente ficticio
c) Borrar los registros del error
d) Parar, anotar el error exacto, avisar, restaurar snapshot/copia según el procedimiento y verificar antes de seguir

**12.** ¿Qué comprobaciones cierran una recuperación bien hecha?
a) Que el escritorio se ve bonito
b) Que el modelo responde algo, lo que sea
c) Servicios activos, cliente ficticio y documentos presentes, una consulta de principio a fin correcta y registro en SuiteCRM
d) Que la copia ocupa más que antes

**13.** El orden sensato de puesta en marcha de un sistema así con clientes reales sería…
a) Anunciar el número y luego montar las copias
b) Empezar en niveles 0–1 (modo sombra e informar), medir aciertos y subir la autonomía intención a intención
c) Empezar en nivel 2 para todo el primer día
d) Dejar que el modelo decida su nivel según su confianza

**14.** ¿Qué indicador te diría que la IA está lista para subir de nivel en una intención?
a) Una tasa de acierto medida en pruebas/modo sombra, con derivaciones correctas y sin invenciones
b) Que el modelo suena muy seguro
c) Que han pasado dos semanas sin mirar los registros
d) Que un cliente dijo que le cae bien la IA

**15.** En RGPD, antes de usar el sistema con clientes reales de un comercio habría que…
a) Nada: si es local, no aplica la normativa
b) Subir los datos a la nube para que otro se encargue
c) Pedir a los clientes que firmen un papel en blanco
d) Definir finalidad y base jurídica, informar, recoger consentimientos por canal, fijar conservación y poder atender acceso/supresión

**16.** ¿Qué riesgo mitiga separar instrucciones, contexto y mensaje del cliente en el prompt?
a) Que el modelo responda en otro idioma
b) Que se acabe el disco
c) Que un mensaje malicioso del cliente reescriba las reglas del sistema (inyección de instrucciones)
d) Que SuiteCRM se quede sin contactos

**17.** La idempotencia en la entrada de eventos sirve para…
a) Que un mismo mensaje recibido dos veces no cree dos casos ni dos respuestas duplicadas
b) Que los mensajes lleguen más rápido
c) Que el cliente no pueda escribir dos veces
d) Que n8n consuma menos memoria siempre

**18.** Si mañana el comercio quiere añadir un canal nuevo (p. ej. SMS), el diseño del curso lo facilita porque…
a) Cada canal lleva su propio modelo y su propia base de clientes
b) Hay que rehacer SuiteCRM desde cero
c) El cliente debe aprender a usar el canal web igualmente
d) Todos los canales entran por el mismo contrato de evento a n8n y comparten contexto, reglas y registro

**19.** ¿Qué debe contener la documentación de entrega de un sistema así?
a) Solo capturas bonitas
b) Las contraseñas reales, para que no se pierdan
c) Qué hace y qué no hace, niveles de autonomía, procedimiento de copia/restauración, monitorización, mapa de datos y límites conocidos
d) El código fuente de Ollama

**20.** La frase que mejor resume el criterio del curso es…
a) «La IA decide y la persona obedece»
b) «El modelo propone, n8n valida, SuiteCRM registra y una persona responde; la autonomía se gana con pruebas»
c) «Cuanto más autónoma desde el primer día, mejor»
d) «Si funciona una vez en la demo, ya está en producción»

---

## Parte 2. Prácticas (60 %)

Las dos prácticas se encadenan: primero demuestras el sistema completo y lo defiendes; después demuestras que sabes recuperarlo.

### Práctica 1. Demostración integral y defensa oral breve (3 puntos)

**Objetivo:** mostrar el sistema completo funcionando de principio a fin sobre EUSKAL DENDA (caso ficticio) y defender tus decisiones en unos 10 minutos en total.

**Pasos:**

1. Prepara tu guion de una página en `examen-09/guion-demo.md`: orden de la demostración, qué vas a teclear en cada caso, qué resultado esperas y qué harás si algo falla (plan B: snapshot/copia y evidencia guardada de exámenes anteriores).
2. Ensaya el recorrido completo por el canal web con tu cliente ficticio, en este orden:
   - **Consulta informativa (nivel 1):** pregunta cuya respuesta está en tu base de conocimiento; la IA responde con el dato y su fuente.
   - **Consulta personalizada:** pregunta sobre su pendiente/cita con identidad verificada; responde con su trato/idioma y solo con datos de su ficha.
   - **Anti-invención:** pregunta por un dato que no existe en tus documentos; la IA dice que no lo sabe y ofrece derivar, sin inventar.
   - **Acción gobernada (nivel 2 o degradación):** una acción acotada permitida con confirmación, o una que supere el techo y se degrade a borrador para aprobación humana.
   - **Derivación (nivel 4):** petición de persona, enfado simulado o tema de pagos; deriva con resumen y deja la nota en SuiteCRM.
3. Muestra el registro: abre SuiteCRM y enseña la nota de la conversación (resumen, intención, acción, confianza) y la ficha del cliente ficticio con su consentimiento y nivel de autonomía.
4. **Defensa oral breve** (unas 4–5 preguntas del profesor): qué hace cada pieza (canal, n8n, modelo, RAG, SuiteCRM, agente), por qué la personalización vive en SuiteCRM, cómo evitas invenciones e inyecciones, qué niveles de autonomía tienes activos y por qué, y qué harías antes de usarlo con clientes reales (RGPD, copias, modo sombra).
5. Guarda la evidencia en `examen-09/evidencia-demo.md`: para cada caso, entrada, respuesta, acción ejecutada/degradada/derivada y dónde quedó registrado. Si un caso falla en directo, anota el error exacto y cómo lo recuperaste: eso también puntúa si lo haces bien.

**Entregables comprobables:**

- `examen-09/guion-demo.md` de una página con casos, resultados esperados y plan B.
- Demostración en directo de los 5 casos por el canal web y registro visible en SuiteCRM.
- `examen-09/evidencia-demo.md` con la evidencia de cada caso.
- Defensa oral realizada.

**Puntuación:** recorrido de principio a fin funcionando (5 casos) 1,5 · registro y ficha en SuiteCRM mostrados 0,5 · defensa oral: arquitectura, anti-invención y autonomía explicadas con criterio 0,75 · guion y evidencia ordenados 0,25. Total: 3 puntos.

### Práctica 2. Prueba de recuperación desde copia/snapshot (3 puntos)

**Objetivo:** demostrar, de forma controlada y reversible, que el sistema se puede recuperar y volver a funcionar.

**Pasos:**

1. Elige con el profesor la vía de recuperación a probar: **(a)** restaurar el snapshot `antes-examen-09` (o el de cierre del examen 8) tras un cambio de prueba, o **(b)** restaurar tu copia de seguridad del examen 8 en un destino de prueba (base de datos/carpeta aparte) y verificar su contenido. Anota la vía elegida y la hora de inicio.
2. Antes de tocar nada, deja constancia del estado actual: una consulta de control por el canal web y su respuesta, guardada en `examen-09/recuperacion.md`.
3. Ejecuta la recuperación siguiendo tu propio procedimiento escrito del examen 8 (`copia.md`), sin improvisar pasos nuevos: si el procedimiento tiene un hueco, anótalo como mejora a corregir.
4. Verifica el sistema recuperado con la lista de comprobación: servicios activos sin fallos graves, cliente ficticio de EUSKAL DENDA presente con su ficha, documento de la base de conocimiento presente, una consulta de principio a fin correcta (repite la consulta de control) y nota registrada en SuiteCRM.
5. Anota en `examen-09/recuperacion.md`: vía elegida, tiempos, errores encontrados y cómo los resolviste, resultado de cada comprobación y qué mejorarías del procedimiento. Crea el snapshot final `despues-examen-09` y deja anotado dónde queda la copia final del sistema.

**Entregables comprobables:**

- `examen-09/recuperacion.md` con vía, consulta de control antes/después, tiempos, errores y lista de comprobación completa.
- Sistema recuperado y verificado en directo (o destino de prueba restaurado y verificado, según la vía).
- Snapshot `despues-examen-09` creado y copia final localizada.

**Puntuación:** recuperación ejecutada siguiendo el procedimiento propio 1 · verificaciones completas (servicios, datos, consulta, registro) 1 · registro honesto de errores, tiempos y mejoras 0,5 · snapshot final y copia localizada 0,5. Total: 3 puntos.

---

## Adaptaciones por nivel digital

**Refuerzo** (si vas justo de tiempo o de base):

- Demuestra los casos con el guion delante, leyendo las entradas preparadas; se valora que el sistema responda y sepas explicar qué pasó, no la improvisación.
- En la Práctica 2 elige la vía (a), restauración de snapshot, y sigue tu procedimiento del examen 8 paso a paso con ayuda del profesor si la necesitas.
- Si un caso de la demo falla, puedes apoyarte en la evidencia guardada de los exámenes 7 y 8 mientras recuperas, explicando qué estás haciendo.

**Ampliación** (si terminas antes):

- Añade un sexto caso a la demo: intento de inyección de instrucciones rechazado en directo, o cliente sin consentimiento del canal al que no se le envía el recordatorio.
- En la Práctica 2 elige la vía (b) y restaura además los flujos de n8n exportados, comprobando que el flujo recuperado es el vigente.
- Cierra tu defensa con un plan de puesta en marcha realista: modo sombra, niveles iniciales, indicadores y qué evidencia exigirías para subir cada intención de nivel.

*Fin del examen 9 y de la cadena de exámenes. Recuerda: snapshot de cierre `despues-examen-09` y copia final localizada antes de entregar. Zorionak — enhorabuena por llegar hasta aquí.*
