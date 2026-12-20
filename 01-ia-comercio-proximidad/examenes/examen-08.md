# Examen 8 — Seguridad y operación

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (400 h, sesiones de 5 h, 09:00–14:00)
**Fecha propuesta:** jueves 08/04/2027
**Qué se construye:** la capa de seguridad y operación del sistema que ya tienes en tu VM: tratamiento de datos conforme al RGPD, copias de seguridad con restauración probada, monitorización básica y gobierno de la autonomía (niveles 0–4) con derivación a humano.
**Caso de trabajo:** EUSKAL DENDA, **comercio ficticio** creado para el curso. Todos sus datos, clientes y documentos son inventados y deben etiquetarse como ficticios en cada entregable.

> Sin datos personales ni credenciales reales: usa clientes ficticios y marcadores del tipo `CAMBIA_...` donde haga falta un valor de ejemplo. Nunca escribas una contraseña real en un entregable.

## Qué necesitas del examen anterior

Tu misma VM acumulativa, tal como quedó tras el examen 7 (snapshot `despues-examen-07`), con:

- Debian 13, agente operador interno, Ollama + Qwen en local, SuiteCRM y n8n operativos.
- Canal web funcionando y base de conocimiento (RAG con pgvector o alternativa documentada) respondiendo con reglas anti-invención.
- Cliente ficticio con ficha de personalización, consentimiento y derivación probados.
- Localizado el snapshot de cierre del examen 7.

Si algo no arranca al empezar, avisa al profesor antes de tocar nada: se restaura el snapshot de partida y no se penaliza dos veces el mismo fallo.

## Duración orientativa (sesión de 5 h = 300 min, descanso incluido)

| Bloque | Minutos |
|:--|--:|
| Arranque, comprobación de la VM y snapshot previo | 15 |
| Test (20 preguntas) | 45 |
| Práctica 1: copias de seguridad y restauración probada | 90 |
| Descanso | 30 |
| Práctica 2: RGPD, monitorización y niveles de autonomía | 90 |
| Entrega, snapshot de cierre y recogida | 30 |
| **Total** | **300** |

## Materiales permitidos

- Tu VM y todo lo construido en exámenes anteriores.
- El libro del alumnado (en especial el módulo de ética y seguridad) y los manuales/scripts de arquitectura local del curso.
- Tus apuntes y entregables anteriores.
- Documentación oficial en línea de las herramientas y textos normativos públicos (RGPD/LOPDGDD), si el centro lo permite ese día.

No está permitido: compartir respuestas del test, usar datos reales de clientes, ni subir datos del caso a servicios externos de IA.

## Normas

1. **Snapshot antes de empezar:** crea un snapshot de tu VM con nombre `antes-examen-08` y anota la hora. Sin snapshot no se empieza la práctica. En este examen el snapshot es además tu red de seguridad para la prueba de restauración.
2. **Si la VM falla:** para, anota qué estabas haciendo y el mensaje de error exacto, y avisa al profesor. Se restaura el snapshot previo (o el de cierre del examen 7) y continúas desde ahí; el tiempo perdido por el fallo no cuenta en tu contra y el mismo fallo no se penaliza dos veces.
3. La prueba de restauración se hace **sin destruir tu sistema**: se restaura en una base de datos o carpeta de prueba, o sobre la VM solo tras el snapshot y con el visto bueno del profesor.
4. Solo datos ficticios de EUSKAL DENDA etiquetados como ficticios. Las claves de cifrado de copias se referencian como `CAMBIA_...`, nunca con su valor real.
5. Al terminar, crea el snapshot `despues-examen-08`: es tu punto de partida para el examen 9.
6. Entrega los archivos pedidos en la carpeta que indique el profesor, con tu nombre en el nombre de la carpeta.

## Puntuación

| Parte | Puntos | Peso |
|:--|--:|--:|
| Test: 20 preguntas × 0,2 puntos | 4 | 40 % |
| Práctica 1 | 3 | 30 % |
| Práctica 2 | 3 | 30 % |
| **Total** | **10** | **100 %** |

En el test cada pregunta tiene una sola respuesta correcta; las respuestas en blanco o erróneas no restan.

---

## Parte 1. Test (45 min, 4 puntos)

