# Examen 1 — Instalar el sistema operativo: Debian 13 en máquina virtual

- **Curso:** IA Comercio de Proximidad (400 h, sesiones de 5 h, 09:00–14:00)
- **Fecha propuesta:** jueves 28/01/2027
- **Qué se construye:** la máquina virtual base de todo el curso, con Debian 13 instalado, un usuario de trabajo, red funcionando, sistema actualizado y snapshot de seguridad. Sobre esta misma máquina se instalará el agente (examen 2) y el modelo local (examen 3).
- **Caso de trabajo:** EUSKAL DENDA (**caso ficticio**, usado solo como ejemplo de comercio).

## Qué se necesita del examen anterior

Nada: es el primer examen de la cadena. Se parte de una **máquina limpia**, sin máquina virtual previa. Solo necesitas el equipo del aula, la imagen ISO de Debian 13 que facilite el profesor y tus apuntes.

## Duración orientativa (sesión de 5 h, 09:00–14:00)

| Bloque | Tiempo orientativo |
|:--|:--|
| Arranque, normas y reparto de la ISO | 15 min |
| Test (20 preguntas) | 45 min |
| Práctica 1: instalación de Debian 13 en la VM | 90 min |
| Descanso (incluido en la sesión) | 30 min |
| Práctica 2: usuario, red, actualizaciones y snapshot | 90 min |
| Entrega, comprobación y cierre | 30 min |
| **Total** | **300 min (5 h)** |

## Materiales permitidos

- Libro del alumnado, apuntes propios y los manuales/scripts del curso facilitados por el profesor.
- La ISO de Debian 13 y el hipervisor instalado en el equipo del aula.
- No se permite usar cuentas personales, datos reales de clientes ni credenciales reales. Donde haga falta una contraseña de práctica, usa el patrón `CAMBIA_...` que indique el profesor en clase y cámbiala por una tuya que no compartas ni escribas en el entregable.

## Normas

- **Snapshot previo:** como se parte de máquina limpia, antes de empezar comprueba que no existe una VM tuya anterior con el mismo nombre; si existe, avisa al profesor antes de borrar nada. Al terminar, dejarás el snapshot de seguridad que pide la práctica 2: es el punto de restauración para el examen 2.
- **Si la VM falla:** avisa al profesor, anota el mensaje de error exacto y qué estabas haciendo. Si hay que restaurar o reinstalar, se hace sin penalizar dos veces el mismo fallo: se valora lo que demuestres saber hacer, no que la máquina haya fallado.
- No compartas contraseñas con compañeros ni las escribas en archivos de entrega.
- Guarda los entregables con tu nombre o código de alumno/a según indique el profesor.

## Puntuación

- **Test: 40 %** — 4 puntos en total, **0,2 puntos por pregunta** acertada. Las respuestas en blanco o erróneas no restan.
- **Prácticas: 60 %** — 6 puntos en total, **3 puntos por práctica**.
- **Total del examen: 10 puntos.**

---

## Parte A — Test (20 preguntas, 45 min)

Marca una sola opción correcta en cada pregunta.

1. **¿Para qué sirve trabajar en una máquina virtual en este curso?**
   - a) Para no necesitar sistema operativo
   - b) Para construir el sistema en un entorno aislado y poder restaurarlo si algo falla
   - c) Para que el ordenador vaya más rápido
   - d) Para compartir contraseñas con la clase

2. **¿Qué es un snapshot de la máquina virtual?**
   - a) Una captura de pantalla del escritorio
   - b) Una copia de los documentos del comercio
   - c) Un punto de restauración del estado de la VM en un momento dado
   - d) Un programa antivirus

3. **Antes de instalar desde una ISO descargada, ¿qué comprobación es recomendable?**
   - a) Verificar su suma de comprobación (checksum) frente a la publicada por el proyecto
   - b) Cambiarle el nombre al archivo
   - c) Abrirla con un editor de texto
   - d) Comprimirla en un ZIP

4. **¿Qué significa que el disco virtual sea de tamaño dinámico?**
   - a) Que cambia de letra automáticamente
   - b) Que no se puede ampliar nunca
   - c) Que se borra al apagar
   - d) Que ocupa en el equipo anfitrión solo el espacio que va usando, hasta el máximo asignado

