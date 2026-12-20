# Examen 6 · Canales y marketing: formulario/chat, contenido con IA revisado y métricas

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (Bizkaia/CECOBI) · 400 h
**Fecha propuesta:** viernes 19/03/2027, sesión de 09:00 a 14:00
**Qué se construye:** el cierre de la cadena. Sobre tu VM de siempre conectas un **formulario web y un chat simulado** al flujo de n8n del examen 5, de modo que cada envío acabe en el SuiteCRM de **EUSKAL DENDA, comercio ficticio** (examen 4) sin duplicar; preparas **contenido de campaña asistido por tu IA local con revisión editorial humana**; y calculas e interpretas las **métricas básicas de una campaña ficticia**. Nada se publica en canales reales ni se envía a personas reales: todo ocurre en local y simulado.

> **Caso ficticio.** EUSKAL DENDA, su clientela, la campaña, los precios, las fechas y las métricas son inventados para el aula y deben llevar la etiqueta **[FICTICIO]** en cada página, pieza y hoja de cálculo. Sin datos personales reales ni credenciales reales: donde veas `CAMBIA_...`, usa un valor temporal de práctica que nunca aparezca en entregables ni capturas.

## Qué necesitas de los exámenes anteriores

- Tu VM con Debian 13, agente local y Ollama + Qwen (exámenes 1–3); **SuiteCRM local** con EUSKAL DENDA [FICTICIO] y consentimientos por canal (examen 4); **flujo de n8n activo** con webhook, validación, idempotencia y alta automática en el CRM (examen 5), idealmente desde tu snapshot `despues-examen-05`, y el JSON limpio que exportaste.
- Saber la ruta local de tu webhook y qué campos espera el contrato de evento (nombre, teléfono, correo, mensaje, consentimientos, honeypot, `envio_id`).
- Si el flujo o el CRM no arrancan, dilo en los primeros 15 minutos: se restaura tu snapshot o se te da una VM de reserva con el estado equivalente al final del examen 5. Un fallo ya penalizado antes no te penaliza otra vez hoy.

## Duración orientativa (sesión de 5 h, descanso incluido)

| Bloque | Hora orientativa | Minutos |
|---|---|---:|
| Arranque, snapshot previo y comprobación de la cadena completa | 09:00–09:20 | 20 |
| Test (20 preguntas) | 09:20–10:05 | 45 |
| Práctica 1 · Formulario web y chat simulado conectados | 10:05–11:35 | 90 |
| Descanso | 11:35–12:05 | 30 |
| Práctica 2 · Contenido asistido por IA revisado y métricas de campaña ficticia | 12:05–13:35 | 90 |
| Entrega, snapshot final y cierre de la cadena | 13:35–14:00 | 25 |
| **Total** | | **300** |

Los tiempos son orientativos dentro de la sesión; el test se recoge a los 45 minutos aunque la práctica se alargue.

## Materiales permitidos

- **Test:** sin IA, sin internet y sin apuntes. Solo el enunciado y algo para escribir.
- **Prácticas:** libro del alumnado, tus notas y entregables de los exámenes 4 y 5, los manuales y scripts del curso (formulario mínimo seguro; contrato único de evento; código de normalizar y decidir sin IA) y tu IA local (Ollama + Qwen) para borradores de contenido. Todo texto que genere la IA pasa por tu revisión editorial antes de darlo por bueno: entregar texto de IA sin revisar no puntúa como contenido.
- El profesor facilitará el enunciado de la campaña ficticia (producto/servicio, público, oferta y fechas **ficticias** ya fijadas) y, si procede, una tabla de métricas ficticias de partida. Lo que no esté en ese enunciado no se inventa: ni precios, ni plazos, ni «miles de clientes satisfechos».
- Prohibido: publicar en redes o webs reales, enviar mensajes a números/correos reales, conectar WhatsApp/SMS reales, usar datos de clientela real o exponer tu VM a internet.

## Normas: snapshot y qué hacer si la VM falla

