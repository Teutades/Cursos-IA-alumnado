# Examen 4 · CRM del comercio con SuiteCRM

**Curso:** Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad (Bizkaia/CECOBI) · 400 h
**Fecha propuesta:** lunes 01/03/2027, sesión de 09:00 a 14:00
**Qué se construye:** sobre tu máquina virtual (VM) de siempre, un CRM SuiteCRM local y privado para **EUSKAL DENDA, comercio ficticio**, con su ficha de cuenta, contactos ficticios y consentimientos registrados por canal. Este CRM será la base del examen 5 (automatización con n8n) y del examen 6 (canales y marketing): lo que hoy dejes mal, lo arrastrarás.

> **Caso ficticio.** EUSKAL DENDA, sus contactos, teléfonos, correos y consentimientos son inventados para el aula y deben llevar la etiqueta **[FICTICIO]** en cada registro y entregable. No uses datos personales reales ni credenciales reales: donde veas `CAMBIA_...`, escribe un valor temporal de práctica que no uses en ningún otro sitio y que **nunca** aparezca en capturas, entregables ni apuntes.

## Qué necesitas del examen anterior

- Tu VM con Debian 13 funcionando, con el agente local y Ollama + Qwen de los exámenes 1–3. Hoy no se reinstala nada de eso: se comprueba que sigue vivo y se construye encima.
- Acceso de administración (`sudo`) a tu VM y espacio libre en disco suficiente para SuiteCRM y su base de datos. Si no lo hay, avisa antes de empezar: no borres trabajo de exámenes anteriores para hacer sitio sin decirlo.
- Tus notas de los exámenes 1–3 (usuarios, servicios `systemd`, permisos). SuiteCRM se apoya en todo eso.
- Si tu VM no arranca o le falta alguna pieza anterior, dilo en los primeros 15 minutos: se restaura tu snapshot o se te da una VM de reserva con el estado equivalente al final del examen 3. Un fallo ya penalizado en un examen anterior no te penaliza otra vez hoy.

## Duración orientativa (sesión de 5 h, descanso incluido)

| Bloque | Hora orientativa | Minutos |
|---|---|---:|
| Arranque, snapshot previo y comprobación de la VM | 09:00–09:20 | 20 |
| Test (20 preguntas) | 09:20–10:05 | 45 |
| Práctica 1 · SuiteCRM instalado y seguro en local | 10:05–11:35 | 90 |
| Descanso | 11:35–12:05 | 30 |
| Práctica 2 · Ficha de EUSKAL DENDA, contactos y consentimientos | 12:05–13:35 | 90 |
| Entrega, snapshot final y cierre | 13:35–14:00 | 25 |
| **Total** | | **300** |

Los tiempos son orientativos dentro de la sesión; el test se recoge a los 45 minutos aunque la práctica se alargue.

## Materiales permitidos

- **Test:** sin IA, sin internet y sin apuntes. Solo el enunciado y algo para escribir. Es la parte que comprueba lo que sabes, no lo que sabes buscar.
- **Prácticas:** libro del alumnado, tus notas, los manuales y scripts del curso (arquitectura local: bloques de SuiteCRM 8 nativo con Apache, PHP y Apache solo en loopback, instalador/cron/API) y tu agente local/Ollama para diagnosticar errores. Si el agente te propone un comando, lo lees antes de ejecutarlo y debes poder explicar qué hace: «me lo dijo la IA» no puntúa.
- El paquete de SuiteCRM lo facilita el profesor en local o se descarga del sitio oficial que él indique ese día. No descargues SuiteCRM de webs de terceros.
- Prohibido: datos reales de clientes, contraseñas que uses fuera del aula, publicar la VM en internet o compartir tu cuenta de administrador con otra persona.

## Normas: snapshot y qué hacer si la VM falla