5. **En la instalación de Debian, ¿por qué se crea un usuario normal además de root?**
   - a) Para que haya dos contraseñas iguales
   - b) Para trabajar a diario sin privilegios totales y usar `sudo` solo cuando hace falta
   - c) Porque root no puede iniciar sesión nunca
   - d) Para instalar dos sistemas a la vez

6. **¿Qué hace el comando `sudo`?**
   - a) Ejecuta un comando con privilegios de administrador, previa autenticación
   - b) Apaga la máquina virtual
   - c) Actualiza la lista de paquetes sin instalar nada
   - d) Muestra la dirección IP

7. **¿Cuál es la diferencia entre `apt update` y `apt full-upgrade`?**
   - a) Son el mismo comando
   - b) `apt update` instala el sistema y `apt full-upgrade` lo borra
   - c) `apt update` refresca la lista de paquetes disponibles y `apt full-upgrade` instala las actualizaciones
   - d) `apt full-upgrade` solo actualiza el navegador

8. **¿Para qué sirve el paquete `unattended-upgrades` según los manuales del curso?**
   - a) Para instalar juegos automáticamente
   - b) Para compartir la VM en red
   - c) Para cambiar la zona horaria
   - d) Para aplicar automáticamente las actualizaciones de seguridad

9. **¿Qué zona horaria se configura en los scripts del curso?**
   - a) Europe/Madrid
   - b) UTC sin excepciones
   - c) America/New_York
   - d) La del país del fabricante del equipo

10. **¿Qué comando muestra las direcciones IP de las interfaces de red?**
    - a) `hostnamectl`
    - b) `ip a`
    - c) `timedatectl`
    - d) `journalctl`

11. **La VM tiene IP pero no resuelve nombres como `debian.org`. ¿Qué falla probablemente?**
    - a) El snapshot
    - b) El usuario sudo
    - c) La zona horaria
    - d) La resolución DNS

12. **En modo NAT, la red de la VM…**
    - a) Queda expuesta directamente a internet sin cortafuegos
    - b) No puede salir a internet nunca
    - c) Sale a internet a través del equipo anfitrión, sin ser visible directamente desde fuera
    - d) Solo funciona con cable

13. **¿Qué política de entrada aplica el cortafuegos `ufw` en los manuales del curso?**
    - a) Permitir todo por defecto
    - b) Denegar por defecto y permitir solo los puertos necesarios
    - c) Denegar también la salida a internet
    - d) No usar cortafuegos

14. **¿Por qué no se deben usar credenciales reales en las prácticas?**
    - a) Porque el entorno es de aprendizaje y una filtración o captura expondría cuentas reales
    - b) Porque Debian no acepta contraseñas reales
    - c) Porque el profesor las necesita para corregir
    - d) Porque así la VM arranca antes

15. **¿Qué diferencia hay entre un snapshot y una copia de seguridad (backup)?**
    - a) Ninguna, son lo mismo
    - b) El snapshot es siempre más seguro que el backup
    - c) El backup solo sirve para fotos
    - d) El snapshot depende del disco de la VM; el backup es una copia independiente que sobrevive si se pierde la VM

16. **Tras actualizar el kernel, ¿qué conviene hacer para que el cambio entre en vigor?**
    - a) Borrar el usuario
    - b) Hacer un snapshot y seguir sin reiniciar nunca
    - c) Reiniciar la VM y comprobar que arranca bien
    - d) Reinstalar Debian

17. **¿Qué comando permite ver el estado de un servicio de systemd?**
    - a) `systemctl status <servicio>`
    - b) `apt status <servicio>`
    - c) `ip status <servicio>`
    - d) `ufw status <servicio>`

18. **Un directorio con permisos 750 significa que…**
    - a) Todo el mundo puede leer y escribir
    - b) El propietario puede leer, escribir y entrar; el grupo puede leer y entrar; el resto, nada
    - c) Solo root puede entrar
    - d) Es un archivo ejecutable para todos

19. **Si la VM deja de arrancar tras un cambio, ¿cuál es el primer paso correcto en este curso?**
    - a) Borrar la VM y empezar de cero sin avisar
    - b) Compartir la contraseña en clase para que otro lo mire
    - c) Seguir instalando cosas encima
    - d) Anotar el error, avisar al profesor y restaurar el snapshot previo si se indica