- **Snapshot previo obligatorio** antes de tocar nada: nombre `antes-examen-06`. Al terminar, snapshot `despues-examen-06`, cierre de la cadena de exámenes.
- Antes de conectar el formulario, anota el conteo de leads/contactos del CRM. Al final debe cuadrar con tus envíos de prueba: ni uno más (duplicados) ni uno menos (envíos perdidos).
- Si algo falla: anota el error exacto y en qué eslabón está (formulario → webhook → n8n → CRM), y avisa. No borres registros ni ejecuciones para disimular: un fallo diagnosticado y documentado puntúa más que un «funciona» sin evidencia.
- Si la VM, n8n o el CRM se rompen y no se recuperan en un tiempo razonable, se restaura `antes-examen-06` o se usa la VM de reserva con el estado equivalente, y se te concede el tiempo perdido. Restaurar no resta puntos por sí mismo.
- El mismo fallo no se penaliza dos veces: un problema heredado ya penalizado no vuelve a costarte puntos hoy.
- Todo etiquetado [FICTICIO] y sin secretos en páginas, capturas ni hojas de cálculo.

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

1. En el formulario de captación, ¿cómo deben venir las casillas de consentimiento comercial?
   - a) Marcadas por defecto, para que casi nadie las desmarque.
   - b) Ocultas, para no asustar a la clientela.
   - c) Una sola casilla para todos los canales a la vez.
   - d) Sin marcar, separadas por canal y con un texto claro de qué se acepta en cada una.

2. ¿Qué campos debe pedir el formulario mínimo seguro del curso?
   - a) Todos los posibles: fecha de nacimiento, DNI y dirección completa «por si acaso».
   - b) Solo los necesarios para responder a la consulta y registrar el consentimiento: nombre, un medio de contacto, mensaje y consentimientos.
   - c) Únicamente la contraseña de la persona.
   - d) Ninguno: el formulario se envía vacío y ya se preguntará.

3. El chat simulado de la tienda responde con ayuda de IA. ¿Qué debe quedar claro para quien lo usa?
   - a) Nada: conviene que parezca una persona.
   - b) Que es la persona dueña escribiendo en directo.
   - c) Que es un asistente automático/simulado, qué puede hacer y cómo pedir atención humana.
   - d) Que sus respuestas son contratos vinculantes.

4. La IA local redacta un anuncio y añade un precio y una fecha que no estaban en el enunciado de la campaña. ¿Qué haces en la revisión editorial?
   - a) Los quitas o los sustituyes por los datos del enunciado: nada inventado se publica como real.
   - b) Los dejas: un precio concreto vende más.
   - c) Cambias el precio por otro inventado más bajo.
   - d) Añades «oferta irrepetible» para reforzar.

5. Una campaña ficticia tiene 2.000 impresiones y 50 clics. ¿Cuál es el CTR?
   - a) 40 %.
   - b) 2,5 %.
   - c) 0,025 %.
   - d) 50 %.

6. De 50 clics salen 10 leads en el CRM. ¿Qué es la tasa de conversión a lead?
   - a) Leads entre impresiones: 10/2.000.
   - b) Clics entre leads: 50/10.
   - c) Leads entre clics: 10/50 = 20 %.
   - d) Impresiones entre clics: 2.000/50.

7. El gasto ficticio de la campaña es 100 € y se consiguen 10 leads. ¿Cuál es el coste por lead?
   - a) 10 € por lead.
   - b) 1.000 € por lead.
   - c) 0,10 € por lead.
   - d) No se puede calcular con esos datos.

8. ¿Qué conclusión **no** puedes sacar de unas métricas ficticias de una semana con pocos datos?
   - a) Que el CTR calculado es el que es con esos números.
   - b) Que conviene seguir midiendo antes de decidir.
   - c) Que un canal trajo más leads que otro en esa simulación.
   - d) Que la campaña causará seguro un aumento de ventas reales el mes que viene.

