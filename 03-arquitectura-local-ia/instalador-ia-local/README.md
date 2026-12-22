# Instalador IA local — SuiteCRM + n8n + OpenCode + Ollama + Tailscale

**Versión 1.2.2** (22/12/2026). Un solo script, `instalar-ia-local.sh`,
que deja un servidor Debian/Ubuntu con la arquitectura local funcionando
y accesible desde la red por IP, sin dominios ni tocar nada a mano. Es
idempotente: se puede re-ejecutar y no reinstala lo que ya está ni
cambia las claves ya existentes. Las v1.2.1, v1.2.0 y v1.1.0 quedan guardadas
en `versiones/` por si quieres volver a ellas.

## Cambios en v1.2.2

- **Arreglado «n8n no llega a Ollama»** (fallo real en Debian 13,
  22/12/2026: connect timeout a `host.docker.internal:11434`). Causa:
  el contenedor n8n no va en el bridge por defecto de Docker
  (`172.17.0.0/16`); Compose le creaba una red propia
  (`172.18.0.0/16` en esa máquina) y el tráfico a Ollama venía de esa
  subred, pero la regla ufw solo permitía la del bridge. Ahora la red
  de n8n es explícita y con nombre fijo (`ia-n8n-net`, externa en el
  compose): el script la crea tras instalar Docker —antes que el
  contenedor, también en la primera instalación—, detecta su subred
  real con `docker network inspect` y pone la regla ufw de Ollama
  para esa subred, retirando la provisional del bridge. Tras levantar
  n8n vuelve a detectar la subred del contenedor ya creado (cubre
  contenedores de versiones anteriores en la red por defecto de
  Compose), asegura la regla y comprueba la conexión
  n8n → Ollama de verdad (`/api/version` desde el contenedor),
  avisando si no llega. El actualizador de IP regenera el compose con
  la misma red externa y reasegura red y regla. En re-ejecución el
  contenedor se recrea sobre `ia-n8n-net` conservando volumen, datos
  y claves. Sin cambios en el resto del comportamiento.

## Cambios en v1.2.1

- **Arreglado «ufw: orden no encontrada» en Debian 13** (fallo real
  probando la v1.2.0): ufw estaba instalado, pero vive en
  `/usr/sbin/ufw` y, si el script se lanza desde una sesión root sin
  login (`su` sin guion), el PATH heredado es el de usuario normal,
  sin `/usr/sbin`. Ahora el script fija al principio un PATH completo
  de root (`/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`),
  también en los scripts embebidos de actualizador de IP y copias, así
  ningún comando de `/usr/sbin` (ufw, a2enmod/a2ensite, usermod,
  userdel, sysctl…) depende del PATH de quien lo invoca. Como defensa
  extra, si ufw no estuviera instalado se instala antes de configurar
  el cortafuegos.
- **Dependencias de instalación mínima**: los paquetes base añaden
  `sudo` (un Debian mínimo puede no traerlo y se usa `sudo -u www-data`
  para SuiteCRM), `zstd` (el instalador oficial de Ollama extrae un
  `.tar.zst` y se detiene sin él), `wget`, `git`, `gzip`, `hostname` y
  `procps`. Tras instalarlos se verifica que los comandos clave
  existen y, si no, el script se detiene ahí con mensaje claro en vez
  de morir a mitad. También se comprueba al principio que systemd está
  en marcha, con mensaje claro si no (contenedor, WSL sin systemd).
- Sin cambios de comportamiento: idempotente y las claves existentes
  se conservan sin rotar, como en la v1.2.0.

## Cambios en v1.2.0

- **Las claves se piden**: al principio, el script pregunta por terminal
  (sin eco, con confirmación) cada clave que necesita. Dejar una en
  blanco genera una aleatoria. Sin terminal interactiva, o con
  `--claves-aleatorias`, se generan avisando. En re-ejecuciones no se
  vuelven a pedir ni se rotan las ya guardadas.
- **SuiteCRM en castellano**: instala el paquete oficial es_ES de la
  serie 8.10, lo pone como idioma por defecto (sistema y usuario
  admin) y ajusta formatos de España (fecha d/m/Y, hora H:i, EUR).
  Con `--sin-castellano` se omite.
- **n8n sin pantalla de registro**: la cuenta propietaria se crea con
  el correo y la clave que eliges, preaprovisionada por entorno
  (hash bcrypt), así nadie puede reclamarla en el primer acceso.
  Ojo al matiz en la sección n8n de abajo.