**1.** Según el RGPD, ¿qué es un «dato personal»?
a) Solo el DNI y la contraseña
b) Solo los datos que el cliente publica en redes sociales
c) Toda información sobre una persona identificada o identificable (nombre, teléfono, correo, historial de compras…)
d) Los datos de empresas, aunque no haya personas detrás

**2.** ¿Qué principio del RGPD dice que solo deben tratarse los datos necesarios para la finalidad?
a) Minimización de datos
b) Publicidad de datos
c) Conservación indefinida
d) Duplicación preventiva

**3.** Para enviar mensajes comerciales por WhatsApp a un cliente, la base que se trabaja en el curso es…
a) Que el cliente haya entrado una vez en la tienda
b) Que el número aparezca en una guía pública
c) Que la IA lo considere oportuno
d) El consentimiento del cliente para ese canal y esa finalidad, registrado en su ficha

**4.** Un cliente ejerce su derecho de supresión («derecho al olvido»). ¿Qué debe poder hacer el comercio?
a) Ignorarlo si el cliente debe dinero
b) Localizar sus datos (ficha, notas, conversaciones, copias según el procedimiento) y borrarlos o anonimizarlos, dejando constancia
c) Borrar solo su nombre y conservar todo lo demás identificado
d) Pedirle que lo solicite por burofax sí o sí

**5.** ¿Por qué ayuda que la IA corra en local (Ollama en tu VM) a cumplir el RGPD?
a) Porque el RGPD no se aplica a sistemas locales
b) Porque los datos se borran solos cada noche
c) Porque los datos no salen a un tercero, se reduce la superficie de exposición y se controla dónde están
d) Porque así no hace falta consentimiento

**6.** ¿Qué datos **no** deben inyectarse nunca en el prompt de personalización?
a) El idioma preferido
b) El trato (tú/usted)
c) La cita pendiente
d) Datos sensibles: salud, ideología, datos bancarios completos o documentos de identidad

**7.** Una copia de seguridad que nunca se ha restaurado es…
a) Una esperanza, no una copia verificada: solo la restauración probada demuestra que sirve
b) Suficiente si el archivo es grande
c) Válida si se hizo con un script conocido
d) Mejor que una probada, porque no se ha «gastado»

**8.** ¿Qué debe incluir la copia del sistema del curso para poder reconstruirlo?
a) Solo el fondo de escritorio
b) Las bases de datos (SuiteCRM y PostgreSQL/n8n), los archivos subidos, los flujos exportados y la configuración, cifrada si sale de la máquina
c) Solo los flujos de n8n
d) Solo el modelo de Ollama, que es lo que más ocupa

**9.** ¿Para qué se cifra la copia antes de sacarla del servidor/VM?
a) Para que ocupe menos
b) Para que restaure más rápido
c) Para cumplir el horario de copias
d) Para que, si el soporte se pierde o lo roban, nadie pueda leer los datos de clientes

**10.** La regla «3-2-1» de copias dice, en esencia…
a) 3 contraseñas, 2 usuarios, 1 administrador
b) Copiar cada 3 días, 2 veces, 1 hora
c) 3 copias, en 2 soportes distintos, 1 de ellas fuera del sitio principal
d) 3 servidores idénticos en la misma sala

**11.** ¿Qué comprueba un vistazo de monitorización básico como el del manual (`systemctl --failed`, estado de servicios, disco, memoria, `ollama ps`, registros recientes)?
a) Que los servicios clave están activos y sin errores graves, y que quedan disco y memoria suficientes
b) Que el comercio vende más que el mes pasado
c) Que los clientes están contentos
d) Que el modelo ha aprendido cosas nuevas

**12.** Ollama, PostgreSQL, Redis y los paneles internos deben escuchar…
a) En todas las interfaces, para que sea cómodo
b) Solo en local (loopback) o tras el proxy/VPN, nunca expuestos a internet sin protección
c) En un puerto aleatorio cada día
d) Solo por wifi de invitados

**13.** Nivel 0 de autonomía («observar») significa que la IA…
a) Responde a los clientes sin supervisión
b) Ejecuta acciones reversibles con confirmación
c) Prepara borradores para aprobación humana
d) Clasifica y resume sin responder al cliente (modo sombra)

**14.** Nivel 1 («informar») permite a la IA…
a) Hacer descuentos y reembolsos
b) Borrar registros de clientes
c) Responder con datos verificados obtenidos de una herramienta (horarios, estado de pedido, cita pendiente)
d) Cambiar precios del catálogo

