# Examen 5 · Automatización con n8n: del formulario al CRM sin duplicar

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (Bizkaia/CECOBI) · 400 h
**Fecha propuesta:** jueves 11/03/2027, sesión de 09:00 a 14:00
**Qué se construye:** sobre tu VM de siempre, un flujo de **n8n** que recibe el envío de un formulario mediante **webhook**, lo valida y normaliza, lo registra con **idempotencia** (el mismo envío repetido no crea dos registros) y da de alta automática el lead en el **SuiteCRM del examen 4** de **EUSKAL DENDA, comercio ficticio**, respetando los consentimientos por canal. En el examen 6 este flujo recibirá el formulario web/chat simulado de verdad; hoy debe quedar probado con envíos de prueba.

> **Caso ficticio.** EUSKAL DENDA, sus contactos y todos los envíos de prueba son inventados y deben llevar la etiqueta **[FICTICIO]**. Sin datos personales reales ni credenciales reales: los secretos serán valores temporales de práctica del tipo `CAMBIA_...`, guardados donde indique el manual (variables de entorno/credenciales de n8n), nunca escritos en el flujo exportado, en capturas ni en entregables.

## Qué necesitas del examen anterior

- Tu VM con Debian 13, agente local y Ollama + Qwen (exámenes 1–3) y **SuiteCRM local funcionando** con la cuenta EUSKAL DENDA [FICTICIO], contactos y consentimientos por canal (examen 4), idealmente desde tu snapshot `despues-examen-04`.
- Poder entrar en tu SuiteCRM como administrador de práctica y saber qué campo identifica a un contacto (correo/teléfono), porque hoy se busca antes de crear.
- La copia de seguridad del CRM localizada en el examen 4. Hoy se escribe en el CRM por automatización: conviene saber volver atrás.
- Si tu SuiteCRM no arranca o falta alguna pieza anterior, dilo en los primeros 15 minutos: se restaura tu snapshot o se te da una VM de reserva con el estado equivalente al final del examen 4. Un fallo ya penalizado antes no te penaliza otra vez hoy.

## Duración orientativa (sesión de 5 h, descanso incluido)

| Bloque | Hora orientativa | Minutos |
|---|---|---:|
| Arranque, snapshot previo y comprobación de VM + CRM | 09:00–09:20 | 20 |
| Test (20 preguntas) | 09:20–10:05 | 45 |
| Práctica 1 · n8n en marcha y webhook con idempotencia | 10:05–11:35 | 90 |
| Descanso | 11:35–12:05 | 30 |
| Práctica 2 · Alta automática en SuiteCRM y batería de pruebas | 12:05–13:35 | 90 |
| Entrega, snapshot final y cierre | 13:35–14:00 | 25 |
| **Total** | | **300** |

Los tiempos son orientativos dentro de la sesión; el test se recoge a los 45 minutos aunque la práctica se alargue.

## Materiales permitidos

- **Test:** sin IA, sin internet y sin apuntes. Solo el enunciado y algo para escribir.
- **Prácticas:** libro del alumnado, tus notas y entregables del examen 4, los manuales y scripts del curso (n8n nativo fijado en 2.x y servicios `systemd`; contrato único de evento; código de normalizar y decidir sin IA; inserción idempotente en PostgreSQL; SuiteCRM desde n8n: token y alta) y tu agente local/Ollama para diagnosticar. Todo comando o nodo que proponga la IA lo lees y lo sabes explicar antes de activarlo.
- Recuerda el aviso del manual: la vía 100 % nativa fija **n8n 2.x** (n8n 3.x no publica paquete npm; iría en un contenedor). Hoy se trabaja con la versión que indique el profesor según ese criterio, no con «la última que salga».
- Prohibido: exponer el webhook a internet, usar datos reales en las pruebas, pegar secretos en nodos visibles o exportar el flujo con credenciales dentro.

## Normas: snapshot y qué hacer si la VM falla