9. ¿Para qué sirve etiquetar el origen de cada envío (por ejemplo, campaña y canal en los metadatos)?
   - a) Para que el formulario pese más.
   - b) Para sustituir al consentimiento.
   - c) Para saber de qué canal/campaña vino cada lead y poder medir sin adivinar.
   - d) Para enviar mensajes a quien no dio consentimiento.

10. Una persona escribió por el chat simulado pero no dio consentimiento de correo. ¿Qué es correcto?
    - a) Atender su consulta y registrarla; no añadirla a envíos comerciales por correo.
    - b) Añadirla al boletín: si escribió, quiere de todo.
    - c) Borrar su consulta sin responder.
    - d) Vender su correo a otro comercio.

11. ¿Qué es una revisión editorial del contenido asistido por IA?
    - a) Pulsar «publicar» cuanto antes.
    - b) Cambiar solo el color del texto.
    - c) Pedir a la IA que se revise a sí misma y fiarse.
    - d) Comprobar hechos, precios, fechas, tono y promesas contra el enunciado, corregir y dejar constancia de quién aprobó.

12. En el formulario, ¿por qué cada campo lleva su etiqueta visible (`label`) y mensajes de error claros?
    - a) Para que sea usable y accesible: se entiende qué se pide y qué hay que corregir.
    - b) Por decoración.
    - c) Para que el bot rellene mejor el honeypot.
    - d) Porque así el webhook recibe más datos.

13. ¿Qué hace el campo trampa `empresa_web` en el formulario conectado a n8n?
    - a) Si viene relleno, el envío se trata como bot y se descarta sin crear lead.
    - b) Guarda el nombre de la empresa cliente.
    - c) Activa el consentimiento de WhatsApp.
    - d) Traduce el formulario a otro idioma.

14. Al probar el formulario, envías dos veces seguidas el mismo envío (doble clic). ¿Qué debe pasar en el CRM?
    - a) Dos leads idénticos.
    - b) Ningún lead: el segundo envío anula el primero.
    - c) Un lead bloqueado como administrador.
    - d) Un solo lead: la idempotencia del examen 5 absorbe la repetición.

15. ¿Qué afirmación sobre segmentar envíos es correcta?
    - a) Se envía a todo el CRM y ya se disculpará uno si molesta.
    - b) Solo se envía a quien tiene consentimiento vigente de ese canal, y se respeta la baja registrada.
    - c) Se envía sobre todo a quien pidió la baja, para recuperarlo.
    - d) La segmentación sustituye al consentimiento.

16. Quieres comparar dos textos de anuncio (A/B) en la simulación. ¿Qué es correcto?
    - a) Cambiar a la vez texto, precio, público y canal, y atribuir el resultado al texto.
    - b) Quedarte con el que más te gusta sin mirar datos.
    - c) Cambiar una sola cosa cada vez, medir con la misma métrica y anotar el tamaño de la muestra.
    - d) Declarar ganador con 3 clics de diferencia en un día.

17. La IA propone el titular «El mejor comercio de Bizkaia, garantizado». ¿Qué problema tiene?
    - a) Ninguno: suena muy bien.
    - b) Es demasiado corto.
    - c) Le falta un emoji.
    - d) Es una afirmación no demostrada y una promesa que el comercio no puede garantizar: se reescribe con hechos del enunciado.

18. ¿Qué debe mostrar el formulario tras enviarse correctamente?
    - a) La lista de contactos del CRM.
    - b) Un error aunque haya ido bien, para que la persona reintente.
    - c) Una confirmación clara de recepción y qué pasará después, sin datos internos.
    - d) La contraseña del webhook.

19. En la hoja de métricas, ¿por qué se dejan las fórmulas visibles en vez de pegar solo resultados?
    - a) Para que la hoja ocupe más.
    - b) Porque así se puede comprobar cómo se calculó cada cifra y corregir un dato sin rehacerlo todo.
    - c) Porque las fórmulas sustituyen a los datos.
    - d) Para ocultar los datos ficticios.