- **Snapshot previo obligatorio** antes de tocar nada: nombre `antes-examen-04`. Sin snapshot, no se empieza la práctica. Al terminar, snapshot `despues-examen-04`: es tu punto de partida del examen 5.
- Si algo falla: para, anota el error exacto (comando, mensaje, hora) y avisa. No reinstales a ciegas ni borres la VM.
- Si la VM se rompe por un fallo del equipo o de la instalación y no se recupera en un tiempo razonable, se restaura `antes-examen-04` o se usa la VM de reserva, y se te concede el tiempo perdido. Restaurar no resta puntos por sí mismo; lo que se evalúa es el resultado y cómo diagnosticaste.
- El mismo fallo no se penaliza dos veces: si un problema heredado de exámenes anteriores te bloquea hoy y ya te costó puntos entonces, hoy se te da el estado equivalente y sigues.
- Entrega todo con la etiqueta **[FICTICIO]** y sin secretos: una captura con una contraseña visible anula la evidencia de esa captura.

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

1. ¿Para qué sirve principalmente un CRM en un comercio de proximidad?
   - a) Para sustituir la caja registradora y cobrar sin datáfono.
   - b) Para publicar automáticamente en redes sociales sin revisar nada.
   - c) Para registrar clientes, interacciones y seguimiento en un solo sitio consultable.
   - d) Para guardar las contraseñas de la plantilla en una ficha compartida.

2. En SuiteCRM, ¿qué diferencia hay entre una **cuenta** y un **contacto**?
   - a) La cuenta es una persona y el contacto es la empresa donde trabaja.
   - b) Son lo mismo; se duplica el registro por seguridad.
   - c) El contacto solo sirve para proveedores y la cuenta solo para clientes.
   - d) La cuenta representa la organización o comercio y el contacto, a una persona relacionada con ella.

3. Una persona deja su correo para recibir el boletín, pero no marca la casilla de WhatsApp. ¿Qué debes registrar?
   - a) Consentimiento de correo sí; de WhatsApp no. Cada canal se registra por separado.
   - b) Consentimiento para todo: si da el correo, acepta cualquier canal.
   - c) Consentimiento de WhatsApp sí, porque el correo lo incluye.
   - d) Nada: sin WhatsApp no se puede guardar el correo.

4. ¿Por qué en el aula SuiteCRM escucha solo en loopback (127.0.0.1) o en la red interna de prácticas?
   - a) Porque así carga más rápido en el navegador.
   - b) Porque no debe quedar expuesto a internet con datos y claves de práctica.
   - c) Porque SuiteCRM no funciona con direcciones IP.
   - d) Porque loopback hace copias de seguridad automáticas.

5. ¿Qué hace el cron de SuiteCRM que se programa cada minuto como usuario `www-data`?
   - a) Ejecuta los procesos en segundo plano del CRM (colas, tareas programadas, avisos).
   - b) Reinicia Apache cada minuto para que no se caiga.
   - c) Cambia la contraseña del administrador cada minuto.
   - d) Descarga actualizaciones de Debian sin avisar.

6. Al crear usuarios en el CRM de prácticas, ¿qué criterio es correcto?
   - a) Un único usuario administrador compartido por toda la clase, para ir más rápido.
   - b) Cada persona con su usuario y el rol mínimo que necesita; administrador solo para quien administra.
   - c) Todos administradores, porque es solo una práctica.
   - d) Sin usuarios: se entra sin contraseña en local.

7. ¿Qué dato **no** debes guardar en la ficha de un contacto ficticio del examen?
   - a) El canal por el que aceptó recibir mensajes.
   - b) La fecha y el origen del consentimiento.
   - c) Una contraseña real de esa persona «por si hay que entrar en su cuenta».
   - d) Una nota de seguimiento etiquetada [FICTICIO].

8. Encuentras dos contactos ficticios con el mismo correo y distinto nombre. ¿Qué haces?
   - a) Borras uno al azar sin mirar.
   - b) Los dejas: los duplicados no afectan a nada.
   - c) Creas un tercero para desempatar.
   - d) Revisas cuál es el bueno, fusionas o marcas el duplicado y dejas constancia de la decisión.

9. ¿Qué significa «minimización de datos» aplicada a la ficha del comercio?
   - a) Guardar solo los datos necesarios para la finalidad declarada.
   - b) Guardar todos los datos posibles por si sirven algún día.
   - c) Escribir los datos con abreviaturas para que ocupen menos.
   - d) Borrar la ficha cada semana.