## Qué instala

| Pieza | Cómo | Acceso |
|---|---|---|
| SuiteCRM 8.10.4 | Nativo: Apache + MariaDB + PHP, puerto 80, en castellano | `http://IP/` (usuario `admin`) |
| n8n | Docker, un contenedor, SQLite, volumen persistente | `http://IP:5678/` |
| OpenCode | Binario del usuario + servicio `opencode serve` con contraseña | `http://IP:4096/` y terminal `opencode` |
| Ollama | Servicio systemd, modelo Qwen según hardware | Solo host y n8n (atado al bridge de Docker, `172.17.0.1:11434`) |
| Tailscale | Repo oficial, servicio `tailscaled` | URLs `http://100.x…` cifradas |

Además: detecta la IP LAN y la usa en todas las URLs, te pide las claves
(o las genera si las dejas en blanco) y las guarda en
`/root/credenciales-ia-local.txt` (permisos 600), activa
ufw (solo LAN y Tailscale, **antes** de levantar ningún servicio, para
que no haya ventana de exposición) y deja un actualizador que revisa la
IP al arrancar y cada 5 minutos por si cambia (DHCP): actualiza el
`site_url` de SuiteCRM, el bind y `WEBHOOK_URL` de n8n, las reglas ufw
si cambia la subred y el fichero de credenciales, solo tras verificar
que n8n responde con la nueva IP. SuiteCRM lleva además su worker
Messenger (`suitecrm-messenger.service`, tareas async de la 8.10).

## Requisitos y compatibilidad

- **Debian 11, 12 o 13** o **Ubuntu Server 22.04, 24.04, 25.04 o 25.10**
  (lista explícita; 26.04 solo si Sury publica PHP 8.4 para su codename,
  si no el script se detiene con mensaje claro), amd64 o arm64.
  Otras versiones de Ubuntu (22.10, 23.04…) se rechazan: su PHP queda
  fuera de la matriz de SuiteCRM.
- Acceso root/sudo y salida a internet para descargar paquetes y modelos.
- Disco: cuenta unos 15–30 GB según el modelo que toque (el 9B son 6,6 GB;
  el 27B, 17 GB; el 35B, 22 GB), más SuiteCRM y datos.
- RAM: con menos de 8 GB el modelo será el pequeño y todo irá justo.

Notas honestas por versión:

- **Debian 11** está fuera de soporte desde el 31/08/2026. El script lo
  intenta con los repos residuales (Sury para PHP, Docker, Tailscale) y
  avisa; si alguno ya no publica para bullseye, esa pieza fallará con
  mensaje claro. Recomendado: Debian 12 o 13.
- **PHP**: SuiteCRM 8.10 admite PHP 8.2/8.3/8.4. Se usa el de serie
  cuando encaja y trae todos los paquetes (Debian 12 = 8.2, Ubuntu
  24.04 = 8.3, Ubuntu 25.04/25.10 = 8.4). En Debian 11 (7.4), Ubuntu
  22.04 (8.1) y 26.04 (8.5) va PHP 8.4 versionado desde Sury
  (`packages.sury.org`, que hoy también sirve Ubuntu; el PPA
  `ppa:ondrej/php` está congelado). **Debian 13** también va con Sury
  versionado: trixie no trae `php-imap` y mezclar solo esa extensión
  con el resto oficial es frágil. Antes de instalar se comprueba el
  candidato apt de cada paquete y, tras instalar, que `PHP_VERSION`
  está en 8.2–8.4; si no, el script se detiene con mensaje claro. Si
  Sury/Docker/Tailscale aún no publican para tu codename, su fuente se
  retira y se usa el fallback (paquete de la distro) o se falla claro.
- **MariaDB**: matriz SuiteCRM 10.6/10.11/11.4/11.8. Si la de serie no
  llega (Debian 11 trae 10.5), se añade el repo oficial de MariaDB 11.4.
- **Docker**: en Debian 11 ya no está en la lista soportada de Docker; si
  `docker-ce` no está disponible se usa `docker.io` de la distro.
- La compatibilidad es **por diseño y verificación de fuentes oficiales**
  (21/12/2026), no probada en máquinas reales de cada versión. Pruébalo
  primero en una VM o equipo de pruebas, no directamente en producción.

## Uso

```bash
chmod +x instalar-ia-local.sh
sudo ./instalar-ia-local.sh
```

Con opciones:

```bash
# Con copias diarias y autenticando Tailscale sin intervención:
sudo ./instalar-ia-local.sh --con-copias --tailscale-authkey tskey-auth-XXXX

# Forzando modelo y anunciando la LAN por Tailscale:
sudo ./instalar-ia-local.sh --modelo qwen3.5:9b --tailscale-subnet-router
```

Al terminar imprime el resumen con las URLs. Las claves **no** se imprimen
en el resumen: están en `/root/credenciales-ia-local.txt`.

## Las claves que te pide

Al principio de la instalación, antes de las descargas largas:

1. **Admin de SuiteCRM** (usuario `admin`).
2. **Base de datos de SuiteCRM** (usuario MariaDB `suitecrm`).
3. **Cuenta propietaria de n8n**: correo (por defecto
   `admin@example.com`) y clave (n8n exige mínimo 8 caracteres, una
   mayúscula y un número). Solo si la instancia es nueva: si n8n ya
   tenía datos y owner, no se pide ni se toca.
4. **OpenCode serve** (usuario `opencode`).

Cada clave se pide sin eco en terminal y con confirmación; si no
coinciden o no cumplen el mínimo (8 caracteres, sin espacios ni
comillas ni `$`), se vuelve a pedir. **Dejarla en blanco genera una
aleatoria.** Sin terminal interactiva (p. ej. lanzado desde otro
script) se generan aleatorias avisando, igual que con
`--claves-aleatorias`. Para modo desatendido con claves tuyas, pásalas
por entorno: `CLAVE_ADMIN_SUITECRM`, `CLAVE_BD_SUITECRM`,
`CLAVE_OPENCODE_SERVE`, `EMAIL_N8N_OWNER`, `CLAVE_N8N_OWNER`.
En re-ejecuciones, las claves ya guardadas en
`/etc/ia-local/secretos.env` se conservan: no se piden ni se rotan.

**n8n y su propietaria**: se preaprovisiona por variables de entorno
(`N8N_INSTANCE_OWNER_MANAGED_BY_ENV`, n8n ≥ 2.17) con hash bcrypt de
la clave que elegiste, así no hay pantalla de registro que otro pueda
reclamar. El matiz: n8n reaplica correo y clave en cada arranque y
**bloquea cambiarlos desde la web**. Para liberarla y gestionarla en
la interfaz: borra las líneas `EMAIL_N8N_OWNER`, `CLAVE_N8N_OWNER` y
`HASH_N8N_OWNER` de `/etc/ia-local/secretos.env` y re-ejecuta el
script; el compose se regenera sin esas variables y la cuenta queda
como una normal, con la misma clave.

## SuiteCRM en castellano

Descarga el paquete oficial de idioma **es_ES de la serie 8.10** desde
el repositorio de traducciones de SuiteCRM en SourceForge
(`suitecrmtranslations/8.10/es_ES.zip`, el sitio que enlaza la
documentación oficial; traducciones de la comunidad vía Crowdin) y lo
instala replicando lo que hace el Module Loader con un langpack
(copiar `include/`, `modules/` e `install/` sobre `public/legacy/`),
porque no hay instalador CLI oficial del paquete. Después pone
`es_es` como idioma por defecto en `config_override.php` (bloque
marcado `ia-local-idioma`, re-aplicable sin duplicar), en la
preferencia del usuario admin, y ajusta fecha `d/m/Y`, hora `H:i` y
moneda EUR con separadores españoles. En re-ejecuciones, si el
paquete ya está, solo reaplica la configuración. Si la descarga falla
(SourceForge caído, por ejemplo), avisa, SuiteCRM queda en inglés y
puedes repetir con `SUITECRM_ES_URL=<url-del-zip>` o instalarlo a mano
en Admin > Module Loader y activarlo en Admin > System Settings >
Languages. Alguna etiqueta suelta puede seguir en inglés si la
traducción comunitaria aún no la cubre; si ves claves tipo `LBL_…`,
ejecuta Admin > Repair > Quick Repair and Rebuild.

**Desde n8n**, Ollama está en `http://host.docker.internal:11434`
(el contenedor, en su red propia `ia-n8n-net`, llega al host por
`host-gateway`, que es la IP del bridge de Docker a la que Ollama
está atado; ufw permite el 11434 desde la subred real de esa red,
detectada al instalar). SuiteCRM, desde n8n,
en `http://host.docker.internal/` o por la IP LAN. Ejecuta el script
con `sudo` desde tu usuario normal: OpenCode no corre como root salvo
que pases `--permitir-root-opencode`.