- **Snapshot previo obligatorio** antes de tocar nada: nombre `antes-examen-05`. Al terminar, snapshot `despues-examen-05`: es tu punto de partida del examen 6.
- Antes de activar el flujo, anota cuántos leads/contactos hay en tu CRM. Sin ese conteo inicial, no podrás demostrar que no has duplicado.
- Si algo falla: para el flujo (desactívalo si está creando registros en bucle), anota el error exacto y la ejecución afectada, y avisa. No borres ejecuciones ni registros para «que parezca que funcionó»: las pruebas fallidas documentadas también puntúan si están diagnosticadas.
- Si la VM o el CRM se rompen y no se recuperan en un tiempo razonable, se restaura `antes-examen-05` o se usa la VM de reserva con el estado equivalente, y se te concede el tiempo perdido. Restaurar no resta puntos por sí mismo.
- El mismo fallo no se penaliza dos veces: un problema heredado ya penalizado no vuelve a costarte puntos hoy.
- Entrega todo etiquetado [FICTICIO] y sin secretos: un flujo exportado con un token dentro anula la evidencia de ese entregable.

## Puntuación total

| Parte | Peso | Puntos |
|---|---:|---:|
| Test (20 preguntas × 0,2) | 40 % | 4 |
| Práctica 1 | 30 % | 3 |
| Práctica 2 | 30 % | 3 |
| **Total** | **100 %** | **10** |

En el test hay una sola respuesta correcta por pregunta y las respuestas en blanco o erróneas no restan.

---

## Parte A · Test (45 minutos, 4 puntos)

1. ¿Qué es un webhook en este contexto?
   - a) Una página web que el comercio actualiza a mano cada mañana.
   - b) Una dirección a la que un sistema envía datos automáticamente cuando ocurre un evento, por ejemplo al enviarse un formulario.
   - c) Un tipo de contraseña para entrar en n8n.
   - d) Un informe semanal de ventas.

2. ¿Qué significa que el alta en el CRM sea **idempotente**?
   - a) Que se hace muy rápido, en menos de un segundo.
   - b) Que la hace siempre la misma persona.
   - c) Que no necesita conexión a la red local.
   - d) Que repetir el mismo envío produce el mismo resultado final: un solo registro, no dos.

3. En el contrato único de evento del curso, ¿para qué sirve la clave de idempotencia (`idempotency_key`)?
   - a) Para identificar de forma única cada envío y detectar repeticiones antes de crear nada.
   - b) Para cifrar el mensaje del cliente.
   - c) Para sustituir a la contraseña del CRM.
   - d) Para ordenar los contactos alfabéticamente.

4. El formulario envía el teléfono como `600 000 001` (ficticio). ¿Qué debe hacer el flujo antes de guardarlo?
   - a) Guardarlo tal cual, con espacios, para no perder información.
   - b) Borrarlo: los teléfonos no se guardan en un CRM.
   - c) Normalizarlo a un formato único tipo E.164 (`+34600000001`) para poder buscar duplicados de forma fiable.
   - d) Añadirle un número aleatorio para hacerlo único.

5. ¿Qué es el campo trampa (*honeypot*) `empresa_web` del formulario del curso?
   - a) El nombre real de la empresa que rellena el formulario.
   - b) Un campo de facturación obligatorio.
   - c) La dirección web del comercio.
   - d) Un campo oculto que una persona no rellena y un bot sí; si viene relleno, el envío se descarta.

6. Antes de crear un lead en SuiteCRM, ¿qué paso evita duplicados de personas distintas envíos?
   - a) Buscar primero por teléfono o correo y crear solo si la búsqueda viene vacía.
   - b) Crear siempre y borrar duplicados una vez al mes.
   - c) Preguntar a la IA si «le suena» esa persona.
   - d) Cambiar el correo añadiendo `+1` en cada alta.

7. ¿Cómo obtiene n8n permiso para escribir en SuiteCRM según los scripts del curso?
   - a) Con la contraseña personal del profesor.
   - b) Sin permiso: la API local no pide nada.
   - c) Con un token OAuth2 obtenido con credenciales de cliente guardadas como secreto, no escritas en el flujo.
   - d) Entrando en la web del CRM y pulsando botones con un robot.

8. Un envío llega sin teléfono válido y sin correo. ¿Qué debe hacer el flujo?
   - a) Crear el lead igual, con datos inventados para rellenar.
   - b) Rechazarlo o dejarlo en error registrado, sin crear un registro inútil en el CRM.
   - c) Guardarlo como contacto administrador.
   - d) Reenviarlo a todos los contactos del CRM.