10. Una clienta ficticia pide la baja de mensajes de correo. ¿Qué es correcto?
    - a) Registrar la baja con fecha y canal, y dejar de enviarle correos comerciales.
    - b) Seguir enviándole correos si la oferta es muy buena.
    - c) Borrar todo su historial al instante sin registrar nada.
    - d) Cambiarle el correo por otro para que no se entere.

11. ¿Por qué se hace un snapshot de la VM antes del examen?
    - a) Para que la VM vaya más rápida durante la prueba.
    - b) Para compartir la VM con el resto de la clase.
    - c) Para poder volver al estado anterior si algo se rompe, sin perder el trabajo previo.
    - d) Para que el profesor pueda ver tus contraseñas.

12. En los scripts del curso, los archivos de SuiteCRM quedan con permisos 755 en directorios y 644 en archivos, propiedad de `www-data`. ¿Por qué no 777 en todo?
    - a) Porque 777 es un número que Apache no entiende.
    - b) Porque con 777 la base de datos deja de funcionar.
    - c) Porque 777 da escritura a cualquiera: funciona, pero abre la puerta a modificar el código.
    - d) Porque 755 y 644 ocupan menos disco.

13. ¿Qué debe contener como mínimo el registro de un consentimiento para poder demostrarlo?
    - a) Solo el nombre de la persona.
    - b) Quién, para qué canal/finalidad, cuándo, desde dónde y qué texto aceptó.
    - c) Una captura de la pantalla de inicio del CRM.
    - d) La contraseña con la que se registró.

14. La IA local (Ollama + Qwen) te propone un resumen de una nota de seguimiento ficticia. ¿Qué es correcto?
    - a) Pegarlo en el CRM sin leerlo: la IA no se equivoca con textos cortos.
    - b) Usarlo para decidir si a esa persona se le deniega una devolución.
    - c) Subir la nota a una IA externa con el nombre real «para contrastar».
    - d) Revisarlo contra la nota original, corregir lo inventado y registrar que lo revisó una persona.

15. ¿Qué es un **lead** (cliente potencial) frente a un contacto ya cliente?
    - a) Un lead es un cliente que ya ha comprado tres veces.
    - b) Un lead es la copia de seguridad del contacto.
    - c) Un lead es el usuario administrador del CRM.
    - d) Un lead es una persona interesada aún no convertida en cliente; se cualifica antes de tratarla como contacto/cliente.

16. Antes de dar por buena la instalación, ¿qué comprobación es imprescindible?
    - a) Que el fondo de escritorio de la VM sea el del curso.
    - b) Entrar con el usuario administrador de práctica, crear un registro de prueba [FICTICIO] y comprobar que se guarda y se recupera.
    - c) Que SuiteCRM tenga instalados todos los módulos posibles.
    - d) Que la VM responda desde internet.

17. ¿Dónde debe guardarse la contraseña temporal del administrador del CRM de prácticas?
    - a) En un gestor o nota privada tuya, nunca en el entregable ni en capturas; y no reutilizar una real.
    - b) En la descripción de la cuenta EUSKAL DENDA, para no olvidarla.
    - c) En el nombre del snapshot.
    - d) En un correo a toda la clase.

18. Si mañana se quiere automatizar el alta de contactos desde un formulario (examen 5), ¿qué conviene dejar hoy preparado?
    - a) Nada: la automatización se improvisa el día siguiente.
    - b) Campos y criterios claros (qué identifica a un contacto, consentimientos por canal) para no duplicar ni mezclar canales.
    - c) El CRM abierto a internet para que el formulario entre sin claves.
    - d) Todos los contactos como administradores.

19. ¿Qué afirmación sobre copias de seguridad del CRM es correcta?
    - a) El snapshot de la VM sustituye para siempre a cualquier copia de la base de datos.
    - b) Una copia que nunca se ha probado a restaurar es una copia demostrada.
    - c) Solo hay que copiar las capturas de pantalla.
    - d) Hay que copiar base de datos y archivos, y comprobar que la restauración funciona.

20. Un compañero te pide entrar en tu CRM con tu usuario «un momento». ¿Qué respondes?
    - a) Que sí, si promete no tocar nada.
    - b) Que sí, pero solo si te dice su contraseña a cambio.
    - c) Que no: cada persona usa su usuario; si necesita acceso, se le crea uno con su rol.
    - d) Que entre como administrador, que es más cómodo.