20. Al cerrar la cadena formulario → n8n → CRM, ¿qué comprobación final es la que vale?
    - a) Que la página del formulario sea bonita.
    - b) Que el conteo de leads del CRM cuadre con los envíos de prueba, sin duplicados ni pérdidas, y cada lead conserve origen y consentimientos.
    - c) Que la IA haya escrito mucho texto.
    - d) Que la VM responda desde internet.

---

## Parte B · Prácticas (60 %, 6 puntos)

### Práctica 1 · Formulario web y chat simulado conectados a n8n y al CRM (3 puntos)

Construye el canal de entrada sobre tu VM y conéctalo al flujo del examen 5. Todo en local: la página se sirve en tu VM o se abre como archivo local que llama al webhook local, según indique el profesor.

- **Paso 1 — Snapshot y conteo inicial.** Crea el snapshot `antes-examen-06`. Comprueba la cadena: SuiteCRM responde, el flujo de n8n está activo y un envío de prueba [FICTICIO] llega al CRM. Anota el conteo inicial de leads/contactos.
- **Paso 2 — Formulario mínimo seguro.** Crea la página del formulario a partir del formulario mínimo seguro del curso, adaptada a EUSKAL DENDA [FICTICIO]: nombre, teléfono, correo, mensaje con límites de longitud, etiquetas visibles en cada campo, casillas de consentimiento **sin marcar y separadas por canal** (correo, WhatsApp, SMS) con texto claro, campo trampa `empresa_web` oculto y aviso breve de para qué se usan los datos y de que es una simulación de aula.
- **Paso 3 — Conexión con el webhook.** Al enviar, la página manda los datos en JSON al webhook local de tu flujo (ruta del examen 5), incluyendo origen/campaña en los metadatos y un `envio_id` por envío. Muestra confirmación clara si va bien y error comprensible si falla, sin datos internos. Nada de secretos en el código de la página.
- **Paso 4 — Chat simulado.** Añade un chat simulado sencillo (en la misma página o en otra local) que deje claro que es un asistente automático de simulación, recoja nombre/contacto/mensaje y consentimientos con las mismas reglas, y envíe el mismo contrato de evento a n8n indicando canal `chat-simulado`. Si usas la IA local para una respuesta de cortesía, debe ser genérica, sin inventar precios ni compromisos, y ofrecer atención humana. No conectes ningún servicio real de mensajería.
- **Paso 5 — Pruebas de canal.** Documenta al menos: envío válido por formulario (lead creado con origen y consentimientos), doble envío/repetición (un solo lead), envío con honeypot o datos inválidos (rechazado, sin lead), envío por chat simulado (lead o interacción registrada con su canal) y un caso sin consentimiento comercial (consulta registrada, sin alta en envíos). Anota conteos antes/después: deben cuadrar.

**Entregables comprobables de la Práctica 1**

- Archivo(s) HTML del formulario y del chat simulado, sin secretos y etiquetados [FICTICIO].
- Capturas del formulario y del chat, con consentimientos separados sin marcar.
- Tabla de pruebas de canal con los 5 casos y conteos antes/después en el CRM.
- Captura en SuiteCRM de un lead llegado por formulario y otro (o su interacción) por chat simulado, con origen y consentimientos por canal.

**Puntuación:** formulario seguro y accesible con consentimientos correctos 1,0 · conexión al webhook y respuestas claras 0,7 · chat simulado transparente y con el mismo contrato 0,6 · pruebas y conteos que cuadran sin duplicados 0,7. **Total 3.**

### Práctica 2 · Contenido asistido por IA con revisión editorial y métricas de campaña ficticia (3 puntos)

Con el enunciado de campaña ficticia que facilite el profesor, produce el contenido y mide la campaña simulada. La IA propone; tú respondes de lo que entregas.