## Modelo según hardware

Tags reales verificados en `ollama.com/library/qwen3.5` (21/12/2026):
la familia Qwen3.5 existe con 0.8b, 2b, 4b, 9b, 27b y 35b (no hay 14b
ni 32b). El script elige:

| Hardware | Modelo principal |
|---|---|
| GPU ≥ 40 GB VRAM | `qwen3.5:35b` |
| GPU ≥ 20 GB VRAM | `qwen3.5:27b` |
| GPU 7–19 GB VRAM | `qwen3.5:9b` |
| GPU 4–6 GB VRAM | `qwen3.5:4b` |
| Sin GPU, RAM ≥ 16 GB | `qwen3.5:9b` en CPU (lento, normal) |
| Sin GPU, RAM 8–15 GB | `qwen3.5:4b` en CPU |
| RAM < 8 GB | `qwen3.5:2b` |

Siempre descarga además `qwen3.5:2b` como clasificador pequeño y
`nomic-embed-text` para embeddings/RAG. Para forzar otro:
`--modelo <tag>` o `MODELO_OLLAMA=<tag>`.

OpenCode queda configurado contra el Ollama local con ese modelo,
permisos en modo pregunta (editar/ejecutar/web) y `sudo` denegado.

## Tailscale

Se instala desde el repo oficial (`pkgs.tailscale.com`) según distro y
codename, con `tailscaled` habilitado.

- **Con authkey** (`--tailscale-authkey` o `TAILSCALE_AUTHKEY`): hace
  `tailscale up` desatendido con el hostname del equipo. Genera la clave
  en la consola de Tailscale → Settings → Keys.
- **Sin authkey**: queda instalado sin autenticar y el resumen indica el
  comando manual: `sudo tailscale up`. La instalación no se bloquea.
- Cuando está autenticado, el resumen y el fichero de credenciales
  muestran también las URLs por Tailscale (`http://100.x/`,
  `:5678`, `:4096`). Si autenticas después, el actualizador de IP las
  refresca solo. El `site_url` de SuiteCRM y el `WEBHOOK_URL` de n8n
  siguen con la IP LAN por diseño (son la URL canónica en local).
- **Subnet router** (`--tailscale-subnet-router`): anuncia la subred LAN
  detectada y activa `ip_forward` persistente, para llegar a toda la red
  local desde fuera. Hay que **aprobar la ruta** en la consola de
  Tailscale (Machines → tu equipo → Subnets) y que la política ACL lo
  permita. Por defecto desactivado.
- **Ollama por Tailscale** solo con `--ollama-tailscale`: Ollama no tiene
  autenticación, así que cualquiera en tu tailnet podría usar tu
  GPU/CPU. Por defecto no se expone: escucha solo en la IP del bridge
  de Docker. Con `--ollama-tailscale` pasa a `0.0.0.0` y ufw lo limita
  a Docker+Tailscale.
- Seguridad: dentro de la LAN el acceso es HTTP sin cifrar (las claves
  viajan en claro por la red local). Por Tailscale el tráfico va cifrado
  extremo a extremo: para acceso remoto, usa siempre las URLs 100.x y
  no abras puertos en el router.

## Cortafuegos

ufw se configura y activa **justo tras detectar la red, antes de
instalar o levantar servicios** (sin ventana en la que n8n quede
expuesto y otro reclame su cuenta owner; y antes de Docker, para que
sus reglas queden consistentes). Entrante denegado por defecto; 22
(SSH), 80, 5678 y 4096 solo desde la subred LAN detectada, desde
`tailscale0` y —el 22— desde la IP de tu sesión SSH actual, para no
cortarte el acceso. 11434 (Ollama) solo desde la subred real de la red Docker de n8n
(`ia-n8n-net`, detectada con `docker network inspect`; no todo
`172.16.0.0/12` ni la subred del bridge, de donde no viene el
tráfico del contenedor), y además Ollama escucha solo en la IP del
bridge de Docker, no en `0.0.0.0`. El puerto de n8n se ata
a la IP LAN (y a la de Tailscale si existe), porque Docker publica
puertos saltándose ufw: el bind es la barrera real.
Con `--sin-cortafuegos` no se toca ufw: 80/5678/4096 quedan abiertos a
quien llegue a la IP, pero Ollama sigue atado al bridge de Docker y
no a la LAN (salvo `--ollama-tailscale`, que con `--sin-cortafuegos`
exige confirmación explícita porque lo abriría sin clave a toda la
red).