**15.** Nivel 2 («actuar con reglas») permite…
a) Ejecutar acciones acotadas y reversibles (reservar/mover cita, crear caso, enviar recordatorio) con confirmación del cliente y validación en n8n
b) Enviar campañas a toda la base de clientes
c) Acceder a datos de otro cliente si lo pide amablemente
d) Ejecutar código que proponga el modelo

**16.** Un descuento, un reembolso o un compromiso comercial corresponden al nivel…
a) 1: se informan y se aplican solos
b) 3: la IA prepara el borrador y una persona aprueba antes de enviar
c) 2: se ejecutan con confirmación del cliente
d) 0: se observan en silencio

**17.** Nivel 4 («derivar») se activa cuando…
a) El cliente pregunta el horario
b) La confianza es alta y la intención es conocida
c) Es lunes por la mañana
d) El cliente pide una persona, está enfadado, el tema es legal/sanitario/de pagos o la confianza es baja

**18.** El «techo efectivo» de autonomía de una acción es…
a) El nivel más alto que el modelo proponga
b) Siempre el nivel 4
c) El mínimo entre el nivel de la intención, el nivel máximo del cliente y el nivel global activado en el flujo
d) Lo que decida el cliente en cada mensaje

**19.** Si el modelo propone una acción fuera de la lista blanca (p. ej. borrar un registro), n8n debe…
a) Ejecutarla si la confianza es alta
b) Descartarla, registrar el intento y, en su caso, degradar a borrador o derivar
c) Pedir al cliente que la confirme
d) Guardarla para ejecutarla de noche

**20.** ¿Qué debe quedar registrado tras cada conversación atendida por la IA?
a) Una nota en SuiteCRM con resumen, intención, acción ejecutada o derivada y confianza
b) Solo las conversaciones que salieron mal
c) La contraseña del cliente, por si acaso
d) Nada: registrar es contrario al RGPD en todos los casos

---

## Parte 2. Prácticas (60 %)

Las dos prácticas se encadenan: la segunda deja el sistema gobernado y vigilado sobre la copia probada en la primera.

### Práctica 1. Copia de seguridad y restauración probada (3 puntos)

**Objetivo:** demostrar que puedes reconstruir el sistema: copia completa, cifrada si sale de la VM, y restauración verificada sin destruir tu instalación.

**Pasos:**

1. Revisa el script de copia del manual del curso y adáptalo a tu VM: volcado de la base de datos de SuiteCRM, volcado de PostgreSQL (n8n y, si la usas, la tabla de documentos del RAG), archivos subidos a SuiteCRM, flujos de n8n exportados y configuración relevante (p. ej. Caddyfile si lo tienes). Las claves se referencian con `CAMBIA_...` en los entregables.
2. Ejecuta la copia y comprueba que los archivos existen, tienen tamaño razonable y fecha de hoy. Anota en `examen-08/copia.md` qué contiene cada archivo y cuánto ocupa.
3. Cifra el paquete de copia (o documenta cómo se cifraría antes de sacarlo de la VM, con la clave guardada fuera de la copia) y define la rotación: cuántas copias se conservan y cuándo se borran las viejas.
4. **Restauración probada:** restaura en un destino de prueba (base de datos con otro nombre, p. ej. `suitecrm_prueba`, o carpeta temporal) sin pisar tu sistema. Comprueba al menos: que la restauración termina sin errores, que existe tu cliente ficticio de EUSKAL DENDA y que un flujo o documento del examen 7 está presente.
5. Programa la copia periódica (cron o temporizador systemd) en un horario razonable y deja constancia del comando y la hora elegida. Si no puedes activarla en la VM de examen, deja el archivo de programación creado y explica cómo se activaría.
6. Escribe en `examen-08/copia.md` el procedimiento de restauración completo, paso a paso, como si lo fuera a seguir otra persona a las 3 de la mañana: dónde está la copia, cómo se descifra (sin escribir la clave), cómo se restaura cada pieza y cómo se verifica que el sistema volvió.

**Entregables comprobables:**

- `examen-08/copia.md` con contenido de la copia, tamaños, rotación, cifrado y procedimiento de restauración.
- Script de copia adaptado en `examen-08/backup.sh` (sin claves reales).
- Evidencia de la restauración de prueba en `examen-08/restauracion-prueba.md`: comandos usados, salida relevante y comprobaciones (cliente ficticio y documento/flujo presentes).
- Programación periódica creada o documentada.

