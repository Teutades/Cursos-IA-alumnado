# Instalador IA local — SuiteCRM + n8n + OpenCode + Ollama + Tailscale

Un solo script, `instalar-ia-local.sh`, que deja un servidor Debian/Ubuntu
con la arquitectura local funcionando y accesible desde la red por IP,
sin dominios ni tocar nada a mano. Es idempotente: se puede re-ejecutar
y no reinstala lo que ya está ni cambia las claves ya generadas.

## Qué instala

| Pieza | Cómo | Acceso |
|---|---|---|
| SuiteCRM 8.10.4 | Nativo: Apache + MariaDB + PHP, puerto 80 | `http://IP/` (usuario `admin`) |
| n8n | Docker, un contenedor, SQLite, volumen persistente | `http://IP:5678/` |
| OpenCode | Binario del usuario + servicio `opencode serve` con contraseña | `http://IP:4096/` y terminal `opencode` |
| Ollama | Servicio systemd, modelo Qwen según hardware | Solo host y n8n (atado al bridge de Docker, `172.17.0.1:11434`) |
| Tailscale | Repo oficial, servicio `tailscaled` | URLs `http://100.x…` cifradas |

Además: detecta la IP LAN y la usa en todas las URLs, genera las claves
y las guarda en `/root/credenciales-ia-local.txt` (permisos 600), activa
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

Al terminar imprime el resumen con las URLs. Las claves **no** se imprimen:
están en `/root/credenciales-ia-local.txt`.

**n8n**: la cuenta propietaria se crea en el primer acceso web a
`http://IP:5678/` (n8n permite preaprovisionarla por variables de entorno
con hash bcrypt, pero eso bloquea la gestión del propietario en la
interfaz; por eso el script no lo fuerza).

**Desde n8n**, Ollama está en `http://host.docker.internal:11434`
(el contenedor llega al host por `host-gateway`, que es la IP del
bridge de Docker a la que Ollama está atado). SuiteCRM, desde n8n,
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
cortarte el acceso. 11434 (Ollama) solo desde la subred concreta del
bridge de Docker (no todo `172.16.0.0/12`), y además Ollama escucha
solo en la IP de ese bridge, no en `0.0.0.0`. El puerto de n8n se ata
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
- OpenCode `serve` va con contraseña generada y usuario `opencode`;
  quien tenga esa clave puede pedirle que ejecute cosas como tu usuario
  (con los permisos en modo pregunta configurados). Trátala como una
  clave de acceso al servidor.
- El usuario objetivo entra en el grupo `docker` (equivalente práctico
  a root en esa máquina). Si no te conviene, sácalo con
  `sudo gpasswd -d usuario docker`.
- Sin GPU, el modelo 9B en CPU es lento para OpenCode; el clasificador
  2B y los flujos deterministas de n8n siguen siendo ágiles.

## Fuentes verificadas (21/12/2026)

- SuiteCRM 8.10.4 y matriz PHP 8.2–8.4 / MariaDB 10.6–11.8:
  suitecrm.com y docs.suitecrm.com (instalador CLI `suitecrm:app:install`).
- Sury `packages.sury.org` (Debian y Ubuntu; PPA ondrej congelado).
- OpenCode V2: opencode.ai (instalador `/v2/install`, config
  `providers`/`permissions`, `serve` puerto 4096, `OPENCODE_PASSWORD`).
- Ollama: ollama.com (instalador oficial, `OLLAMA_HOST`,
  `OLLAMA_CONTEXT_LENGTH`) y tags `qwen3.5:*` / `nomic-embed-text`.
- n8n: docs.n8n.io (imagen `docker.n8n.io/n8nio/n8n`, `N8N_WEBHOOK_URL`,
  `N8N_SECURE_COOKIE=false` para HTTP en LAN, owner en primer acceso).
- Docker: docs.docker.com (repo oficial, `host-gateway`).
- Tailscale: pkgs.tailscale.com y documentación de subnet routers.