---

## Parte B · Prácticas (60 %, 6 puntos)

### Práctica 1 · SuiteCRM local, privado y comprobado (3 puntos)

Instala SuiteCRM sobre tu VM siguiendo el manual/scripts del curso (SuiteCRM 8 nativo con Apache; PHP y Apache solo en loopback; instalador, cron y API). No se trata de teclear de memoria: se trata de seguir el procedimiento, entender cada bloque y dejar evidencia.

- **Paso 1 — Snapshot y punto de partida.** Crea el snapshot `antes-examen-04`. Comprueba y anota: Debian arranca, tu usuario entra con `sudo`, Ollama responde y queda espacio en disco. Si algo de exámenes anteriores falla, avisa ahora.
- **Paso 2 — Paquete verificado.** Obtén el paquete de SuiteCRM facilitado por el profesor o del sitio oficial indicado. Anota versión y origen. Si el profesor facilita una suma de verificación, compruébala y anota el resultado; si no la facilita, escribe «sin suma facilitada» en vez de inventar una.
- **Paso 3 — Instalación.** Despliega SuiteCRM en la VM (directorio y permisos según el manual: propiedad `www-data`, directorios 755, archivos 644; nada de 777 «para que funcione»), con su base de datos y un usuario de base de datos propio de prácticas con privilegios solo sobre esa base. Todas las claves serán del tipo `CAMBIA_...` temporales, distintas de las que uses fuera del aula.
- **Paso 4 — Solo en local.** Apache/PHP deben escuchar solo en loopback o en la red interna de prácticas que indique el profesor. Comprueba desde dónde responde el CRM y anótalo. Si responde desde fuera de ese ámbito, corrígelo antes de seguir.
- **Paso 5 — Instalador y administrador.** Completa el instalador web o por consola según el manual y crea el usuario administrador de práctica. Entra, cambia cualquier clave por defecto si la hubiera y comprueba que puedes salir y volver a entrar.
- **Paso 6 — Cron en marcha.** Programa el cron de SuiteCRM cada minuto como `www-data` según el script del curso y comprueba que queda registrado (archivo en `/etc/cron.d/` o equivalente) sin errores evidentes en el registro que indique el profesor.
- **Paso 7 — Usuarios y roles mínimos.** Crea al menos dos usuarios de práctica con roles distintos: uno de administración (el tuyo) y uno de uso diario con permisos limitados (por ejemplo, ver y editar contactos, sin administrar el sistema). Comprueba entrando con el usuario limitado que no puede hacer lo que no debe.
- **Paso 8 — Prueba de humo y copia.** Crea un registro de prueba etiquetado [FICTICIO], guárdalo, búscalo y ábrelo. Haz una copia de seguridad de la base de datos y de los archivos necesarios según el manual, anota dónde queda y su tamaño. No hace falta restaurar hoy; sí dejarla localizada para el examen 5.

**Entregables comprobables de la Práctica 1**

- Hoja de instalación (1 página): versión y origen del paquete, suma de verificación o «sin suma facilitada», dirección local donde responde el CRM, usuarios creados con su rol (sin contraseñas), estado del cron y ubicación/tamaño de la copia.
- Captura de la pantalla principal de SuiteCRM ya identificado, sin secretos visibles.
- Captura o salida de comandos que muestre permisos/propietario de los archivos y que el servicio escucha solo en local.
- Evidencia de la prueba de humo: el registro [FICTICIO] creado y recuperado.

**Puntuación:** instalación funcional 1,2 · seguridad local (loopback, permisos, claves temporales) 0,8 · usuarios/roles y cron 0,5 · evidencia y copia localizada 0,5. **Total 3.**

### Práctica 2 · Ficha de EUSKAL DENDA, contactos ficticios y consentimientos por canal (3 puntos)

Sobre el CRM de la Práctica 1, construye los datos con los que trabajarás en los exámenes 5 y 6. Todo ficticio, todo etiquetado.