20. **¿Qué debe contener la ficha de entrega de este examen?**
    - a) Tu contraseña de usuario
    - b) Datos reales de clientes de tu comercio
    - c) Nombre de la VM, usuario creado, IP, versión de Debian y nombre del snapshot, sin contraseñas
    - d) Solo una captura de pantalla sin texto

---

## Parte B — Prácticas encadenadas (60 %)

### Práctica 1 — Instalar Debian 13 en la máquina virtual (3 puntos)

Construyes la VM base sobre la que trabajarás todo el curso.

- **Paso 1:** crea una máquina virtual nueva con el nombre que indique el profesor (por ejemplo `ia-comercio-<tu-codigo>`), con los recursos que se indiquen en el aula (orientativo: 2–4 CPU virtuales, 8 GB de RAM si el equipo lo permite y disco dinámico de 60 GB, pensando en el agente y el modelo local de los exámenes 2 y 3).
- **Paso 2:** arranca desde la ISO de Debian 13 facilitada e instala el sistema: idioma y teclado en castellano, zona horaria Europe/Madrid, nombre de equipo `srv-local` (o el que indique el profesor) y red activada.
- **Paso 3:** crea tu usuario de trabajo (sin datos personales innecesarios) con contraseña propia que no compartas; deja root con contraseña distinta o bloqueado según indique el profesor, con tu usuario en el grupo sudo.
- **Paso 4:** completa la instalación, retira la ISO del arranque y comprueba que la VM arranca desde su disco y que puedes iniciar sesión.

**Entregables comprobables:**

- La VM arranca y muestra la pantalla de inicio de sesión / sesión iniciada con tu usuario.
- En la ficha de entrega: nombre de la VM, RAM y disco asignados, nombre de equipo y usuario creado (sin contraseñas).
- Salida de `cat /etc/os-release` guardada o mostrada al profesor, donde se vea Debian 13.

### Práctica 2 — Red, actualizaciones, cortafuegos y snapshot de seguridad (3 puntos)

Sobre la VM de la práctica 1, la dejas actualizada, comprobada y protegida con un punto de restauración.

- **Paso 1:** comprueba la red: anota la IP con `ip a`, comprueba la salida con `ping` a la puerta de enlace o a un destino que indique el profesor y la resolución de nombres (por ejemplo `ping debian.org` o `getent hosts debian.org`).
- **Paso 2:** actualiza el sistema con `sudo apt update` y `sudo apt full-upgrade -y`, instala las herramientas base de los manuales que indique el profesor (por ejemplo `curl`, `git`, `jq`, `ufw`, `unattended-upgrades`) y activa las actualizaciones de seguridad automáticas.
- **Paso 3:** configura el cortafuegos `ufw`: denegar entrada por defecto, permitir salida y permitir solo SSH (22/tcp) si el profesor lo indica; muestra `sudo ufw status verbose`.
- **Paso 4:** reinicia la VM, comprueba que arranca y que la red sigue funcionando, apágala correctamente (o déjala como indique el profesor) y crea el snapshot de seguridad con el nombre `examen-01-base-ok` (o el que indique el profesor).

**Entregables comprobables:**

- Ficha de entrega completada: IP de la VM, resultado de las pruebas de red y DNS, zona horaria (`timedatectl`), estado de `ufw` y nombre exacto del snapshot.
- El snapshot `examen-01-base-ok` existe en el hipervisor y la VM arranca tras el reinicio.
- Ninguna contraseña escrita en la ficha ni en archivos de la VM.

## Adaptaciones por nivel digital

- **Refuerzo:** guion paso a paso impreso con capturas de cada pantalla del instalador; trabajar en pareja para la instalación (cada uno en su VM); el profesor valida cada hito (VM creada, sesión iniciada, red OK) antes de seguir. El test y las prácticas son los mismos.
- **Ampliación (si terminas antes):** activa SSH con clave en lugar de contraseña, documenta en la ficha qué puertos quedan abiertos y por qué, y prueba a restaurar el snapshot en una copia de la VM para comprobar que el punto de restauración funciona.