9. El texto del mensaje dice «BAJA». ¿Qué es correcto?
   - a) Detectarlo, registrar la baja del canal correspondiente y no tratarlo como una alta comercial más.
   - b) Ignorarlo: las bajas solo valen por carta certificada.
   - c) Crear un lead nuevo llamado BAJA.
   - d) Borrar el CRM entero por precaución.

10. ¿Dónde deben vivir los secretos que usa n8n (cliente OAuth2, claves)?
    - a) En el nombre del flujo, para encontrarlos fácil.
    - b) En una nota dentro del CRM visible para todo el mundo.
    - c) En variables de entorno o en el almacén de credenciales de n8n, fuera del flujo exportado.
    - d) En el mensaje de respuesta al formulario.

11. Si el CRM está caído cuando llega un envío, ¿qué diseño es correcto?
    - a) Perder el envío y responder «todo bien» al formulario.
    - b) Crear el lead en otro CRM sin avisar.
    - c) Repetir el envío en bucle infinito hasta que responda.
    - d) Registrar el evento con su estado/error para poder reprocesarlo sin duplicar cuando el CRM vuelva.

12. ¿Qué diferencia hay entre la URL de webhook de **prueba** y la de **producción** en n8n?
    - a) Ninguna: son intercambiables siempre.
    - b) La de prueba solo escucha mientras pruebas en el editor; la de producción funciona con el flujo activo.
    - c) La de producción es pública en internet por defecto.
    - d) La de prueba crea registros reales y la de producción no.

13. ¿Por qué el flujo normaliza y decide **sin IA** en el primer paso, según el diseño del curso?
    - a) Porque la IA local está prohibida en todo el curso.
    - b) Porque n8n no puede llamar a Ollama.
    - c) Porque validar, normalizar y deduplicar son reglas deterministas: deben dar siempre el mismo resultado y poder auditarse.
    - d) Porque así el flujo tarda más y parece más serio.

14. En la tabla de eventos, la inserción usa `ON CONFLICT (idempotency_key) DO NOTHING`. ¿Qué consigue?
    - a) Borra el evento anterior si llega otro parecido.
    - b) Si esa clave ya existía, no inserta un duplicado y el flujo sabe que es una repetición.
    - c) Cifra la clave para que nadie la lea.
    - d) Ordena la tabla por fecha.

15. Una persona rellena el formulario dos veces con **envíos distintos** (distinta clave) y el mismo correo. ¿Qué debe pasar?
    - a) No crear un segundo contacto: la búsqueda previa por correo/teléfono encuentra el existente y se actualiza o se registra la nueva interacción.
    - b) Crear dos contactos: cada envío merece su ficha.
    - c) Borrar el primer contacto y quedarse con el segundo.
    - d) Bloquear a esa persona para siempre.

16. El consentimiento que llega del formulario marca correo sí y WhatsApp no. Al dar el alta, ¿qué se guarda?
    - a) Consentimiento total, porque rellenó el formulario.
    - b) Solo el nombre; los consentimientos ya se pedirán algún día.
    - c) WhatsApp sí, porque es el canal que más vende.
    - d) Cada canal por separado, con origen y fecha, tal como llegó.

17. ¿Qué respuesta debe dar el webhook a un envío válido y procesado?
    - a) Ninguna: el formulario se queda esperando.
    - b) Una respuesta HTTP de éxito clara (por ejemplo 200) sin filtrar datos internos ni secretos.
    - c) La contraseña del CRM, para que el cliente la guarde.
    - d) Un error 500 aunque todo haya ido bien, por seguridad.

18. ¿Por qué no se expone el webhook de prácticas a internet?
    - a) Porque recibiría envíos no controlados y ataques contra un sistema de aula con claves temporales.
    - b) Porque n8n no funciona con internet.
    - c) Porque el formulario del examen 6 es en papel.
    - d) Porque internet borra los flujos automáticamente.

19. Al exportar el flujo para entregarlo, ¿qué hay que revisar?
    - a) Que el flujo tenga muchos nodos, aunque no hagan nada.
    - b) Que el nombre del archivo sea largo.
    - c) Que incluya las contraseñas para que el profesor pueda entrar.
    - d) Que no contenga secretos ni datos reales, y que se entienda qué hace cada bloque.