- **Paso 1 — Borradores con IA local.** Pide a tu Ollama + Qwen al menos 3 piezas breves para la campaña [FICTICIO]: por ejemplo, texto para el formulario/página, mensaje corto para un canal con consentimiento y guion de respuestas del chat simulado. Guarda el prompt usado y la salida tal cual, sin retocar, como evidencia del borrador.
- **Paso 2 — Revisión editorial.** Revisa cada pieza contra el enunciado: hechos, producto, precio, fechas y condiciones solo si están en el enunciado; fuera promesas no demostrables («el mejor», «garantizado», cifras inventadas); tono adecuado para un comercio de proximidad; llamada a la acción que lleve al formulario de la Práctica 1; etiqueta [FICTICIO] visible. Entrega la versión final de cada pieza con los cambios marcados o listados y quién la aprobó (tú, como persona revisora). Nada se publica en canales reales.
- **Paso 3 — Segmento con consentimiento.** Define a quién se enviaría la pieza de canal según tu CRM: solo contactos con consentimiento vigente de ese canal, excluyendo bajas. Comprueba con un filtro cuántos contactos ficticios cumplen el criterio y anótalo; no envíes nada de verdad.
- **Paso 4 — Métricas de la campaña ficticia.** En una hoja de cálculo, con los datos ficticios facilitados y/o los de tus pruebas, calcula con fórmulas visibles: impresiones, clics, CTR, leads, tasa de conversión a lead y, si hay gasto ficticio, coste por lead. Separa por canal si los datos lo permiten. Etiqueta la hoja como [FICTICIO] y no pegues solo resultados: las fórmulas deben poder comprobarse.
- **Paso 5 — Interpretación honesta.** Escribe 5–8 líneas: qué canal funcionó mejor en la simulación y con qué cifra, qué no puedes concluir (muestra pequeña, datos ficticios, causalidad no demostrada) y qué medirías o cambiarías en la siguiente iteración cambiando una sola cosa cada vez.
- **Paso 6 — Cierre de la cadena.** Deja la página, el flujo y el CRM en local y funcionando, exporta de nuevo el flujo si lo has tocado (sin secretos) y crea el snapshot `despues-examen-06`.

**Entregables comprobables de la Práctica 2**

- Dossier de contenido: prompt y borrador de IA, versión final de las 3 piezas con cambios listados y aprobación de la persona revisora, todo [FICTICIO].
- Evidencia del segmento: criterio de consentimiento y número de contactos ficticios que lo cumplen, con bajas excluidas.
- Hoja de métricas [FICTICIO] con fórmulas visibles (CTR, conversión a lead, coste por lead si procede).
- Interpretación escrita de 5–8 líneas con límites y siguiente iteración.
- Confirmación del snapshot `despues-examen-06` (nombre y hora).

**Puntuación:** borradores y evidencia de prompt 0,5 · revisión editorial que elimina lo inventado y aprueba con constancia 1,0 · segmento solo con consentimiento vigente 0,5 · métricas con fórmulas correctas 0,6 · interpretación honesta y cierre 0,4. **Total 3.**

---

## Adaptaciones por nivel digital

- **Refuerzo:** plantilla del formulario con la estructura ya montada para completar textos y consentimientos; chat simulado reducido a un segundo formulario con aspecto de chat; enunciado de campaña con las 3 piezas ya esbozadas para revisar en vez de generar desde cero; hoja de métricas con las columnas creadas y tú escribes las fórmulas. El test es el mismo para todo el mundo.
- **Ampliación:** prueba A/B simulada de dos titulares cambiando una sola cosa y comparando con la misma métrica; respuestas del chat asistidas por IA local con validación de salida y derivación a humano ante baja o queja; o panel sencillo de métricas por canal. La ampliación no suma por encima de 10.

## Antes de entregar, comprueba

- Snapshot `antes-examen-06` al empezar y `despues-examen-06` al terminar.
- Formulario y chat crean registros sin duplicar y el conteo final cuadra; consentimientos separados, sin marcar y respetados.
- Ninguna pieza de contenido afirma precios, fechas o promesas que no estén en el enunciado; todo [FICTICIO] y nada publicado en real.
- Métricas con fórmulas visibles e interpretación que no promete lo que los datos no dicen.