## Copias de seguridad

Con `--con-copias`: copia diaria a las 03:30 en `/var/backups/ia-local`
(dump de MariaDB, volumen de n8n —nombre fijo `ia-n8n-data`— y
configuración), rotación de 7 días, con timer systemd. El destino es
`700` y los ficheros `600` (la copia de configuración lleva secretos).
Sin la opción, no se instala nada de copias.

## Actualizar

- **El stack**: re-ejecuta el script; actualiza paquetes y regenera la
  configuración sin tocar datos ni claves. SuiteCRM no se reinstala si ya
  está: para subir de versión usa el procedimiento de actualización de
  SuiteCRM (o fuerza `SUITECRM_VERSION`/`SUITECRM_URL` en una instalación
  nueva).
- **n8n**: `cd /opt/ia-local/n8n && sudo docker compose pull && sudo docker compose up -d`
  (ojo: el actualizador de IP regenera el compose; la imagen es `latest`).
- **Modelos**: `ollama pull qwen3.5:9b` y re-ejecuta con `--modelo` si
  cambias el principal, para que OpenCode apunte al nuevo.

## Desinstalar

```bash
sudo ./instalar-ia-local.sh --desinstalar
```

Pide confirmación y quita: contenedor y volumen de n8n, SuiteCRM
(archivos, BD, cron y worker Messenger), Ollama (servicio, binario y
modelos), OpenCode del
usuario, servicios y actualizador, reglas ufw marcadas `ia-local` y las
credenciales. Tailscale solo se quita si lo instaló este script o si lo
confirmas aparte (logout + paquete; borra también el dispositivo en la
consola web). No quita Apache, MariaDB ni Docker, que son paquetes
compartidos: retíralos a mano si no los usas para otra cosa. Las copias
de `/var/backups/ia-local` se conservan.

## Limitaciones

- HTTP sin cifrar en LAN (ver Tailscale arriba). No expongas estos
  puertos a internet abriendo el router.
- Si la IP LAN cambia, hay una ventana de hasta 5 minutos hasta que el
  actualizador sincroniza URLs y binds. Mejor: reserva la IP en el DHCP
  del router.
- OpenCode `serve` va con la contraseña que elegiste (o generada) y usuario `opencode`;
  quien tenga esa clave puede pedirle que ejecute cosas como tu usuario
  (con los permisos en modo pregunta configurados). Trátala como una
  clave de acceso al servidor.
- El usuario objetivo entra en el grupo `docker` (equivalente práctico
  a root en esa máquina). Si no te conviene, sácalo con
  `sudo gpasswd -d usuario docker`.
- Sin GPU, el modelo 9B en CPU es lento para OpenCode; el clasificador
  2B y los flujos deterministas de n8n siguen siendo ágiles.

## Fuentes verificadas (21–22/12/2026)

- SuiteCRM 8.10.4 y matriz PHP 8.2–8.4 / MariaDB 10.6–11.8:
  suitecrm.com y docs.suitecrm.com (instalador CLI `suitecrm:app:install`).
- Idioma es_ES: docs.suitecrm.com (Installing and Updating Languages)
  y repositorio SourceForge `suitecrmtranslations`, carpeta `8.10`
  (paquete del 30/11/2026); traducciones comunitarias vía Crowdin.
- Owner de n8n por entorno: documentación de n8n
  (`N8N_INSTANCE_OWNER_MANAGED_BY_ENV`, desde 2.17, hash bcrypt).
- Sury `packages.sury.org` (Debian y Ubuntu; PPA ondrej congelado).
- OpenCode V2: opencode.ai (instalador `/v2/install`, config
  `providers`/`permissions`, `serve` puerto 4096, `OPENCODE_PASSWORD`).
- Ollama: ollama.com (instalador oficial, `OLLAMA_HOST`,
  `OLLAMA_CONTEXT_LENGTH`) y tags `qwen3.5:*` / `nomic-embed-text`.
- n8n: docs.n8n.io (imagen `docker.n8n.io/n8nio/n8n`, `N8N_WEBHOOK_URL`,
  `N8N_SECURE_COOKIE=false` para HTTP en LAN, owner en primer acceso).
- Docker: docs.docker.com (repo oficial, `host-gateway`).
- Tailscale: pkgs.tailscale.com y documentación de subnet routers.