20. El flujo crea el lead pero no guarda en ningún sitio el identificador que devuelve el CRM. ¿Qué problema crea?
    - a) Ninguno: los identificadores no sirven para nada.
    - b) El CRM se llena el doble de rápido.
    - c) No se puede trazar qué evento creó qué registro ni reprocesar con seguridad si algo falla después.
    - d) n8n deja de funcionar al día siguiente.

---

## Parte B · Prácticas (60 %, 6 puntos)

### Práctica 1 · n8n en marcha y webhook que valida e ignora repeticiones (3 puntos)

Instala y deja funcionando n8n sobre tu VM siguiendo el manual/scripts del curso, y construye la primera mitad del flujo: recibir, validar, normalizar y registrar el evento de forma idempotente. Todavía no escribe en el CRM: eso es la Práctica 2.

- **Paso 1 — Snapshot y conteo inicial.** Crea el snapshot `antes-examen-05`. Comprueba que SuiteCRM responde en local, entra y anota cuántos leads/contactos hay ahora. Anota también que Ollama sigue respondiendo o el fallo conocido, si lo hay.
- **Paso 2 — n8n nativo según el manual.** Instala n8n fijado en 2.x por la vía nativa del manual (o la variante que indique el profesor) y déjalo como servicio `systemd`, escuchando solo en local/red interna de prácticas. Comprueba versión (`n8n --version`) y que el servicio queda activo tras reiniciarlo una vez.
- **Paso 3 — Secretos fuera del flujo.** Prepara las variables/credenciales que necesitarás (por ejemplo, el secreto compartido del webhook si lo usas y, para la Práctica 2, el cliente OAuth2 de SuiteCRM) con valores temporales `CAMBIA_...`, guardados en el entorno del servicio o en el almacén de credenciales de n8n. Ningún secreto debe verse al abrir un nodo.
- **Paso 4 — Webhook de formulario.** Crea el flujo con un nodo Webhook (POST, ruta clara tipo `lead-web`) que acepte el envío del formulario: nombre, teléfono, correo, mensaje, consentimientos por canal, campo trampa `empresa_web` y un identificador de envío (`envio_id`) que servirá para la idempotencia. Activa el flujo y usa la URL de producción local para las pruebas finales, no solo la de prueba del editor.
- **Paso 5 — Normalizar y decidir sin IA.** Con el nodo Code del curso o equivalente explicado por ti: recorta y limita longitudes, normaliza el teléfono a E.164, pasa el correo a minúsculas, descarta si el honeypot viene relleno, detecta «baja/stop» y exige teléfono válido o correo. La salida debe seguir el contrato único de evento: clave de idempotencia, canal, contacto, mensaje, consentimientos por canal y metadatos de origen.
- **Paso 6 — Registro idempotente del evento.** Guarda cada evento en la tabla de eventos (PostgreSQL según el script del curso, con su usuario de privilegios mínimos) usando la clave de idempotencia como clave única e inserción `ON CONFLICT ... DO NOTHING`, o el mecanismo equivalente que indique el profesor si tu VM no tiene PostgreSQL de exámenes anteriores. El flujo debe distinguir «evento nuevo» de «repetición» y responder en consecuencia, sin crear nada dos veces.
- **Paso 7 — Respuesta clara.** El webhook responde éxito a un envío válido, y un error claro (sin datos internos) a un envío inválido. Nada de quedarse colgado.

**Entregables comprobables de la Práctica 1**

- Hoja de automatización (1 página): versión de n8n y cómo quedó como servicio, ruta del webhook local, conteo inicial de leads/contactos del CRM y dónde viven los secretos (sin escribirlos).
- Captura del flujo en n8n con los nodos de webhook, normalización y registro idempotente.
- Evidencia de dos envíos de prueba [FICTICIO] con el **mismo** `envio_id`: el primero se registra como nuevo y el segundo como repetición, con un solo evento guardado.
- Evidencia de un envío inválido (sin teléfono ni correo, o con honeypot relleno) rechazado sin crear evento útil.