**Puntuación:** copia completa de las piezas del sistema 1 · cifrado y rotación definidos 0,5 · restauración probada con comprobaciones 1 · procedimiento escrito y programación periódica 0,5. Total: 3 puntos.

### Práctica 2. RGPD, monitorización y gobierno de la autonomía (3 puntos)

**Objetivo:** dejar el sistema operable y gobernado: datos tratados con criterio RGPD, salud vigilada y autonomía por niveles con derivación que funciona.

**Pasos:**

1. **Mapa de datos RGPD** en `examen-08/rgpd.md`: qué datos personales trata tu sistema (ficha, notas, conversaciones, copias), con qué finalidad, dónde están, cuánto se conservan y quién accede. Incluye cómo atenderías una solicitud de acceso y una de supresión de un cliente ficticio, y qué datos quedan fuera del prompt siempre.
2. **Revisión de exposición:** comprueba qué servicios escuchan y en qué interfaz (p. ej. `ss -tlnp` o equivalente) y anota en `examen-08/monitorizacion.md` que Ollama, bases de datos y paneles internos no quedan expuestos a internet; si algo lo está, corrígelo o documenta la corrección. Revisa también que no haya contraseñas reales en tus flujos, scripts ni entregables (sustituye por `CAMBIA_...`).
3. **Monitorización:** ejecuta el vistazo de salud del manual (servicios fallidos, estado de caddy/n8n/ollama y los que tengas, disco, memoria, modelo cargado, errores recientes en el registro) y guarda la salida resumida e interpretada en `examen-08/monitorizacion.md`: qué está bien, qué vigilarías y qué harías si un servicio aparece caído.
4. **Gobierno de la autonomía:** documenta en `examen-08/autonomia.md` la tabla de niveles 0–4 aplicada a tu comercio ficticio (qué intenciones van en cada nivel y con qué control), el techo efectivo (mínimo entre intención, cliente y nivel global) y el «interruptor» para bajar la autonomía de todo el sistema de golpe.
5. **Prueba de derivación y degradación** por el canal web, con evidencia en `examen-08/autonomia.md`: (a) una acción de nivel 2 con cliente de techo 1 que se degrada a borrador y no se ejecuta; (b) una petición de nivel 4 (persona, enfado o pagos) derivada con nota en SuiteCRM que incluya resumen y contexto; (c) un intento de acción prohibida (p. ej. borrar un registro o descuento directo) descartado o convertido en borrador, nunca ejecutado.

**Entregables comprobables:**

- `examen-08/rgpd.md` con mapa de datos, finalidades, conservación, acceso/supresión y datos fuera del prompt.
- `examen-08/monitorizacion.md` con exposición de servicios revisada y vistazo de salud interpretado.
- `examen-08/autonomia.md` con tabla de niveles aplicada, techo efectivo, interruptor global y las 3 pruebas con su resultado.
- Snapshot `despues-examen-08` creado.

**Puntuación:** mapa RGPD y derechos 0,75 · exposición y secretos revisados 0,5 · monitorización ejecutada e interpretada 0,75 · niveles 0–4, degradación y derivación probadas 1. Total: 3 puntos.

---

## Adaptaciones por nivel digital

**Refuerzo** (si vas justo de tiempo o de base):

- Parte del script de copia del manual sin reescribirlo: adáptalo solo en rutas y nombres, y restaura únicamente la base de datos de SuiteCRM en la de prueba.
- Usa la plantilla de mapa de datos del material de aula y completa la tabla de niveles con los ejemplos del manual aplicados a EUSKAL DENDA.
- Puedes consultar los scripts del curso paso a paso; se valora que la restauración funcione y sepas explicarla, no memorizar comandos.

**Ampliación** (si terminas antes):

- Añade a la copia una comprobación automática de integridad (suma de verificación) y un aviso si la copia falla o no se genera.
- Define una alerta sencilla de monitorización (p. ej. disco por encima de un umbral o servicio caído) y documenta a quién avisa y cómo.
- Propón, con datos de tus pruebas, qué intención subirías de nivel y qué evidencia exigirías antes de hacerlo.

*Fin del examen 8. Recuerda: snapshot de cierre `despues-examen-08` antes de entregar.*