- **Paso 1 — Cuenta del comercio.** Crea la cuenta **«EUSKAL DENDA [FICTICIO]»** con una descripción breve que diga expresamente que es un comercio ficticio de aula, sector y localidad genéricos (sin dirección real de ningún negocio) y datos de contacto de ejemplo (dominio `ejemplo.es`). Nada que pueda confundirse con un comercio real.
- **Paso 2 — Contactos ficticios.** Crea al menos **6 contactos ficticios** relacionados con la cuenta o como clientela potencial, con códigos tipo `CLI-FIC-01`…`CLI-FIC-06`, correos `@ejemplo.es` y teléfonos ficticios claramente de práctica. Varía los casos: clientela habitual, persona nueva interesada (lead), proveedora ficticia y una persona que solo quiere información presencial.
- **Paso 3 — Consentimientos por canal.** Para cada contacto, registra por separado el consentimiento de **correo**, **WhatsApp** y **SMS**: sí/no, fecha, origen (formulario, mostrador, teléfono…) y texto aceptado resumido. Incluye al menos: un contacto con todo sí, uno con solo correo, uno con todo no y uno que dio consentimiento y luego pidió la baja de un canal (registra la baja con su fecha, sin borrar el historial).
- **Paso 4 — Seguimiento.** Crea al menos 2 tareas o notas de seguimiento [FICTICIO] ligadas a contactos concretos, con responsable (usuario de práctica) y fecha. Una de ellas debe ser la revisión de una baja o de un consentimiento dudoso.
- **Paso 5 — Filtro útil y duplicados.** Crea un filtro o vista que responda a una pregunta real del comercio, por ejemplo «contactos con consentimiento de correo vigente». Comprueba que quien pidió la baja no aparece. Revisa si has creado duplicados y, si los hay, resuélvelos dejando constancia.
- **Paso 6 — Resumen asistido con revisión.** Pide a tu IA local un resumen breve de una nota de seguimiento ficticia, revísalo contra el original, corrige lo que invente y guarda en el CRM la versión revisada indicando «resumen asistido por IA, revisado por una persona». Si la IA no está disponible, haz el resumen a mano y anota el fallo: no pierdes puntos por el fallo ya conocido.
- **Paso 7 — Cierre.** Exporta o captura el listado de contactos con sus consentimientos (sin secretos) y crea el snapshot `despues-examen-04`.

**Entregables comprobables de la Práctica 2**

- Captura de la ficha de la cuenta EUSKAL DENDA [FICTICIO].
- Listado de los 6+ contactos con código, canal de consentimiento sí/no por canal y origen/fecha.
- Evidencia de la baja registrada y de que el filtro de «consentimiento vigente» la excluye.
- Las 2 tareas/notas de seguimiento y el resumen revisado con su marca de revisión humana.
- Confirmación del snapshot `despues-examen-04` (nombre y hora).

**Puntuación:** cuenta y contactos ficticios bien etiquetados 0,8 · consentimientos por canal completos y baja trazable 1,0 · seguimiento y filtro correcto 0,6 · resumen revisado y cierre con snapshot 0,6. **Total 3.**

---

## Adaptaciones por nivel digital

- **Refuerzo:** guion paso a paso impreso de la instalación con los comandos del manual ya ordenados; paquete de SuiteCRM ya descargado y verificado por el profesor; plantilla de la hoja de instalación y de la tabla de consentimientos para rellenar; en la Práctica 2 basta con 4 contactos si los consentimientos están completos y la baja bien registrada. El test es el mismo para todo el mundo.
- **Ampliación:** activa y documenta el acceso por API que necesitará n8n en el examen 5 (sin compartir secretos); crea un informe sencillo de contactos por canal de consentimiento; o prueba a restaurar tu copia en una base de datos de prueba y documenta el resultado. La ampliación no suma por encima de 10: sirve para llegar con ventaja al examen 5.

## Antes de entregar, comprueba

- Snapshot `antes-examen-04` creado al empezar y `despues-examen-04` al terminar.
- Ningún dato real, ninguna contraseña visible, todo etiquetado [FICTICIO].
- El CRM responde solo en local y entras con tu usuario; el usuario limitado no administra.
- La baja de un canal está registrada y el filtro la respeta.