**Puntuación:** n8n instalado como servicio y solo en local 0,8 · webhook y normalización según contrato 0,9 · idempotencia demostrada con repetición 0,8 · respuestas y evidencia sin secretos 0,5. **Total 3.**

### Práctica 2 · Alta automática en SuiteCRM y batería de pruebas (3 puntos)

Completa el flujo para que un evento nuevo y válido acabe en tu SuiteCRM del examen 4, y demuéstralo con pruebas que cubran los casos que rompen las automatizaciones de verdad.

- **Paso 1 — Token OAuth2.** Añade el nodo HTTP que obtiene el token de SuiteCRM (API V8, `client_credentials`) usando las credenciales guardadas como secreto. Comprueba que el token se obtiene sin que aparezca escrito en el flujo ni en capturas.
- **Paso 2 — Buscar antes de crear.** Añade la búsqueda previa de leads/contactos por teléfono o correo normalizados. Solo si la búsqueda viene vacía se crea el lead nuevo con nombre, teléfono, correo, origen/canal, mensaje y etiqueta [FICTICIO]; si ya existe, se registra la nueva interacción o se actualiza lo que corresponda sin crear un duplicado.
- **Paso 3 — Consentimientos y baja.** Guarda los consentimientos por canal tal como llegaron (correo/WhatsApp/SMS por separado, con origen y fecha). Si el evento es una baja, registra la baja del canal y no lo trates como alta comercial.
- **Paso 4 — Trazabilidad.** Guarda en el evento el identificador que devuelve el CRM (`crm_id`) y su estado final (procesado/error). Si el CRM falla, el evento queda registrado con su error para reprocesar sin duplicar; no se pierde ni se responde «todo bien» si no lo está.
- **Paso 5 — Batería de pruebas.** Ejecuta y documenta al menos estos casos, todos [FICTICIO]: envío válido nuevo (se crea un lead), repetición con el mismo `envio_id` (no se crea nada nuevo), envío distinto con el mismo correo (no se duplica el contacto), envío con honeypot o inválido (rechazado), y mensaje de baja (baja registrada, sin alta comercial). Anota el conteo de leads/contactos antes y después: debe cuadrar con lo esperado.
- **Paso 6 — Exportación limpia y cierre.** Exporta el flujo en JSON, revísalo y comprueba que no contiene secretos ni datos reales. Deja el flujo activo en local, listo para el examen 6, y crea el snapshot `despues-examen-05`.

**Entregables comprobables de la Práctica 2**

- Captura del flujo completo (webhook → normalizar → evento idempotente → token → buscar → crear/actualizar → registrar resultado).
- Tabla de pruebas con los 5 casos: qué se envió, qué se esperaba, qué pasó y conteos antes/después en el CRM.
- Captura del lead creado automáticamente en SuiteCRM [FICTICIO] con sus consentimientos por canal.
- Archivo JSON del flujo exportado, sin secretos.
- Confirmación del snapshot `despues-examen-05` (nombre y hora).

**Puntuación:** token y búsqueda previa correctos 0,8 · alta sin duplicados con consentimientos por canal 0,9 · trazabilidad y manejo de error/baja 0,6 · batería de pruebas y exportación limpia 0,7. **Total 3.**

---

## Adaptaciones por nivel digital

- **Refuerzo:** n8n ya instalado como servicio por el profesor y tú construyes el flujo; plantilla del contrato de evento y del nodo de normalización para completar huecos; batería de pruebas reducida a 3 casos (válido, repetición con mismo `envio_id`, inválido/honeypot) si están bien documentados. El test es el mismo para todo el mundo.
- **Ampliación:** añade clasificación asistida por la IA local del mensaje (por ejemplo, consulta/pedido/incidencia) con salida JSON validada y revisión humana antes de usarla; o un reintento programado de eventos en error; o aviso interno cuando entra un lead. La ampliación no suma por encima de 10: sirve para llegar con ventaja al examen 6.

## Antes de entregar, comprueba

- Snapshot `antes-examen-05` al empezar y `despues-examen-05` al terminar.
- El mismo envío repetido no crea dos eventos ni dos leads; el conteo final cuadra.
- Ningún secreto en nodos, capturas ni en el JSON exportado; todo [FICTICIO].
- El flujo queda activo solo en local, listo para recibir el formulario del examen 6.
