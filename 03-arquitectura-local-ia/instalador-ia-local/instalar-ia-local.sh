#!/usr/bin/env bash
# =============================================================================
# instalar-ia-local.sh — Instalador de IA local para servidor Debian/Ubuntu
#
# Instala y deja funcionando, accesible desde la red local por IP:
#   · SuiteCRM 8 nativo (Apache + MariaDB + PHP)          -> http://IP/
#   · n8n en Docker (un contenedor, SQLite, volumen)       -> http://IP:5678/
#   · OpenCode (terminal + servicio "opencode serve")      -> http://IP:4096/
#   · Ollama con modelo Qwen elegido según el hardware     -> solo local/Docker
#   · Tailscale (acceso remoto cifrado, URLs 100.x)        -> opcional authkey
#
# Compatible: Debian 11/12/13 y Ubuntu Server 22.04/24.04/25.04/25.10
# (26.04 solo si Sury publica PHP 8.4 para su codename). x86_64/arm64.
# Idempotente: se puede re-ejecutar sin romper lo ya instalado.
# Las claves se piden por terminal (en blanco = generar aleatoria) y
# SuiteCRM queda en castellano (es_ES) por defecto.
# Uso: sudo ./instalar-ia-local.sh [--ayuda] [opciones]
# =============================================================================
set -Eeuo pipefail

# PATH completo de root, pase lo que pase con la sesión que nos lanza:
# con "su" a secas (sin "-") se hereda el PATH de usuario normal, sin
# /usr/sbin, y comandos como ufw, a2enmod, usermod o sysctl no se
# encuentran aunque estén instalados (fallo real v1.2.0 en Debian 13:
# "ufw: orden no encontrada" con ufw ya instalado por paquetes base).
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:${PATH:-}"

# ---------------------------------------------------------------- constantes
readonly VERSION_INSTALADOR="1.2.2"
readonly DIR_ESTADO="/etc/ia-local"
readonly F_ESTADO="${DIR_ESTADO}/estado.env"
readonly F_SECRETOS="${DIR_ESTADO}/secretos.env"
readonly F_CREDENCIALES="/root/credenciales-ia-local.txt"
readonly F_LOG="/var/log/ia-local-instalacion.log"
readonly DIR_N8N="/opt/ia-local/n8n"
readonly DIR_SUITECRM="/var/www/suitecrm"
readonly PUERTO_N8N=5678
readonly PUERTO_OPENCODE=4096
readonly PUERTO_OLLAMA=11434
readonly ZONA_HORARIA="Europe/Madrid"
# SuiteCRM: última estable verificada el 21/12/2026 (8.10.4, 18/12/2026).
# Se puede forzar otra con SUITECRM_VERSION y SUITECRM_URL en el entorno.
SUITECRM_VERSION="${SUITECRM_VERSION:-8.10.4}"
SUITECRM_URL="${SUITECRM_URL:-https://suitecrm.com/download/168/suite810/571064/suitecrm-8-10-4.zip}"
readonly MODELO_CLASIFICADOR="qwen3.5:2b"
readonly MODELO_EMBEDDINGS="nomic-embed-text"

# ---------------------------------------------------------------- opciones
OPT_MODELO="${MODELO_OLLAMA:-}"
OPT_CON_COPIAS=0
OPT_SIN_CORTAFUEGOS=0
OPT_DESINSTALAR=0
OPT_SI=0
OPT_TS_AUTHKEY="${TAILSCALE_AUTHKEY:-}"
OPT_TS_SUBNET_ROUTER=0
OPT_OLLAMA_TAILSCALE=0
OPT_PERMITIR_ROOT_OPENCODE=0
OPT_CLAVES_ALEATORIAS="${CLAVES_ALEATORIAS:-0}"
OPT_SIN_CASTELLANO=0

# Red Docker/Ollama (se rellenan al detectar; valores por defecto seguros).
# OJO: el contenedor n8n NO va en el bridge por defecto: Compose le crea
# una red propia (p. ej. 172.18.0.0/16) y el tráfico a Ollama viene de
# ESA subred, no de la del bridge (172.17.0.0/16). Por eso la red de n8n
# es explícita (ia-n8n-net), se crea antes que el contenedor y su subred
# real se detecta para la regla ufw (fallo real v1.2.1, 22/12/2026:
# n8n no llegaba a Ollama por permitir solo la subred del bridge).
SUBRED_DOCKER="172.17.0.0/16"
IP_BRIDGE_DOCKER=""
readonly RED_N8N="ia-n8n-net"
SUBRED_RED_N8N=""
OLLAMA_BIND="127.0.0.1"
OLLAMA_URL_HOST="127.0.0.1"
VOLUMEN_N8N="ia-n8n-data"
CLIENTE_SSH=""

# ---------------------------------------------------------------- utilidades
log()  { printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"; }
ok()   { log "OK: $*"; }
aviso(){ log "AVISO: $*" >&2; }
error(){ log "ERROR: $*" >&2; }
morir(){ error "$*"; exit 1; }

uso() {
  cat <<'EOF'
Uso: sudo ./instalar-ia-local.sh [opciones]

Instala SuiteCRM 8 en castellano (puerto 80), n8n en Docker (5678),
OpenCode + servicio serve (4096), Ollama con modelo según hardware
(solo local) y Tailscale. Compatible con Debian 11/12/13 y Ubuntu
Server 22.04/24.04/25.04/25.10 (26.04 solo si Sury publica PHP 8.4
para su codename). Idempotente.

Claves: el script PIDE por terminal cada clave que necesita (admin de
SuiteCRM, base de datos, propietaria de n8n y OpenCode serve), sin eco
y con confirmación. Dejar una en blanco genera una aleatoria. En
re-ejecuciones no vuelve a pedir las ya existentes. Sin terminal
interactiva (o con --claves-aleatorias) se generan aleatorias avisando.

Opciones:
  --modelo <tag>            Fuerza el modelo Ollama (p. ej. qwen3.5:9b).
                            También con la variable MODELO_OLLAMA.
  --con-copias              Copia diaria (MariaDB, volumen n8n, config),
                            rotación de 7 días, en /var/backups/ia-local.
  --sin-cortafuegos         No toca ufw. Ollama sigue atado al bridge de
                            Docker (no a la LAN), salvo --ollama-tailscale.
  --permitir-root-opencode  Permite correr OpenCode como root si no hay
                            usuario sudo (por defecto se exige usuario
                            normal: ejecuta con sudo desde tu usuario).
  --tailscale-authkey <k>   Autentica Tailscale sin intervención
                            (o variable TAILSCALE_AUTHKEY).
  --tailscale-subnet-router Anuncia la subred LAN como ruta de Tailscale
                            (hay que aprobarla en la consola de Tailscale).
  --ollama-tailscale        Permite Ollama (11434) también vía Tailscale
                            (pasa a escuchar en 0.0.0.0 y ufw lo limita a
                            Docker+Tailscale). Sin clave: ojo a tu tailnet.
  --claves-aleatorias       No pedir claves: generarlas aleatorias
                            (modo desatendido; o CLAVES_ALEATORIAS=1).
  --sin-castellano          No instalar el paquete de idioma es_ES en
                            SuiteCRM (queda en inglés).
  --desinstalar             Quita lo instalado por este script (pide
                            confirmación; --si la salta).
  --si                      No pedir confirmación (solo desinstalar).
  --ayuda                   Esta ayuda.

Variables de entorno: MODELO_OLLAMA, TAILSCALE_AUTHKEY,
SUITECRM_VERSION, SUITECRM_URL, SUITECRM_ES_URL (URL del paquete
es_ES), CLAVES_ALEATORIAS y las claves para modo desatendido:
CLAVE_ADMIN_SUITECRM, CLAVE_BD_SUITECRM, CLAVE_OPENCODE_SERVE,
EMAIL_N8N_OWNER y CLAVE_N8N_OWNER.
EOF
}

analizar_argumentos() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --modelo) [[ $# -ge 2 ]] || morir "--modelo necesita un valor"; OPT_MODELO="$2"; shift 2 ;;
      --modelo=*) OPT_MODELO="${1#*=}"; shift ;;
      --con-copias) OPT_CON_COPIAS=1; shift ;;
      --sin-cortafuegos) OPT_SIN_CORTAFUEGOS=1; shift ;;
      --permitir-root-opencode) OPT_PERMITIR_ROOT_OPENCODE=1; shift ;;
      --tailscale-authkey) [[ $# -ge 2 ]] || morir "--tailscale-authkey necesita un valor"; OPT_TS_AUTHKEY="$2"; shift 2 ;;
      --tailscale-authkey=*) OPT_TS_AUTHKEY="${1#*=}"; shift ;;
      --tailscale-subnet-router) OPT_TS_SUBNET_ROUTER=1; shift ;;
      --ollama-tailscale) OPT_OLLAMA_TAILSCALE=1; shift ;;
      --claves-aleatorias) OPT_CLAVES_ALEATORIAS=1; shift ;;
      --sin-castellano) OPT_SIN_CASTELLANO=1; shift ;;
      --desinstalar) OPT_DESINSTALAR=1; shift ;;
      --si|--sí) OPT_SI=1; shift ;;
      --ayuda|-h|--help) uso; exit 0 ;;
      *) morir "Opción desconocida: $1 (usa --ayuda)" ;;
    esac
  done
}

confirmar() {
  (( OPT_SI )) && return 0
  local respuesta
  read -r -p "$1 [s/N] " respuesta
  [[ "${respuesta}" =~ ^[sS]$ ]]
}

exigir_root() {
  [[ ${EUID} -eq 0 ]] || morir "Ejecuta el script con sudo o como root."
}

# Usuario para OpenCode: el que invoca con sudo. Como root directo (sin
# SUDO_USER) OpenCode serve correría como root: se exige usuario normal
# salvo --permitir-root-opencode (o desinstalar, que no levanta servicios).
detectar_usuario_objetivo() {
  if [[ -n "${SUDO_USER:-}" && "${SUDO_USER}" != "root" ]]; then
    USUARIO_OBJETIVO="${SUDO_USER}"
  elif (( OPT_PERMITIR_ROOT_OPENCODE || OPT_DESINSTALAR )); then
    USUARIO_OBJETIVO="root"
    (( OPT_DESINSTALAR )) || aviso "OpenCode correrá como ROOT (--permitir-root-opencode): quien tenga su clave actúa como root."
  else
    morir "Sin usuario sudo detectado: OpenCode no debe correr como root. Ejecuta con sudo desde tu usuario normal, o añade --permitir-root-opencode si lo quieres así."
  fi
  HOGAR_OBJETIVO="$(getent passwd "${USUARIO_OBJETIVO}" | cut -d: -f6)"
  [[ -n "${HOGAR_OBJETIVO}" ]] || morir "No encuentro el hogar de ${USUARIO_OBJETIVO}"
}

# ---------------------------------------------------------------- detección
detectar_sistema() {
  [[ -r /etc/os-release ]] || morir "No existe /etc/os-release"
  # shellcheck disable=SC1091
  . /etc/os-release
  DISTRO_ID="${ID:-}"
  DISTRO_VERSION="${VERSION_ID:-}"
  DISTRO_CODENAME="${VERSION_CODENAME:-}"
  ARQUITECTURA="$(dpkg --print-architecture 2>/dev/null || uname -m)"
  case "${ARQUITECTURA}" in
    amd64|x86_64) ARQUITECTURA="amd64" ;;
    arm64|aarch64) ARQUITECTURA="arm64" ;;
    *) morir "Arquitectura no soportada: ${ARQUITECTURA} (solo amd64/arm64)" ;;
  esac
  case "${DISTRO_ID}" in
    debian)
      case "${DISTRO_VERSION}" in
        11|12|13) ;;
        *) morir "Debian ${DISTRO_VERSION} no soportado: este instalador cubre Debian 11, 12 y 13." ;;
      esac
      ;;
    ubuntu)
      # Lista explícita: SuiteCRM 8.10 admite PHP 8.2-8.4. 22.10/23.04
      # traen PHP 8.1 y 26.04 PHP 8.5: fuera de matriz. 22.04 y 26.04 van
      # con PHP 8.4 de Sury (26.04 solo si Sury publica para su codename;
      # se comprueba al instalar PHP y se falla con mensaje claro).
      case "${DISTRO_VERSION}" in
        22.04|24.04|25.04|25.10|26.04) ;;
        *) morir "Ubuntu ${DISTRO_VERSION} no soportado. Soportados: 22.04, 24.04, 25.04 y 25.10 (26.04 solo si Sury publica PHP 8.4 para su codename)." ;;
      esac
      ;;
    *) morir "Distribución no soportada: ${DISTRO_ID}. Solo Debian 11/12/13 y Ubuntu 22.04/24.04/25.04/25.10." ;;
  esac
  [[ -n "${DISTRO_CODENAME}" ]] || morir "No detecto el codename de la distribución"
  log "Sistema: ${PRETTY_NAME:-${DISTRO_ID} ${DISTRO_VERSION}} (${DISTRO_CODENAME}, ${ARQUITECTURA})"
  if [[ "${DISTRO_ID}" == "debian" && "${DISTRO_VERSION}" == "11" ]]; then
    aviso "Debian 11 está fuera de soporte (LTS terminado el 31/08/2026)."
    aviso "Se intentará con los repos residuales de Sury/Docker/Tailscale;"
    aviso "si alguno ya no publica para bullseye, esa pieza puede fallar."
    aviso "Recomendado: actualizar a Debian 12 o 13."
  fi
}

detectar_red() {
  # IP LAN principal: la src de la ruta por defecto.
  local ruta
  ruta="$(ip -4 route get 1.1.1.1 2>/dev/null || true)"
  IP_LAN="$(echo "${ruta}" | awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1)}' | head -n1)"
  IFACE_LAN="$(echo "${ruta}" | awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1)}' | head -n1)"
  if [[ -z "${IP_LAN}" ]]; then
    IP_LAN="$(hostname -I 2>/dev/null | awk '{print $1}')"
  fi
  [[ -n "${IP_LAN}" ]] || morir "No detecto la IP de la red local. ¿Hay red configurada?"
  # Subred CIDR: la dirección de la interfaz que coincide con la src
  # (una interfaz puede tener varias direcciones).
  local cidr=""
  if [[ -n "${IFACE_LAN}" ]]; then
    cidr="$(ip -4 -o addr show dev "${IFACE_LAN}" 2>/dev/null \
      | awk -v ip="${IP_LAN}" '{split($4,a,"/"); if (a[1]==ip) print $4}' | head -n1)"
    [[ -n "${cidr}" ]] || cidr="$(ip -4 -o addr show dev "${IFACE_LAN}" 2>/dev/null | awk '{print $4}' | head -n1)"
  fi
  if [[ -n "${cidr}" ]]; then
    SUBRED_LAN="$(python3 -c 'import ipaddress,sys; print(ipaddress.ip_interface(sys.argv[1]).network)' "${cidr}" 2>/dev/null || echo "${cidr}")"
  else
    SUBRED_LAN="${IP_LAN%.*}.0/24"
  fi
  NOMBRE_EQUIPO="$(hostname -s)"
  log "Red: IP LAN ${IP_LAN} en ${IFACE_LAN:-?}, subred ${SUBRED_LAN}, equipo ${NOMBRE_EQUIPO}"
  # Avisos de detección dudosa.
  if [[ "${cidr}" == */32 || "${SUBRED_LAN}" == */32 ]]; then
    aviso "La dirección detectada es /32 (sin subred LAN): revisa que ${IP_LAN} sea la IP por la que quieres exponer los servicios."
  fi
  case "${IFACE_LAN}" in
    tun*|wg*|tailscale*|ppp*)
      aviso "La ruta por defecto sale por ${IFACE_LAN} (túnel/VPN): la IP detectada puede no ser la de tu LAN." ;;
  esac
  if ! python3 -c 'import ipaddress,sys; ip=ipaddress.ip_address(sys.argv[1]); sys.exit(0 if ip.is_private and not ip.is_loopback else 1)' "${IP_LAN}" 2>/dev/null; then
    aviso "La IP detectada (${IP_LAN}) parece pública, no de LAN privada."
    aviso "Los servicios quedarán accesibles en esa IP: ufw limitará a la subred ${SUBRED_LAN}, pero revisa que es lo que quieres."
  fi
  # Cliente SSH actual: se le permitirá el 22 en ufw aunque esté fuera
  # de la subred LAN, para no cortarse el acceso al activar el cortafuegos.
  CLIENTE_SSH=""
  if [[ -n "${SSH_CONNECTION:-}" ]]; then
    CLIENTE_SSH="$(echo "${SSH_CONNECTION}" | awk '{print $1}')"
    [[ "${CLIENTE_SSH}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || CLIENTE_SSH=""
    [[ -n "${CLIENTE_SSH}" ]] && log "Sesión SSH desde ${CLIENTE_SSH}: se le permitirá el puerto 22 en ufw."
  fi
}

detectar_hardware_y_modelo() {
  RAM_GB="$(awk '/MemTotal/ {printf "%d", $2/1024/1024 + 0.5}' /proc/meminfo)"
  NUCLEOS="$(nproc)"
  GPU_TIPO="ninguna"; GPU_NOMBRE=""; VRAM_GB=0
  if command -v nvidia-smi >/dev/null 2>&1; then
    local linea
    linea="$(nvidia-smi --query-gpu=name,memory.total --format=csv,noheader,nounits 2>/dev/null | head -n1 || true)"
    if [[ -n "${linea}" ]]; then
      GPU_TIPO="nvidia"
      GPU_NOMBRE="$(echo "${linea}" | cut -d, -f1 | sed 's/^ *//;s/ *$//')"
      VRAM_GB="$(echo "${linea}" | cut -d, -f2 | awk '{printf "%d", $1/1024 + 0.5}')"
    fi
  elif command -v rocm-smi >/dev/null 2>&1; then
    local vram_bytes
    vram_bytes="$(rocm-smi --showmeminfo vram --csv 2>/dev/null | awk -F, 'NR>1 {print $2; exit}' || true)"
    if [[ "${vram_bytes}" =~ ^[0-9]+$ ]] && (( vram_bytes > 0 )); then
      GPU_TIPO="amd"; GPU_NOMBRE="AMD ROCm"
      VRAM_GB=$(( vram_bytes / 1024 / 1024 / 1024 ))
    fi
  fi
  log "Hardware: ${RAM_GB} GB RAM, ${NUCLEOS} núcleos, GPU: ${GPU_TIPO} ${GPU_NOMBRE} ${VRAM_GB} GB VRAM"

  # Tabla de modelos (tags reales de ollama.com/library/qwen3.5, 21/12/2026:
  # 0.8b, 2b, 4b, 9b, 27b, 35b; no existen 14b ni 32b en qwen3.5).
  if [[ -n "${OPT_MODELO}" ]]; then
    MODELO_PRINCIPAL="${OPT_MODELO}"
    log "Modelo forzado por el usuario: ${MODELO_PRINCIPAL}"
  elif (( VRAM_GB >= 40 )); then MODELO_PRINCIPAL="qwen3.5:35b"
  elif (( VRAM_GB >= 20 )); then MODELO_PRINCIPAL="qwen3.5:27b"
  elif (( VRAM_GB >= 7 ));  then MODELO_PRINCIPAL="qwen3.5:9b"
  elif (( VRAM_GB >= 4 ));  then MODELO_PRINCIPAL="qwen3.5:4b"
  elif (( RAM_GB >= 16 ));  then MODELO_PRINCIPAL="qwen3.5:9b"   # CPU
  elif (( RAM_GB >= 8 ));   then MODELO_PRINCIPAL="qwen3.5:4b"   # CPU
  else MODELO_PRINCIPAL="qwen3.5:2b"
  fi
  log "Modelo principal elegido: ${MODELO_PRINCIPAL} (+ ${MODELO_CLASIFICADOR} clasificador, + ${MODELO_EMBEDDINGS})"
  if [[ "${GPU_TIPO}" == "ninguna" && "${MODELO_PRINCIPAL}" == "qwen3.5:9b" ]]; then
    aviso "Sin GPU, el 9B en CPU responde despacio (normal en este diseño)."
  fi
}

# ---------------------------------------------------------------- secretos
# Claves que necesita el stack (v1.2.0: se PIDEN por terminal):
#   CLAVE_ADMIN_SUITECRM  admin web de SuiteCRM (usuario admin)
#   CLAVE_BD_SUITECRM     usuario MariaDB 'suitecrm'
#   EMAIL_N8N_OWNER + CLAVE_N8N_OWNER  cuenta propietaria de n8n
#                         (preaprovisionada por entorno con hash bcrypt)
#   CLAVE_OPENCODE_SERVE  contraseña de opencode serve (usuario opencode)
# En blanco en el prompt = generar aleatoria. Sin TTY o con
# --claves-aleatorias se generan avisando. Variables de entorno con el
# mismo nombre sirven para modo desatendido. En re-ejecuciones las ya
# guardadas en secretos.env no se vuelven a pedir ni se rotan.
generar_clave() {
  if command -v openssl >/dev/null 2>&1; then
    openssl rand -base64 24 | tr -d '/+=' | cut -c1-24
  else
    tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 24; echo
  fi
}
# n8n exige >=8, una mayúscula y un número: la generada los garantiza.
generar_clave_n8n() { echo "Ia$(generar_clave | cut -c1-18)7"; }

# Caracteres seguros en todos los sitios donde acaba la clave (SQL entre
# comillas, secretos.env, opencode.env, compose): sin espacios ni
# comillas, $, barra invertida o backticks.
clave_valida() {
  local clave="$1" minimo="${2:-8}"
  (( ${#clave} >= minimo )) || return 1
  [[ "${clave}" =~ ^[A-Za-z0-9!@#%^*_+=.,:~/-]+$ ]] || return 1
  return 0
}
clave_n8n_valida() {
  clave_valida "$1" 8 && [[ "$1" =~ [A-Z] ]] && [[ "$1" =~ [0-9] ]]
}

hay_terminal() { [[ -t 0 ]] || { [[ -r /dev/tty && -w /dev/tty ]]; }; }

# Pide una clave sin eco y con confirmación. $1=variable destino,
# $2=descripción, $3=tipo (normal|n8n). En blanco genera aleatoria.
pedir_clave() {
  local destino="$1" descripcion="$2" tipo="${3:-normal}"
  local clave="" confirmacion="" intentos=0
  while (( intentos < 5 )); do
    intentos=$((intentos + 1))
    printf 'Clave para %s (mín. 8 caracteres, sin espacios ni comillas;\n' "${descripcion}" > /dev/tty
    printf '  en blanco = generar una aleatoria): ' > /dev/tty
    IFS= read -r -s clave < /dev/tty || clave=""
    printf '\n' > /dev/tty
    if [[ -z "${clave}" ]]; then
      if [[ "${tipo}" == "n8n" ]]; then clave="$(generar_clave_n8n)"; else clave="$(generar_clave)"; fi
      log "Clave de ${descripcion}: generada aleatoria (queda en ${F_CREDENCIALES})."
      printf -v "${destino}" '%s' "${clave}"
      return 0
    fi
    if [[ "${tipo}" == "n8n" ]] && ! clave_n8n_valida "${clave}"; then
      printf '  n8n exige mínimo 8 caracteres, una mayúscula y un número,\n  sin espacios ni comillas ni $. Inténtalo otra vez.\n' > /dev/tty
      continue
    fi
    if [[ "${tipo}" != "n8n" ]] && ! clave_valida "${clave}" 8; then
      printf '  Mínimo 8 caracteres, sin espacios ni comillas ni $. Inténtalo otra vez.\n' > /dev/tty
      continue
    fi
    printf 'Repite la clave de %s: ' "${descripcion}" > /dev/tty
    IFS= read -r -s confirmacion < /dev/tty || confirmacion=""
    printf '\n' > /dev/tty
    if [[ "${clave}" != "${confirmacion}" ]]; then
      printf '  No coinciden. Inténtalo otra vez.\n' > /dev/tty
      continue
    fi
    log "Clave de ${descripcion}: la que has elegido."
    printf -v "${destino}" '%s' "${clave}"
    return 0
  done
  morir "Demasiados intentos con la clave de ${descripcion}. Vuelve a ejecutar el script."
}

# Resuelve una clave: entorno > secretos guardados > prompt > aleatoria.
# $1=variable, $2=descripción, $3=tipo, $4=1 si hace falta pedirla
# (0 = ya existe en destino y no debe tocarse).
resolver_clave() {
  local destino="$1" descripcion="$2" tipo="${3:-normal}" necesaria="${4:-1}"
  local valor_env="${!destino:-}" valor_guardado=""
  valor_guardado="$(eval "echo \${GUARDADO_${destino}:-}")"
  if [[ -n "${valor_env}" ]]; then
    if [[ "${tipo}" == "n8n" ]]; then
      clave_n8n_valida "${valor_env}" || morir "${destino} del entorno no cumple la política de n8n (mín. 8, mayúscula y número, sin espacios/comillas/\$)."
    else
      clave_valida "${valor_env}" 8 || morir "${destino} del entorno no es válida (mín. 8, sin espacios/comillas/\$)."
    fi
    printf -v "${destino}" '%s' "${valor_env}"
    log "Clave de ${descripcion}: tomada de la variable de entorno ${destino}."
    return 0
  fi
  if [[ -n "${valor_guardado}" ]]; then
    printf -v "${destino}" '%s' "${valor_guardado}"
    log "Clave de ${descripcion}: ya existía, se conserva (no se rota)."
    return 0
  fi
  if (( ! necesaria )); then
    printf -v "${destino}" '%s' ""
    return 0
  fi
  if (( OPT_CLAVES_ALEATORIAS )); then
    if [[ "${tipo}" == "n8n" ]]; then printf -v "${destino}" '%s' "$(generar_clave_n8n)";
    else printf -v "${destino}" '%s' "$(generar_clave)"; fi
    log "Clave de ${descripcion}: aleatoria (--claves-aleatorias)."
    return 0
  fi
  if ! hay_terminal; then
    aviso "Sin terminal interactiva: la clave de ${descripcion} se genera aleatoria."
    if [[ "${tipo}" == "n8n" ]]; then printf -v "${destino}" '%s' "$(generar_clave_n8n)";
    else printf -v "${destino}" '%s' "$(generar_clave)"; fi
    return 0
  fi
  pedir_clave "${destino}" "${descripcion}" "${tipo}"
}

SECRETOS_EXISTIAN=0
cargar_secretos_existentes() {
  mkdir -p "${DIR_ESTADO}"; chmod 700 "${DIR_ESTADO}"
  # Guardar lo del entorno antes de cargar secretos.env (que no debe
  # pisar una clave pasada expresamente para esta ejecución).
  local v
  for v in CLAVE_ADMIN_SUITECRM CLAVE_BD_SUITECRM CLAVE_OPENCODE_SERVE \
           EMAIL_N8N_OWNER CLAVE_N8N_OWNER; do
    printf -v "ENTORNO_${v}" '%s' "${!v:-}"
  done
  if [[ -r "${F_SECRETOS}" ]]; then
    SECRETOS_EXISTIAN=1
    # shellcheck disable=SC1090
    . "${F_SECRETOS}"
    for v in CLAVE_ADMIN_SUITECRM CLAVE_BD_SUITECRM CLAVE_OPENCODE_SERVE \
             EMAIL_N8N_OWNER CLAVE_N8N_OWNER HASH_N8N_OWNER; do
      printf -v "GUARDADO_${v}" '%s' "${!v:-}"
    done
  fi
  # Restaurar entorno como valor vigente; resolver_clave decide.
  for v in CLAVE_ADMIN_SUITECRM CLAVE_BD_SUITECRM CLAVE_OPENCODE_SERVE \
           EMAIL_N8N_OWNER CLAVE_N8N_OWNER; do
    printf -v "${v}" '%s' "$(eval "echo \${ENTORNO_${v}:-}")"
  done
  HASH_N8N_OWNER="${GUARDADO_HASH_N8N_OWNER:-}"
}

guardar_secretos() {
  mkdir -p "${DIR_ESTADO}"; chmod 700 "${DIR_ESTADO}"
  local umask_previo; umask_previo="$(umask)"; umask 077
  cat > "${F_SECRETOS}" <<EOF
# Secretos del stack IA local — no compartir.
CLAVE_ADMIN_SUITECRM='${CLAVE_ADMIN_SUITECRM:-}'
CLAVE_BD_SUITECRM='${CLAVE_BD_SUITECRM:-}'
CLAVE_OPENCODE_SERVE='${CLAVE_OPENCODE_SERVE:-}'
EMAIL_N8N_OWNER='${EMAIL_N8N_OWNER:-}'
CLAVE_N8N_OWNER='${CLAVE_N8N_OWNER:-}'
HASH_N8N_OWNER='${HASH_N8N_OWNER:-}'
EOF
  chmod 600 "${F_SECRETOS}"
  umask "${umask_previo}"
}

# ¿Existe ya el volumen de datos de n8n? (owner ya creado a mano en una
# instalación anterior: no preaprovisionar ni pedir clave nueva).
n8n_ya_existe() {
  command -v docker >/dev/null 2>&1 || return 1
  docker volume inspect ia-n8n-data >/dev/null 2>&1 && return 0
  docker volume inspect n8n_n8n_data >/dev/null 2>&1 && return 0
  return 1
}

pedir_claves_necesarias() {
  cargar_secretos_existentes
  local suitecrm_instalado=0 necesaria_suitecrm=1
  if suitecrm_ya_instalado; then
    suitecrm_instalado=1
    # Ya instalado y sin secretos guardados: las claves son las que se
    # pusieran entonces; no se piden ni se rotan (rompería el acceso).
    (( SECRETOS_EXISTIAN )) || necesaria_suitecrm=0
  fi
  echo
  echo "--- Claves del stack ---"
  echo "Te pido cada clave que necesita la instalación. En blanco se"
  echo "genera una aleatoria. Todas quedan en ${F_CREDENCIALES} (600)."
  resolver_clave CLAVE_ADMIN_SUITECRM "admin de SuiteCRM (usuario admin)" normal "${necesaria_suitecrm}"
  resolver_clave CLAVE_BD_SUITECRM "base de datos de SuiteCRM (usuario suitecrm)" normal "${necesaria_suitecrm}"
  if (( suitecrm_instalado && ! SECRETOS_EXISTIAN )); then
    aviso "SuiteCRM ya estaba instalado sin secretos guardados: sus claves son las de entonces y no constan aquí."
  fi
  # n8n: solo se pide si la instancia es nueva (sin volumen) o si ya
  # la gestionaba este script (hash guardado). Con volumen y sin hash,
  # el owner ya existe: no se toca.
  if [[ -n "${HASH_N8N_OWNER}" ]]; then
    EMAIL_N8N_OWNER="${EMAIL_N8N_OWNER:-${GUARDADO_EMAIL_N8N_OWNER:-}}"
    CLAVE_N8N_OWNER="${CLAVE_N8N_OWNER:-${GUARDADO_CLAVE_N8N_OWNER:-}}"
    log "Cuenta propietaria de n8n: ya gestionada por el instalador (${EMAIL_N8N_OWNER}), se conserva."
  elif n8n_ya_existe; then
    EMAIL_N8N_OWNER=""; CLAVE_N8N_OWNER=""; HASH_N8N_OWNER=""
    log "n8n ya tenía datos (owner creado en su día): no se pide ni se toca su clave."
  else
    if [[ -z "${EMAIL_N8N_OWNER}" && -n "${GUARDADO_EMAIL_N8N_OWNER:-}" ]]; then
      EMAIL_N8N_OWNER="${GUARDADO_EMAIL_N8N_OWNER}"
    fi
    if [[ -z "${EMAIL_N8N_OWNER}" ]]; then
      if (( ! OPT_CLAVES_ALEATORIAS )) && hay_terminal; then
        local correo=""
        printf 'Correo para la cuenta propietaria de n8n [admin@example.com]: ' > /dev/tty
        IFS= read -r correo < /dev/tty || correo=""
        EMAIL_N8N_OWNER="${correo:-admin@example.com}"
      else
        EMAIL_N8N_OWNER="admin@example.com"
      fi
    fi
    [[ "${EMAIL_N8N_OWNER}" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ ]] \
      || morir "Correo de n8n no válido: ${EMAIL_N8N_OWNER}"
    resolver_clave CLAVE_N8N_OWNER "cuenta propietaria de n8n (${EMAIL_N8N_OWNER})" n8n 1
  fi
  resolver_clave CLAVE_OPENCODE_SERVE "OpenCode serve (usuario opencode)" normal 1
  guardar_secretos
  echo "--- Claves listas ---"
}

guardar_estado() {
  local umask_previo; umask_previo="$(umask)"; umask 077
  cat > "${F_ESTADO}" <<EOF
# Estado de la instalación (lo usa el actualizador de IP y el desinstalador).
IP_LAN='${IP_LAN}'
SUBRED_LAN='${SUBRED_LAN}'
IP_TAILSCALE='${IP_TAILSCALE:-}'
MODELO_PRINCIPAL='${MODELO_PRINCIPAL}'
USUARIO_OBJETIVO='${USUARIO_OBJETIVO}'
HOGAR_OBJETIVO='${HOGAR_OBJETIVO}'
TAILSCALE_INSTALADO_POR_SCRIPT='${TAILSCALE_INSTALADO_POR_SCRIPT:-0}'
OLLAMA_TAILSCALE='${OPT_OLLAMA_TAILSCALE}'
SIN_CORTAFUEGOS='${OPT_SIN_CORTAFUEGOS}'
VOLUMEN_N8N='${VOLUMEN_N8N}'
RED_N8N='${RED_N8N}'
SUBRED_RED_N8N='${SUBRED_RED_N8N}'
OLLAMA_BIND='${OLLAMA_BIND}'
EOF
  chmod 600 "${F_ESTADO}"
  umask "${umask_previo}"
}

escribir_credenciales() {
  local ip_ts="${IP_TAILSCALE:-}"
  local umask_previo; umask_previo="$(umask)"; umask 077
  {
    echo "Credenciales IA local — generado por instalar-ia-local.sh v${VERSION_INSTALADOR}"
    echo "Equipo: ${NOMBRE_EQUIPO} · IP LAN: ${IP_LAN}${ip_ts:+ · IP Tailscale: ${ip_ts}}"
    echo
    echo "SuiteCRM:  http://${IP_LAN}/   usuario: admin (en castellano)"
    echo "           clave admin: ${CLAVE_ADMIN_SUITECRM:-(la de la instalación anterior; no consta)}"
    echo "           base de datos: suitecrm · usuario BD: suitecrm"
    echo "           clave BD: ${CLAVE_BD_SUITECRM:-(la de la instalación anterior; no consta)}"
    echo "n8n:       http://${IP_LAN}:${PUERTO_N8N}/"
    if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
      echo "           usuario propietaria: ${EMAIL_N8N_OWNER}"
      echo "           clave: ${CLAVE_N8N_OWNER}"
      echo "           (gestionada por el instalador: cambiarla en la web"
      echo "            de n8n no persiste; ver README para liberarla)"
    else
      echo "           La cuenta propietaria es la creada en su primer acceso."
    fi
    echo "OpenCode:  http://${IP_LAN}:${PUERTO_OPENCODE}/   usuario: opencode"
    echo "           clave serve: ${CLAVE_OPENCODE_SERVE}"
    echo "           En terminal: opencode (usuario ${USUARIO_OBJETIVO})"
    echo "Ollama:    http://${OLLAMA_URL_HOST}:${PUERTO_OLLAMA}/ (solo host y contenedor n8n; sin clave)"
    echo "           modelo principal: ${MODELO_PRINCIPAL}"
    if [[ -n "${ip_ts}" ]]; then
      echo
      echo "URLs por Tailscale (cifradas, desde tus dispositivos):"
      echo "  SuiteCRM: http://${ip_ts}/"
      echo "  n8n:      http://${ip_ts}:${PUERTO_N8N}/"
      echo "  OpenCode: http://${ip_ts}:${PUERTO_OPENCODE}/"
    fi
  } > "${F_CREDENCIALES}"
  chmod 600 "${F_CREDENCIALES}"
  umask "${umask_previo}"
}

# ---------------------------------------------------------------- paquetes
apt_actualizar() {
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq
}
apt_instalar() {
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq "$@"
}
candidato_apt() { LC_ALL=C apt-cache policy "$1" 2>/dev/null | awk '/Candidate:/ {print $2}'; }

# Comprueba que cada paquete tiene candidato instalable ANTES de la
# transacción apt (un solo paquete inexistente la mata entera).
# Imprime los que faltan y devuelve 1 si falta alguno.
paquetes_sin_candidato() {
  local falta=() paquete candidata
  for paquete in "$@"; do
    candidata="$(candidato_apt "${paquete}")"
    if [[ -z "${candidata}" || "${candidata}" == "(none)" ]]; then
      falta+=("${paquete}")
    fi
  done
  if (( ${#falta[@]} > 0 )); then
    echo "${falta[*]}"
    return 1
  fi
  return 0
}

# Espera a que una URL responda (código < 400, o 401 si se acepta auth).
# Uso: esperar_http <url> <nombre> [aceptar_401]
esperar_http() {
  local url="$1" nombre="$2" aceptar_401="${3:-0}" codigo="000"
  for _ in $(seq 1 45); do
    codigo="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "${url}" 2>/dev/null || echo 000)"
    if [[ "${codigo}" =~ ^[23] ]] || { (( aceptar_401 )) && [[ "${codigo}" == "401" ]]; }; then
      ok "${nombre} responde en ${url} (HTTP ${codigo})"
      return 0
    fi
    sleep 2
  done
  morir "${nombre} no responde en ${url} (último HTTP ${codigo}). Revisa el servicio antes de seguir."
}

instalar_base() {
  log "Instalando paquetes base…"
  apt_actualizar || morir "apt-get update falló: revisa los repositorios de ${DISTRO_ID} ${DISTRO_VERSION}."
  # Todo lo que el script (y los instaladores oficiales que invoca)
  # asume presente en una instalación mínima de Debian/Ubuntu:
  #  · sudo: un Debian mínimo puede no traerlo y se usa "sudo -u
  #    www-data" para el instalador CLI de SuiteCRM.
  #  · zstd: el instalador oficial de Ollama extrae un .tar.zst y se
  #    detiene si falta el binario zstd.
  #  · git/wget/gzip/hostname/procps: OpenCode, repo de MariaDB,
  #    copias y detección; baratos y presentes en todas las distros
  #    soportadas (main). El resto (awk/sed/grep/tar/coreutils/
  #    util-linux/passwd/systemd) es esencial en Debian y Ubuntu.
  apt_instalar ca-certificates curl wget gnupg openssl unzip python3 \
    iproute2 ufw cron tzdata sudo zstd git gzip hostname procps
  # Verificación dura: si apt "instaló" pero el binario no aparece
  # (PATH, repo incompleto…), morir aquí con mensaje claro y no a
  # mitad de la instalación con un "orden no encontrada".
  local comando
  for comando in curl python3 ip ufw sudo zstd unzip openssl; do
    command -v "${comando}" >/dev/null 2>&1 || \
      morir "Falta el comando ${comando} tras instalar los paquetes base. Revisa los repositorios de ${DISTRO_ID} ${DISTRO_VERSION} e instálalo a mano (apt-get install ${comando}) y re-ejecuta."
  done
  timedatectl set-timezone "${ZONA_HORARIA}" 2>/dev/null || \
    ln -sf "/usr/share/zoneinfo/${ZONA_HORARIA}" /etc/localtime
  ok "Base lista, zona horaria ${ZONA_HORARIA}"
}

# ---------------------------------------------------------------- PHP
# SuiteCRM 8.10 admite PHP 8.2/8.3/8.4.
#  · PHP de serie si encaja Y trae todos los paquetes: Debian 12 (8.2),
#    Ubuntu 24.04 (8.3), 25.04/25.10 (8.4).
#  · PHP 8.4 versionado desde Sury (packages.sury.org): Debian 11 (serie
#    7.4), Debian 13 (serie 8.4 pero SIN php-imap en trixie: mezclar el
#    imap de Sury con el resto oficial es frágil, va todo versionado),
#    Ubuntu 22.04 (serie 8.1) y 26.04 (serie 8.5, fuera de matriz; solo
#    si Sury publica para su codename).
# El PPA ppa:ondrej/php está congelado; Sury sirve Debian y Ubuntu.
php_serie_encaja() {
  case "${DISTRO_ID}-${DISTRO_VERSION}" in
    debian-12|ubuntu-24.04|ubuntu-25.04|ubuntu-25.10) return 0 ;;
    *) return 1 ;;
  esac
}

# Añade el repo Sury. Si apt-get update falla (codename aún no publicado
# o retirado), retira la fuente y devuelve 1 para que el llamador decida
# el fallback con mensaje claro, en vez de morir a mitad de apt.
anadir_repo_sury() {
  if [[ -f /etc/apt/sources.list.d/php.sources ]]; then
    log "Repo Sury ya presente"
    if ! apt_actualizar; then
      aviso "apt-get update falla con el repo Sury presente: lo retiro."
      rm -f /etc/apt/sources.list.d/php.sources
      apt_actualizar || true
      return 1
    fi
    return 0
  fi
  log "Añadiendo repo PHP de Sury (packages.sury.org)…"
  if ! curl -fsSL -o /tmp/debsuryorg-archive-keyring.deb \
        https://packages.sury.org/debsuryorg-archive-keyring.deb \
     || ! dpkg -i /tmp/debsuryorg-archive-keyring.deb >/dev/null; then
    aviso "No pude descargar/instalar el keyring de Sury."
    return 1
  fi
  rm -f /etc/apt/sources.list.d/php.list
  cat > /etc/apt/sources.list.d/php.sources <<EOF
Types: deb
URIs: https://packages.sury.org/php/
Suites: ${DISTRO_CODENAME}
Components: main
Signed-By: /usr/share/keyrings/debsuryorg-archive-keyring.gpg
EOF
  if ! apt_actualizar; then
    aviso "Sury no publica (aún) para ${DISTRO_CODENAME}: retiro su fuente."
    rm -f /etc/apt/sources.list.d/php.sources
    apt_actualizar || true
    return 1
  fi
  return 0
}

# Elige prefijo PHP ("php" de serie o "php8.4" de Sury) comprobando el
# candidato de TODOS los paquetes antes de instalar. Deja el resultado
# en PHP_PREFIJO y la lista en el array global PAQUETES_PHP.
elegir_php() {
  local extensiones=(cli mysql xml mbstring curl zip gd intl soap bcmath ldap imap)
  local prefijos=() prefijo ext paquetes faltan
  local intentado_sury=0
  if php_serie_encaja; then
    prefijos+=("php")
  else
    # Sury como vía principal: Debian 11/13, Ubuntu 22.04/26.04.
    intentado_sury=1
    if anadir_repo_sury; then
      local v
      for v in 8.4 8.3 8.2; do prefijos+=("php${v}"); done
    else
      aviso "Sin repo Sury disponible para ${DISTRO_CODENAME}."
      return 1
    fi
  fi
  # Y como reserva si a la serie le falta algún paquete (p. ej. php-imap).
  while (( ${#prefijos[@]} > 0 )); do
    prefijo="${prefijos[0]}"; prefijos=("${prefijos[@]:1}")
    paquetes=(apache2 "libapache2-mod-${prefijo}")
    for ext in "${extensiones[@]}"; do paquetes+=("${prefijo}-${ext}"); done
    if faltan="$(paquetes_sin_candidato "${paquetes[@]}")"; then
      PHP_PREFIJO="${prefijo}"
      PAQUETES_PHP=("${paquetes[@]}")
      return 0
    fi
    aviso "Con ${prefijo} faltan paquetes sin candidato: ${faltan}"
    if (( ! intentado_sury )); then
      intentado_sury=1
      if anadir_repo_sury; then
        local v
        for v in 8.4 8.3 8.2; do prefijos+=("php${v}"); done
      else
        aviso "Sin repo Sury disponible para ${DISTRO_CODENAME}."
      fi
    fi
  done
  return 1
}

instalar_php_y_apache() {
  PHP_PREFIJO=""; PAQUETES_PHP=()
  if ! elegir_php; then
    if [[ "${DISTRO_ID}-${DISTRO_VERSION}" == "ubuntu-26.04" ]]; then
      morir "Ubuntu 26.04 trae PHP 8.5 (fuera de la matriz SuiteCRM 8.2-8.4) y Sury aún no publica PHP 8.4 para ${DISTRO_CODENAME}. Usa Ubuntu 24.04/25.10 o espera a que Sury lo publique."
    fi
    morir "No hay PHP 8.2-8.4 completo (con imap) para ${DISTRO_ID} ${DISTRO_VERSION} (${DISTRO_CODENAME}), ni de serie ni en Sury. En Debian 11 el repo es residual (EOL); actualiza la distro."
  fi
  log "Instalando Apache + ${PHP_PREFIJO} (${PAQUETES_PHP[*]})…"
  apt_instalar "${PAQUETES_PHP[@]}"
  PHP_BIN="$(command -v "${PHP_PREFIJO}" || command -v php)"
  [[ -n "${PHP_BIN}" ]] || morir "PHP instalado pero no encuentro el binario ${PHP_PREFIJO}"
  # Verificación dura: la versión instalada debe estar en la matriz.
  local version_php mayor_menor
  version_php="$("${PHP_BIN}" -r 'echo PHP_VERSION;')"
  mayor_menor="$("${PHP_BIN}" -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')"
  case "${mayor_menor}" in
    8.2|8.3|8.4) log "PHP instalado: ${version_php} (dentro de la matriz 8.2-8.4)" ;;
    *) morir "PHP ${version_php} está fuera de la matriz de SuiteCRM (8.2-8.4). No sigo: revisa el repo PHP de ${DISTRO_CODENAME}." ;;
  esac
  if ! grep -qi '^imap$' <<< "$("${PHP_BIN}" -m)"; then
    morir "La extensión imap de PHP no está cargada (${PHP_BIN} -m). SuiteCRM la necesita."
  fi
  a2enmod rewrite headers >/dev/null
  # Ajustes PHP para SuiteCRM (memoria y subidas), en CLI y Apache.
  local ini_cli ini_apache
  ini_cli="$("${PHP_BIN}" -r 'echo PHP_CONFIG_FILE_SCAN_DIR;' 2>/dev/null || true)"
  ini_apache="/etc/php/${mayor_menor}/apache2/conf.d"
  local dir_ini
  for dir_ini in "${ini_cli}" "${ini_apache}"; do
    if [[ -n "${dir_ini}" && -d "${dir_ini}" ]]; then
      cat > "${dir_ini}/99-ia-local.ini" <<'EOF'
memory_limit = 512M
upload_max_filesize = 64M
post_max_size = 64M
max_execution_time = 300
date.timezone = Europe/Madrid
EOF
      chmod 644 "${dir_ini}/99-ia-local.ini"
    fi
  done
  systemctl enable apache2 >/dev/null 2>&1 || true
}

# ---------------------------------------------------------------- MariaDB
instalar_mariadb() {
  # Matriz SuiteCRM 8.10: MariaDB 10.6/10.11/11.4/11.8.
  local candidata
  candidata="$(candidato_apt mariadb-server)"
  log "MariaDB candidata de la distro: ${candidata:-ninguna}"
  if [[ "${candidata}" == 1:10.5* || "${candidata}" == 10.5* || -z "${candidata}" || "${candidata}" == "(none)" ]]; then
    aviso "La MariaDB de serie no llega a 10.6 (matriz SuiteCRM); añado el repo oficial de MariaDB 11.4."
    curl -fsSL -o /tmp/mariadb_repo_setup https://r.mariadb.com/downloads/mariadb_repo_setup
    chmod +x /tmp/mariadb_repo_setup
    /tmp/mariadb_repo_setup --mariadb-server-version=11.4 >/dev/null
    apt_actualizar || morir "apt-get update falló tras añadir el repo de MariaDB para ${DISTRO_CODENAME}."
  fi
  local faltan_mariadb
  if ! faltan_mariadb="$(paquetes_sin_candidato mariadb-server mariadb-client)"; then
    morir "Sin candidato apt para: ${faltan_mariadb} (${DISTRO_CODENAME})."
  fi
  apt_instalar mariadb-server mariadb-client
  systemctl enable --now mariadb
  ok "MariaDB en marcha: $(mariadb --version 2>/dev/null | head -n1)"
}

preparar_bd_suitecrm() {
  if [[ -z "${CLAVE_BD_SUITECRM:-}" ]]; then
    aviso "Sin clave BD guardada (SuiteCRM preexistente): no toco el usuario de base de datos."
    return 0
  fi
  log "Preparando base de datos suitecrm…"
  mariadb -uroot <<SQL
CREATE DATABASE IF NOT EXISTS suitecrm CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'suitecrm'@'127.0.0.1' IDENTIFIED BY '${CLAVE_BD_SUITECRM}';
ALTER USER 'suitecrm'@'127.0.0.1' IDENTIFIED BY '${CLAVE_BD_SUITECRM}';
GRANT ALL PRIVILEGES ON suitecrm.* TO 'suitecrm'@'127.0.0.1';
FLUSH PRIVILEGES;
SQL
}

# ---------------------------------------------------------------- SuiteCRM
suitecrm_ya_instalado() {
  [[ -f "${DIR_SUITECRM}/public/legacy/config.php" ]] && \
    grep -q "'db_name'" "${DIR_SUITECRM}/public/legacy/config.php" 2>/dev/null
}

instalar_suitecrm() {
  if suitecrm_ya_instalado; then
    log "SuiteCRM ya instalado; no se reinstala (se actualiza site_url si hace falta)"
  else
    log "Descargando SuiteCRM ${SUITECRM_VERSION}…"
    local zip="/tmp/suitecrm-${SUITECRM_VERSION}.zip"
    if [[ ! -s "${zip}" ]]; then
      curl -fL --retry 3 -o "${zip}" "${SUITECRM_URL}" \
        || morir "No pude descargar SuiteCRM desde ${SUITECRM_URL}. Fuerza otra URL con SUITECRM_URL."
    fi
    mkdir -p "${DIR_SUITECRM}"
    unzip -q -o "${zip}" -d "${DIR_SUITECRM}"
    # Algunos paquetes traen una carpeta raíz única: aplanar si hace falta.
    if [[ ! -d "${DIR_SUITECRM}/public" ]]; then
      local unica
      unica="$(find "${DIR_SUITECRM}" -mindepth 1 -maxdepth 1 -type d | head -n1)"
      if [[ -n "${unica}" && -d "${unica}/public" ]]; then
        shopt -s dotglob; mv "${unica}"/* "${DIR_SUITECRM}/"; shopt -u dotglob
        rmdir "${unica}" 2>/dev/null || true
      fi
    fi
    [[ -d "${DIR_SUITECRM}/public" ]] || morir "El paquete de SuiteCRM no trae public/: revisa SUITECRM_URL"
    chown -R www-data:www-data "${DIR_SUITECRM}"
    find "${DIR_SUITECRM}" -type d -exec chmod 2755 {} +
    find "${DIR_SUITECRM}" -type f -exec chmod 0644 {} +
    log "Instalando SuiteCRM (desatendido, sin datos de demo)…"
    # Opciones oficiales del instalador CLI de SuiteCRM 8:
    # -u admin -p clave -U usuarioBD -P claveBD -H hostBD -N nombreBD
    # -S site_host -d demoData(yes/no) -W sys_check_option(true/false)
    # Host 127.0.0.1 (no localhost: Doctrine intentaría socket).
    ( cd "${DIR_SUITECRM}" && sudo -u www-data "${PHP_BIN}" bin/console suitecrm:app:install \
        -u "admin" -p "${CLAVE_ADMIN_SUITECRM}" \
        -U "suitecrm" -P "${CLAVE_BD_SUITECRM}" \
        -H "127.0.0.1" -Z "3306" -N "suitecrm" \
        -S "http://${IP_LAN}/" -d "no" -W "true" ) \
      || morir "El instalador CLI de SuiteCRM falló; revisa ${F_LOG} y la matriz PHP/MariaDB."
    chown -R www-data:www-data "${DIR_SUITECRM}"
  fi
  # VirtualHost en el puerto 80, accesible desde toda la red.
  cat > /etc/apache2/sites-available/suitecrm.conf <<EOF
<VirtualHost *:80>
    ServerName ${IP_LAN}
    DocumentRoot ${DIR_SUITECRM}/public
    <Directory ${DIR_SUITECRM}/public>
        Options FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
    ErrorLog \${APACHE_LOG_DIR}/suitecrm-error.log
    CustomLog \${APACHE_LOG_DIR}/suitecrm-access.log combined
</VirtualHost>
EOF
  a2ensite suitecrm >/dev/null
  a2dissite 000-default >/dev/null 2>&1 || true
  systemctl restart apache2
  # Cron de SuiteCRM (schedulers).
  cat > /etc/cron.d/suitecrm <<EOF
# Cron de SuiteCRM (instalador IA local)
* * * * * www-data cd ${DIR_SUITECRM}/public/legacy && ${PHP_BIN} -f cron.php >/dev/null 2>&1
EOF
  chmod 644 /etc/cron.d/suitecrm
  # Worker Messenger de SuiteCRM 8.10 (tareas async internas): sin él
  # quedan trabajos sin procesar. Recicla cada hora / 256M.
  cat > /etc/systemd/system/suitecrm-messenger.service <<EOF
[Unit]
Description=SuiteCRM Messenger worker (internal-async)
After=network.target mariadb.service apache2.service
Wants=mariadb.service

[Service]
Type=simple
User=www-data
Group=www-data
WorkingDirectory=${DIR_SUITECRM}
ExecStart=${PHP_BIN} bin/console messenger:consume internal-async --time-limit=3600 --memory-limit=256M
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF
  systemctl daemon-reload
  if systemctl enable --now suitecrm-messenger >/dev/null 2>&1; then
    ok "Worker suitecrm-messenger activo"
  else
    aviso "No pude activar suitecrm-messenger; revisa: journalctl -u suitecrm-messenger"
  fi
  proteger_secretos_suitecrm
  instalar_castellano_suitecrm
  esperar_http "http://${IP_LAN}/" "SuiteCRM"
  ok "SuiteCRM en http://${IP_LAN}/"
}

# SuiteCRM en castellano (es_ES): paquete oficial de traducciones de
# la serie instalada (SourceForge suitecrmtranslations/<serie>/, el
# sitio que enlaza la documentación oficial; traducciones de la
# comunidad vía Crowdin). No hay instalador CLI oficial del paquete
# (la vía documentada es Admin > Module Loader), así que se replica
# lo que hace el Module Loader con un langpack: copiar include/,
# modules/ e install/ del zip sobre public/legacy/, registrar el
# idioma y ponerlo por defecto. Si la descarga falla, se avisa con
# los pasos manuales y la instalación sigue (no se inventan textos).
IDIOMA_ES_OK=0
instalar_castellano_suitecrm() {
  if (( OPT_SIN_CASTELLANO )); then
    log "Castellano omitido por --sin-castellano: SuiteCRM queda en inglés."
    return 0
  fi
  local legacy="${DIR_SUITECRM}/public/legacy"
  if [[ -f "${legacy}/include/language/es_es.lang.php" ]]; then
    log "Paquete es_ES ya presente en SuiteCRM; se reaplica la configuración."
  else
    local serie="${SUITECRM_VERSION%.*}"
    local url_base="https://sourceforge.net/projects/suitecrmtranslations/files/${serie}"
    local zip="/tmp/suitecrm-es_ES-${serie}.zip" descargado=0 url
    local urls=()
    if [[ -n "${SUITECRM_ES_URL:-}" ]]; then
      urls+=("${SUITECRM_ES_URL}")
    else
      urls+=("${url_base}/es_ES.zip/download" "${url_base}/es-ES.zip/download")
    fi
    for url in "${urls[@]}"; do
      log "Descargando paquete de idioma es_ES (${serie}) desde ${url}…"
      if curl -fL --retry 2 --max-time 300 -o "${zip}" "${url}" \
         && unzip -tq "${zip}" >/dev/null 2>&1; then
        descargado=1; break
      fi
      aviso "No pude descargar un zip válido desde ${url}"
    done
    if (( ! descargado )); then
      aviso "SuiteCRM queda en inglés por ahora. Para ponerlo en castellano a mano:"
      aviso "  1) Descarga es_ES.zip de ${url_base}/ (o SUITECRM_ES_URL=<url> y re-ejecuta)."
      aviso "  2) En SuiteCRM: Admin > Module Loader > subir el zip > Install > Commit."
      aviso "  3) Admin > System Settings > Languages: mueve Español a Enabled y guarda."
      return 0
    fi
    # Seguridad: nada de rutas que salgan del destino.
    if grep -qE '(^|/)\.\.(/|$)' <<< "$(unzip -Z1 "${zip}")"; then
      aviso "El zip de idioma trae rutas sospechosas (..): no lo instalo."
      return 0
    fi
    local tmp; tmp="$(mktemp -d)"
    unzip -q -o "${zip}" -d "${tmp}"
    # Localizar la raíz del paquete (donde está manifest.php).
    local raiz=""
    if [[ -f "${tmp}/manifest.php" ]]; then raiz="${tmp}";
    else
      local manifiesto
      manifiesto="$(find "${tmp}" -maxdepth 2 -name manifest.php | head -n1)"
      [[ -n "${manifiesto}" ]] && raiz="$(dirname "${manifiesto}")"
    fi
    local origen=""
    if [[ -n "${raiz}" && -d "${raiz}/public/legacy" ]]; then origen="${raiz}/public/legacy";
    elif [[ -n "${raiz}" && -d "${raiz}/legacy" ]]; then origen="${raiz}/legacy";
    elif [[ -n "${raiz}" && -d "${raiz}/modules" ]]; then origen="${raiz}";
    fi
    if [[ -z "${origen}" ]]; then
      aviso "El zip de idioma no tiene la estructura esperada (manifest.php + modules/): no lo instalo."
      rm -rf "${tmp}"
      return 0
    fi
    log "Instalando archivos es_ES sobre ${legacy}…"
    cp -a "${origen}/." "${legacy}/"
    rm -f "${legacy}/manifest.php"
    rm -rf "${tmp}" "${zip}"
    find "${legacy}" -name 'es_es*' -exec chown www-data:www-data {} + 2>/dev/null || true
    if [[ ! -f "${legacy}/include/language/es_es.lang.php" ]]; then
      aviso "Tras copiar, no aparece include/language/es_es.lang.php: revisa el paquete."
      return 0
    fi
  fi
  # Activar es_ES por defecto + formatos de España (config_override,
  # bloque marcado para poder re-aplicarlo sin duplicar) y preferencia
  # del usuario admin. Se hace con PHP para no romper la sintaxis.
  local ayudante="/tmp/ia-local-idioma.php"
  cat > "${ayudante}" <<'PHP'
<?php
// Activa es_ES en SuiteCRM: config_override + preferencia del admin.
$legacy = $argv[1];
$claveBd = getenv('CLAVE_BD_TMP') ?: '';
$config = $legacy . '/config.php';
$sugar_config = [];
if (is_file($config)) { include $config; }
$deshabilitados = array_filter(array_map('trim',
    explode(',', (string)($sugar_config['disabled_languages'] ?? ''))));
$deshabilitados = array_values(array_diff($deshabilitados, ['es_es']));
$bloque = "// ia-local-idioma-inicio (instalador IA local: castellano)\n"
    . "\$sugar_config['default_language'] = 'es_es';\n"
    . "\$sugar_config['languages']['es_es'] = 'Español (ES)';\n"
    . "\$sugar_config['disabled_languages'] = '" . implode(',', $deshabilitados) . "';\n"
    . "\$sugar_config['default_date_format'] = 'd/m/Y';\n"
    . "\$sugar_config['default_time_format'] = 'H:i';\n"
    . "\$sugar_config['default_currency_iso4217'] = 'EUR';\n"
    . "\$sugar_config['default_currency_symbol'] = '€';\n"
    . "\$sugar_config['default_currency_name'] = 'Euro';\n"
    . "\$sugar_config['default_number_grouping_seperator'] = '.';\n"
    . "\$sugar_config['default_decimal_seperator'] = ',';\n"
    . "// ia-local-idioma-fin\n";
$override = $legacy . '/config_override.php';
$contenido = is_file($override) ? file_get_contents($override) : "<?php\n";
$contenido = preg_replace(
    '#// ia-local-idioma-inicio.*?// ia-local-idioma-fin\n#s', '', $contenido);
if (strpos($contenido, '<?php') !== 0) { $contenido = "<?php\n" . $contenido; }
file_put_contents($override, rtrim($contenido) . "\n" . $bloque);
// Preferencia del usuario admin (id 1): idioma y formatos.
if ($claveBd !== '') {
    try {
        $pdo = new PDO('mysql:host=127.0.0.1;dbname=suitecrm;charset=utf8mb4',
            'suitecrm', $claveBd, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
        $st = $pdo->prepare("SELECT id, contents FROM user_preferences
            WHERE assigned_user_id = '1' AND category = 'global' AND deleted = 0 LIMIT 1");
        $st->execute();
        $fila = $st->fetch(PDO::FETCH_ASSOC);
        $prefs = [];
        if ($fila) {
            $dec = @unserialize(base64_decode((string)$fila['contents']),
                ['allowed_classes' => false]);
            if (is_array($dec)) { $prefs = $dec; }
        }
        $prefs['language'] = 'es_es';
        $prefs['datef'] = 'd/m/Y';
        $prefs['timef'] = 'H:i';
        $codificado = base64_encode(serialize($prefs));
        if ($fila) {
            $up = $pdo->prepare('UPDATE user_preferences SET contents = ? WHERE id = ?');
            $up->execute([$codificado, $fila['id']]);
        } else {
            $in = $pdo->prepare("INSERT INTO user_preferences
                (id, category, assigned_user_id, contents, deleted, date_entered, date_modified)
                VALUES (UUID(), 'global', '1', ?, 0, NOW(), NOW())");
            $in->execute([$codificado]);
        }
    } catch (Throwable $e) {
        fwrite(STDERR, 'AVISO preferencia admin: ' . $e->getMessage() . "\n");
    }
}
echo "idioma aplicado\n";
PHP
  if sudo -u www-data env CLAVE_BD_TMP="${CLAVE_BD_SUITECRM:-}" "${PHP_BIN}" "${ayudante}" "${legacy}"; then
    IDIOMA_ES_OK=1
  else
    aviso "No pude aplicar la configuración de idioma es_ES; actívalo en Admin > System Settings > Languages."
  fi
  rm -f "${ayudante}"
  chown www-data:www-data "${legacy}/config_override.php" 2>/dev/null || true
  chmod 640 "${legacy}/config_override.php" 2>/dev/null || true
  # Cachés fuera para que las etiquetas nuevas se vean sin QR&R manual.
  rm -rf "${DIR_SUITECRM}/cache/prod" 2>/dev/null || true
  if [[ -d "${legacy}/cache" ]]; then
    find "${legacy}/cache" -mindepth 1 -delete 2>/dev/null || true
  fi
  ( cd "${DIR_SUITECRM}" && sudo -u www-data "${PHP_BIN}" bin/console cache:clear --no-warmup >/dev/null 2>&1 ) || true
  if (( IDIOMA_ES_OK )); then
    ok "SuiteCRM en castellano (es_ES por defecto, fecha d/m/Y, hora H:i, moneda EUR)"
  fi
}

# config.php y .env llevan la clave de BD: 640 www-data, no legibles por
# cualquier usuario local.
proteger_secretos_suitecrm() {
  local f
  for f in "${DIR_SUITECRM}/public/legacy/config.php" \
           "${DIR_SUITECRM}/.env" "${DIR_SUITECRM}/.env.local"; do
    if [[ -f "${f}" ]]; then
      chown www-data:www-data "${f}" 2>/dev/null || true
      chmod 640 "${f}"
    fi
  done
}

actualizar_site_url_suitecrm() {
  local ip="$1" config="${DIR_SUITECRM}/public/legacy/config.php"
  [[ -f "${config}" ]] || return 0
  if grep -q "'site_url' => 'http://${ip}'" "${config}"; then return 0; fi
  sed -i -E "s|'site_url' => '[^']*'|'site_url' => 'http://${ip}'|" "${config}"
  proteger_secretos_suitecrm
  rm -rf "${DIR_SUITECRM}/cache/prod" 2>/dev/null || true
  log "SuiteCRM site_url actualizado a http://${ip}"
}

# ---------------------------------------------------------------- Ollama
# Ollama no tiene autenticación: NO se ata a 0.0.0.0 por defecto. Se ata
# a la IP del bridge de Docker (172.17.0.1): el contenedor n8n llega vía
# host-gateway (= esa IP) y el host llega por esa misma IP; la LAN no.
# Solo con --ollama-tailscale se ata a 0.0.0.0 y ufw lo limita a
# Docker+Tailscale. Si no hay bridge y no hay cortafuegos, se exige
# confirmación explícita antes de exponerlo a toda la red.
decidir_bind_ollama() {
  if (( OPT_OLLAMA_TAILSCALE )); then
    OLLAMA_BIND="0.0.0.0"; OLLAMA_URL_HOST="127.0.0.1"
    aviso "Ollama escuchará en 0.0.0.0 (--ollama-tailscale): ufw debe limitarlo a Docker+Tailscale."
    if (( OPT_SIN_CORTAFUEGOS )); then
      aviso "Con --sin-cortafuegos y --ollama-tailscale, Ollama queda abierto SIN CLAVE a toda la red."
      confirmar "¿Seguro que quieres Ollama abierto a toda la red sin clave?" \
        || morir "Cancelado: quita --sin-cortafuegos o --ollama-tailscale."
    fi
  elif [[ -n "${IP_BRIDGE_DOCKER}" ]]; then
    OLLAMA_BIND="${IP_BRIDGE_DOCKER}"; OLLAMA_URL_HOST="${IP_BRIDGE_DOCKER}"
    log "Ollama atado al bridge de Docker (${OLLAMA_BIND}): accesible desde n8n y el host, no desde la LAN."
  else
    OLLAMA_BIND="0.0.0.0"; OLLAMA_URL_HOST="127.0.0.1"
    aviso "No detecto el bridge de Docker: Ollama tendría que escuchar en 0.0.0.0."
    if (( OPT_SIN_CORTAFUEGOS )); then
      aviso "Con --sin-cortafuegos eso lo deja abierto SIN CLAVE a toda la red."
      confirmar "¿Seguro que quieres Ollama abierto a toda la red sin clave?" \
        || morir "Cancelado: activa el cortafuegos (quita --sin-cortafuegos) o arregla Docker."
    else
      aviso "ufw limitará 11434 a la subred de la red Docker de n8n y Tailscale solo si se pidió."
    fi
  fi
}

instalar_ollama() {
  if command -v ollama >/dev/null 2>&1; then
    log "Ollama ya instalado: $(ollama --version 2>/dev/null | head -n1)"
  else
    log "Instalando Ollama (instalador oficial)…"
    curl -fsSL https://ollama.com/install.sh | sh
  fi
  decidir_bind_ollama
  # Contexto amplio para agentes de código (la doc recomienda >= 64000;
  # en CPU/RAM justa se acota para no agotar la memoria).
  local ctx=32768 paralelo=1
  if (( VRAM_GB >= 12 || RAM_GB >= 32 )); then ctx=65536; fi
  if (( VRAM_GB >= 8 )); then paralelo=2; fi
  mkdir -p /etc/systemd/system/ollama.service.d
  cat > /etc/systemd/system/ollama.service.d/ia-local.conf <<EOF
[Service]
Environment="OLLAMA_HOST=${OLLAMA_BIND}:${PUERTO_OLLAMA}"
Environment="OLLAMA_CONTEXT_LENGTH=${ctx}"
Environment="OLLAMA_NUM_PARALLEL=${paralelo}"
Environment="OLLAMA_KEEP_ALIVE=30m"
EOF
  systemctl daemon-reload
  systemctl enable ollama >/dev/null 2>&1 || true
  systemctl restart ollama
  for _ in $(seq 1 30); do
    curl -fsS "http://${OLLAMA_URL_HOST}:${PUERTO_OLLAMA}/api/version" >/dev/null 2>&1 && break
    sleep 2
  done
  curl -fsS "http://${OLLAMA_URL_HOST}:${PUERTO_OLLAMA}/api/version" >/dev/null \
    || morir "Ollama no responde en ${OLLAMA_URL_HOST}:${PUERTO_OLLAMA} (bind ${OLLAMA_BIND}). Revisa: journalctl -u ollama"
  ok "Ollama en marcha en ${OLLAMA_BIND}:${PUERTO_OLLAMA} (contexto ${ctx}, paralelo ${paralelo})"
  # El CLI ollama habla con OLLAMA_HOST: apuntarlo al bind elegido.
  export OLLAMA_HOST="${OLLAMA_URL_HOST}:${PUERTO_OLLAMA}"
  local modelo
  for modelo in "${MODELO_PRINCIPAL}" "${MODELO_CLASIFICADOR}" "${MODELO_EMBEDDINGS}"; do
    # Tolerante a :latest (ollama list muestra tag explícito).
    if ollama list 2>/dev/null | awk -v m="${modelo}" '$1==m || $1==m":latest" {f=1} END {exit !f}'; then
      log "Modelo ya presente: ${modelo}"
    else
      log "Descargando modelo ${modelo} (puede tardar)…"
      ollama pull "${modelo}" || morir "No pude descargar ${modelo}. ¿Tag válido en ollama.com/library?"
    fi
  done
  ok "Modelos listos: $(ollama list 2>/dev/null | awk 'NR>1 {print $1}' | tr '\n' ' ')"
}

# ---------------------------------------------------------------- OpenCode
escribir_config_opencode() {
  local hogar="$1" usuario="$2"
  local dir_config="${hogar}/.config/opencode"
  mkdir -p "${dir_config}" "${hogar}/proyecto-ia"
  # ~/.config debe ser del usuario y transitable (una umask 077 previa
  # pudo dejarlo root:700 y OpenCode no leería su configuración).
  chown "${usuario}:${usuario}" "${hogar}/.config" 2>/dev/null || true
  chmod 755 "${hogar}/.config" "${dir_config}" "${hogar}/proyecto-ia" 2>/dev/null || true
  # Formato nativo OpenCode V2 (providers/permissions). Ollama escucha
  # en el bridge de Docker (o 127.0.0.1 si va en 0.0.0.0): baseURL a juego.
  # Permisos: preguntar antes de editar/ejecutar; sudo denegado siempre.
  cat > "${dir_config}/opencode.json" <<EOF
{
  "\$schema": "https://opencode.ai/config.json",
  "model": "ollama/${MODELO_PRINCIPAL}",
  "small_model": "ollama/${MODELO_CLASIFICADOR}",
  "share": "disabled",
  "providers": {
    "ollama": {
      "settings": { "baseURL": "http://${OLLAMA_URL_HOST}:${PUERTO_OLLAMA}/v1" }
    }
  },
  "permissions": [
    { "action": "edit", "resource": "*", "effect": "ask" },
    { "action": "shell", "resource": "*", "effect": "ask" },
    { "action": "shell", "resource": "git status *", "effect": "allow" },
    { "action": "shell", "resource": "git diff *", "effect": "allow" },
    { "action": "shell", "resource": "systemctl status *", "effect": "allow" },
    { "action": "shell", "resource": "journalctl *", "effect": "allow" },
    { "action": "shell", "resource": "rm *", "effect": "deny" },
    { "action": "shell", "resource": "sudo *", "effect": "deny" },
    { "action": "webfetch", "resource": "*", "effect": "ask" }
  ]
}
EOF
  chown -R "${usuario}:${usuario}" "${dir_config}" "${hogar}/proyecto-ia" 2>/dev/null || true
  chmod 644 "${dir_config}/opencode.json" 2>/dev/null || true
}

instalar_opencode() {
  local bin="${HOGAR_OBJETIVO}/.opencode/bin/opencode"
  if [[ -x "${bin}" ]]; then
    log "OpenCode ya instalado para ${USUARIO_OBJETIVO}"
  else
    log "Instalando OpenCode para ${USUARIO_OBJETIVO} (instalador oficial V2)…"
    # El instalador deja el binario en ~/.opencode/bin/opencode.
    su - "${USUARIO_OBJETIVO}" -c 'curl -fsSL https://opencode.ai/v2/install | bash' \
      || morir "Falló la instalación de OpenCode"
  fi
  [[ -x "${bin}" ]] || morir "No encuentro el binario de OpenCode en ${bin}"
  escribir_config_opencode "${HOGAR_OBJETIVO}" "${USUARIO_OBJETIVO}"
  # Servicio opencode serve accesible por red, con contraseña.
  mkdir -p "${DIR_ESTADO}"
  local umask_previo; umask_previo="$(umask)"; umask 077
  printf 'OPENCODE_PASSWORD=%s\n' "${CLAVE_OPENCODE_SERVE}" > "${DIR_ESTADO}/opencode.env"
  chmod 600 "${DIR_ESTADO}/opencode.env"
  umask "${umask_previo}"
  cat > /etc/systemd/system/opencode.service <<EOF
[Unit]
Description=OpenCode serve (IA local)
After=network-online.target ollama.service
Wants=network-online.target

[Service]
Type=simple
User=${USUARIO_OBJETIVO}
WorkingDirectory=${HOGAR_OBJETIVO}/proyecto-ia
EnvironmentFile=${DIR_ESTADO}/opencode.env
Environment=HOME=${HOGAR_OBJETIVO}
ExecStart=${bin} serve --hostname 0.0.0.0 --port ${PUERTO_OPENCODE}
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF
  systemctl daemon-reload
  systemctl enable opencode >/dev/null 2>&1 || true
  systemctl restart opencode
  esperar_http "http://${IP_LAN}:${PUERTO_OPENCODE}/" "OpenCode serve" 1
  ok "OpenCode listo: terminal 'opencode' y servicio en http://${IP_LAN}:${PUERTO_OPENCODE}/"
}

# ---------------------------------------------------------------- Docker+n8n
# IP y subred del bridge por defecto de Docker (para atar Ollama y la
# regla ufw a la subred concreta, no a todo 172.16.0.0/12).
detectar_bridge_docker() {
  IP_BRIDGE_DOCKER=""
  if command -v docker >/dev/null 2>&1; then
    IP_BRIDGE_DOCKER="$(docker network inspect bridge \
      -f '{{(index .IPAM.Config 0).Gateway}}' 2>/dev/null || true)"
    local subred
    subred="$(docker network inspect bridge \
      -f '{{(index .IPAM.Config 0).Subnet}}' 2>/dev/null || true)"
    [[ -n "${subred}" ]] && SUBRED_DOCKER="${subred}"
  fi
  if [[ -z "${IP_BRIDGE_DOCKER}" ]]; then
    IP_BRIDGE_DOCKER="$(ip -4 -o addr show dev docker0 2>/dev/null | awk '{split($4,a,"/"); print a[1]}' | head -n1)"
  fi
  [[ "${IP_BRIDGE_DOCKER}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || IP_BRIDGE_DOCKER=""
  log "Bridge Docker: ${IP_BRIDGE_DOCKER:-no detectado} (subred ${SUBRED_DOCKER})"
}

# Subred real de una red Docker (vacía si no existe o no se puede leer).
subred_de_red_docker() {
  local subred
  subred="$(docker network inspect "$1" \
    -f '{{(index .IPAM.Config 0).Subnet}}' 2>/dev/null || true)"
  [[ "${subred}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+/[0-9]+$ ]] || subred=""
  printf '%s' "${subred}"
}

# Red explícita de n8n, creada ANTES que el contenedor (primera
# instalación y re-ejecución): así su subred se conoce antes de levantar
# nada y la regla ufw de Ollama se pone para la subred de la que de
# verdad vendrá el tráfico. Si ya existe (re-ejecución o contenedor de
# una versión anterior recreado por compose), se conserva tal cual.
asegurar_red_n8n() {
  command -v docker >/dev/null 2>&1 || return 0
  if ! docker network inspect "${RED_N8N}" >/dev/null 2>&1; then
    docker network create "${RED_N8N}" >/dev/null 2>&1 || true
  fi
  SUBRED_RED_N8N="$(subred_de_red_docker "${RED_N8N}")"
  if [[ -n "${SUBRED_RED_N8N}" ]]; then
    log "Red Docker de n8n: ${RED_N8N} (subred ${SUBRED_RED_N8N})"
  else
    aviso "No pude crear o leer la red Docker ${RED_N8N}; la regla ufw de Ollama se verificará tras levantar n8n."
  fi
}

# Subred de la red en la que está DE VERDAD el contenedor ia-n8n ya
# creado (cubre contenedores de versiones anteriores en la red por
# defecto de Compose, p. ej. n8n_default en 172.18.0.0/16).
detectar_subred_contenedor_n8n() {
  command -v docker >/dev/null 2>&1 || return 0
  local redes red subred
  redes="$(docker inspect ia-n8n \
    -f '{{range $nombre, $red := .NetworkSettings.Networks}}{{$nombre}} {{end}}' \
    2>/dev/null || true)"
  for red in ${redes}; do
    subred="$(subred_de_red_docker "${red}")"
    if [[ -n "${subred}" ]]; then
      SUBRED_RED_N8N="${subred}"
      log "Contenedor ia-n8n en la red ${red} (subred ${SUBRED_RED_N8N})"
      return 0
    fi
  done
}

# Regla ufw de Ollama para la subred real de la red de n8n (idempotente:
# ufw ignora duplicados). Sin cortafuegos no hay nada que asegurar.
asegurar_regla_ollama_n8n() {
  (( OPT_SIN_CORTAFUEGOS )) && return 0
  command -v ufw >/dev/null 2>&1 || return 0
  [[ -n "${SUBRED_RED_N8N}" ]] || return 0
  ufw allow from "${SUBRED_RED_N8N}" to any port "${PUERTO_OLLAMA}" proto tcp comment 'ia-local' >/dev/null
  log "Regla ufw de Ollama: ${PUERTO_OLLAMA} permitido desde la red de n8n (${SUBRED_RED_N8N})"
}

instalar_docker() {
  if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
    log "Docker ya instalado: $(docker --version)"
    systemctl enable --now docker >/dev/null 2>&1 || true
    detectar_bridge_docker
    asegurar_red_n8n
    return 0
  fi
  log "Instalando Docker Engine desde el repo oficial…"
  install -m 0755 -d /etc/apt/keyrings
  if curl -fsSL "https://download.docker.com/linux/${DISTRO_ID}/gpg" -o /etc/apt/keyrings/docker.asc 2>/dev/null; then
    chmod a+r /etc/apt/keyrings/docker.asc
    cat > /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/${DISTRO_ID}
Suites: ${DISTRO_CODENAME}
Components: stable
Architectures: ${ARQUITECTURA}
Signed-By: /etc/apt/keyrings/docker.asc
EOF
    if ! apt_actualizar; then
      # Codename aún no publicado por Docker: retirar fuente y fallback.
      aviso "El repo de Docker no publica para ${DISTRO_CODENAME}: retiro su fuente y uso el paquete de la distro."
      rm -f /etc/apt/sources.list.d/docker.sources
      apt_actualizar || morir "apt-get update sigue fallando sin el repo de Docker."
    fi
  fi
  local candidata
  candidata="$(candidato_apt docker-ce)"
  if [[ -n "${candidata}" && "${candidata}" != "(ninguno)" && "${candidata}" != "(none)" ]]; then
    apt_instalar docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
  else
    # Debian 11 ya no está en la lista soportada de Docker: reserva con el
    # paquete de la distro (docker.io + docker-compose clásico).
    aviso "docker-ce no disponible para ${DISTRO_CODENAME}; uso docker.io de la distro."
    apt_instalar docker.io docker-compose || apt_instalar docker.io
  fi
  systemctl enable --now docker
  detectar_bridge_docker
  asegurar_red_n8n
  # El usuario objetivo puede usar docker sin sudo (equivalente a root: ojo).
  if [[ "${USUARIO_OBJETIVO}" != "root" ]]; then
    usermod -aG docker "${USUARIO_OBJETIVO}" || true
  fi
  ok "Docker: $(docker --version)"
}

comando_compose() {
  if docker compose version >/dev/null 2>&1; then echo "docker compose";
  elif command -v docker-compose >/dev/null 2>&1; then echo "docker-compose";
  else echo ""; fi
}

# Genera el compose de n8n atando el puerto a la IP LAN (y a la de Tailscale
# si existe): Docker publica puertos saltándose ufw, así que el bind es la
# barrera real frente a otras redes.
# Volumen de n8n con nombre fijo (ia-n8n-data) para que copias y
# desinstalador lo encuentren; si una instalación anterior creó el
# volumen con el nombre por defecto de Compose, se conserva ese para
# no perder los datos al re-ejecutar.
elegir_volumen_n8n() {
  if docker volume inspect ia-n8n-data >/dev/null 2>&1; then
    VOLUMEN_N8N="ia-n8n-data"
  elif docker volume inspect n8n_n8n_data >/dev/null 2>&1; then
    VOLUMEN_N8N="n8n_n8n_data"
    aviso "Conservo el volumen n8n existente (${VOLUMEN_N8N}) para no perder datos."
  else
    VOLUMEN_N8N="ia-n8n-data"
  fi
}

generar_compose_n8n() {
  local ip_lan="$1" ip_ts="${2:-}"
  mkdir -p "${DIR_N8N}"
  {
    echo "# Generado por instalar-ia-local.sh — no editar a mano (se regenera)."
    echo "services:"
    echo "  n8n:"
    echo "    image: docker.n8n.io/n8nio/n8n:latest"
    echo "    container_name: ia-n8n"
    echo "    restart: unless-stopped"
    echo "    ports:"
    echo "      - \"${ip_lan}:${PUERTO_N8N}:${PUERTO_N8N}\""
    if [[ -n "${ip_ts}" ]]; then
      echo "      - \"${ip_ts}:${PUERTO_N8N}:${PUERTO_N8N}\""
    fi
    cat <<EOF
    environment:
      - N8N_HOST=0.0.0.0
      - N8N_PORT=${PUERTO_N8N}
      - N8N_PROTOCOL=http
      - N8N_WEBHOOK_URL=http://${ip_lan}:${PUERTO_N8N}/
      - WEBHOOK_URL=http://${ip_lan}:${PUERTO_N8N}/
      - N8N_SECURE_COOKIE=false
      - N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true
      - GENERIC_TIMEZONE=${ZONA_HORARIA}
      - TZ=${ZONA_HORARIA}
EOF
    if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
      # Owner preaprovisionado (n8n >= 2.17): sin pantalla de registro
      # que otro pueda reclamar. El hash bcrypt lleva $: en compose
      # cada $ se escapa como $$. Ojo: con MANAGED_BY_ENV n8n reaplica
      # correo/clave en cada arranque y bloquea cambiarlos en la web;
      # para liberarlo, ver README.
      local hash_escapado="${HASH_N8N_OWNER//\$/\$\$}"
      echo "      - N8N_INSTANCE_OWNER_MANAGED_BY_ENV=true"
      echo "      - N8N_INSTANCE_OWNER_EMAIL=${EMAIL_N8N_OWNER}"
      echo "      - N8N_INSTANCE_OWNER_FIRST_NAME=Admin"
      echo "      - N8N_INSTANCE_OWNER_LAST_NAME=IA Local"
      echo "      - N8N_INSTANCE_OWNER_PASSWORD_HASH=${hash_escapado}"
    fi
    cat <<EOF
    volumes:
      - n8n_data:/home/node/.n8n
    extra_hosts:
      - "host.docker.internal:host-gateway"
volumes:
  n8n_data:
    name: ${VOLUMEN_N8N}
networks:
  default:
    name: ${RED_N8N}
    external: true
EOF
  } > "${DIR_N8N}/docker-compose.yml"
  # El compose puede llevar el hash del owner: solo root.
  chmod 600 "${DIR_N8N}/docker-compose.yml"
}

instalar_n8n() {
  elegir_volumen_n8n
  # Hash bcrypt de la clave owner pedida (PHP ya está instalado).
  if [[ -n "${CLAVE_N8N_OWNER:-}" && -z "${HASH_N8N_OWNER:-}" ]]; then
    HASH_N8N_OWNER="$(CLAVE_TMP="${CLAVE_N8N_OWNER}" "${PHP_BIN}" -r 'echo password_hash(getenv("CLAVE_TMP"), PASSWORD_BCRYPT);')"
    [[ "${HASH_N8N_OWNER}" == \$2* ]] || morir "No pude generar el hash bcrypt de la clave de n8n."
    guardar_secretos
  fi
  asegurar_red_n8n
  generar_compose_n8n "${IP_LAN}" "${IP_TAILSCALE:-}"
  local compose
  compose="$(comando_compose)"
  [[ -n "${compose}" ]] || morir "No hay docker compose disponible"
  log "Levantando n8n (imagen oficial, SQLite, volumen persistente)…"
  ( cd "${DIR_N8N}" && ${compose} pull -q && ${compose} up -d )
  # Healthcheck ya con el cortafuegos activo (se configura al principio).
  esperar_http "http://${IP_LAN}:${PUERTO_N8N}/healthz" "n8n"
  # La regla ufw de Ollama debe cubrir la subred real del contenedor ya
  # creado (no la del bridge): se detecta y se asegura aquí, y se
  # comprueba la conexión n8n -> Ollama de verdad.
  detectar_subred_contenedor_n8n
  asegurar_regla_ollama_n8n
  if docker exec ia-n8n wget -qO- --timeout=5 \
       "http://host.docker.internal:${PUERTO_OLLAMA}/api/version" >/dev/null 2>&1; then
    ok "n8n llega a Ollama (host.docker.internal:${PUERTO_OLLAMA})"
  else
    aviso "n8n NO llega a Ollama en host.docker.internal:${PUERTO_OLLAMA}: revisa que Ollama corre (systemctl status ollama) y la regla ufw desde ${SUBRED_RED_N8N:-la red de n8n}."
  fi
  if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
    ok "n8n: cuenta propietaria ${EMAIL_N8N_OWNER} creada con la clave pedida (sin pantalla de registro)."
  else
    log "n8n: cuenta propietaria preexistente, sin tocar."
  fi
}

# ---------------------------------------------------------------- Tailscale
TAILSCALE_INSTALADO_POR_SCRIPT=0
IP_TAILSCALE=""

detectar_ip_tailscale() {
  IP_TAILSCALE=""
  if command -v tailscale >/dev/null 2>&1; then
    local ip
    ip="$(tailscale ip -4 2>/dev/null | head -n1 || true)"
    if [[ "${ip}" =~ ^100\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
      IP_TAILSCALE="${ip}"
    fi
  fi
}

instalar_tailscale() {
  if command -v tailscale >/dev/null 2>&1; then
    log "Tailscale ya instalado: $(tailscale version 2>/dev/null | head -n1)"
    # Si una ejecución anterior lo instaló, se conserva la marca.
    if [[ -r "${F_ESTADO}" ]] && grep -q "TAILSCALE_INSTALADO_POR_SCRIPT='1'" "${F_ESTADO}"; then
      TAILSCALE_INSTALADO_POR_SCRIPT=1
    fi
  else
    log "Instalando Tailscale desde su repo oficial…"
    install -m 0755 -d /usr/share/keyrings
    if curl -fsSL "https://pkgs.tailscale.com/stable/${DISTRO_ID}/${DISTRO_CODENAME}.noarmor.gpg" \
         -o /usr/share/keyrings/tailscale-archive-keyring.gpg 2>/dev/null && \
       curl -fsSL "https://pkgs.tailscale.com/stable/${DISTRO_ID}/${DISTRO_CODENAME}.tailscale-keyring.list" \
         -o /etc/apt/sources.list.d/tailscale.list 2>/dev/null; then
      if ! apt_actualizar; then
        aviso "El repo de Tailscale no publica para ${DISTRO_CODENAME}: retiro su fuente."
        rm -f /etc/apt/sources.list.d/tailscale.list
        apt_actualizar || true
        aviso "Tailscale queda sin instalar; el resto del stack sigue."
        return 0
      fi
      if apt_instalar tailscale; then
        TAILSCALE_INSTALADO_POR_SCRIPT=1
      else
        aviso "El paquete tailscale no se pudo instalar para ${DISTRO_CODENAME}."
      fi
    else
      aviso "El repo de Tailscale no publica para ${DISTRO_ID}/${DISTRO_CODENAME} (Debian 11 puede estar retirado)."
      aviso "Tailscale queda sin instalar; el resto del stack sigue."
      return 0
    fi
  fi
  systemctl enable --now tailscaled >/dev/null 2>&1 || true
  detectar_ip_tailscale
  if [[ -n "${IP_TAILSCALE}" ]]; then
    ok "Tailscale autenticado: ${IP_TAILSCALE}"
  elif [[ -n "${OPT_TS_AUTHKEY}" ]]; then
    log "Autenticando Tailscale con authkey (hostname ${NOMBRE_EQUIPO})…"
    local args=(up --auth-key="${OPT_TS_AUTHKEY}" --hostname="${NOMBRE_EQUIPO}")
    if (( OPT_TS_SUBNET_ROUTER )); then
      activar_ip_forward
      args+=(--advertise-routes="${SUBRED_LAN}")
    fi
    if tailscale "${args[@]}"; then
      detectar_ip_tailscale
      ok "Tailscale autenticado: ${IP_TAILSCALE:-sin IP aún}"
      if (( OPT_TS_SUBNET_ROUTER )); then
        aviso "Subnet router: aprueba la ruta ${SUBRED_LAN} en la consola de Tailscale (Machines > Subnets)."
      fi
    else
      aviso "tailscale up con authkey falló; autentica a mano: sudo tailscale up"
    fi
  else
    log "Tailscale instalado sin autenticar. Cuando quieras: sudo tailscale up"
    if (( OPT_TS_SUBNET_ROUTER )); then
      activar_ip_forward
      log "Subnet router preparado: tras autenticar ejecuta:"
      log "  sudo tailscale set --advertise-routes=${SUBRED_LAN}"
      log "  y aprueba la ruta en la consola de Tailscale."
    fi
  fi
  # Si ya estaba autenticado y se pide subnet router sin authkey:
  if [[ -n "${IP_TAILSCALE}" ]] && (( OPT_TS_SUBNET_ROUTER )) && [[ -z "${OPT_TS_AUTHKEY}" ]]; then
    activar_ip_forward
    tailscale set --advertise-routes="${SUBRED_LAN}" || true
    aviso "Ruta ${SUBRED_LAN} anunciada: apruébala en la consola de Tailscale."
  fi
}

activar_ip_forward() {
  cat > /etc/sysctl.d/99-tailscale.conf <<'EOF'
net.ipv4.ip_forward = 1
net.ipv6.conf.all.forwarding = 1
EOF
  sysctl -p /etc/sysctl.d/99-tailscale.conf >/dev/null
}

# ---------------------------------------------------------------- cortafuegos
# Se configura y ACTIVA justo tras detectar la red, antes de instalar o
# levantar ningún servicio: así no hay ventana en la que Apache/Ollama/
# OpenCode/n8n queden expuestos sin cortafuegos (p. ej. que otro reclame
# la cuenta owner de n8n en el primer acceso). Activar ufw antes de
# instalar Docker evita además que Docker deje reglas inconsistentes.
# Reglas sobre tailscale0 (idempotentes: se aplican al configurar ufw y
# se reaplican tras instalar Tailscale, por si la interfaz aún no existía).
aplicar_reglas_tailscale() {
  (( OPT_SIN_CORTAFUEGOS )) && return 0
  local puerto
  for puerto in 22 80 "${PUERTO_N8N}" "${PUERTO_OPENCODE}"; do
    ufw allow in on tailscale0 to any port "${puerto}" proto tcp comment 'ia-local' >/dev/null 2>&1 || true
  done
  if (( OPT_OLLAMA_TAILSCALE )); then
    ufw allow in on tailscale0 to any port "${PUERTO_OLLAMA}" proto tcp comment 'ia-local' >/dev/null 2>&1 || true
  fi
}

configurar_cortafuegos() {
  if (( OPT_SIN_CORTAFUEGOS )); then
    aviso "Cortafuegos omitido por --sin-cortafuegos: 80/${PUERTO_N8N}/${PUERTO_OPENCODE} quedan abiertos a quien llegue a la IP (n8n atado a la IP LAN; Ollama atado al bridge de Docker salvo --ollama-tailscale)."
    return 0
  fi
  log "Configurando ufw (solo LAN y Tailscale; Ollama cerrado a la LAN)…"
  # ufw viene en los paquetes base, pero si falta (repo caído,
  # instalación parcial anterior) se instala aquí antes de usarlo.
  if ! command -v ufw >/dev/null 2>&1; then
    aviso "ufw no está instalado: lo instalo antes de configurar el cortafuegos."
    apt_actualizar || morir "apt-get update falló y ufw no está instalado: no puedo configurar el cortafuegos. Instala ufw a mano o re-ejecuta con --sin-cortafuegos."
    apt_instalar ufw || morir "No pude instalar ufw. Instálalo a mano (apt-get install ufw) o re-ejecuta con --sin-cortafuegos."
    command -v ufw >/dev/null 2>&1 || morir "ufw sigue sin aparecer tras instalarlo (¿PATH?). Revisa /usr/sbin/ufw."
  fi
  ufw default deny incoming >/dev/null
  ufw default allow outgoing >/dev/null
  local puerto
  for puerto in 22 80 "${PUERTO_N8N}" "${PUERTO_OPENCODE}"; do
    ufw allow from "${SUBRED_LAN}" to any port "${puerto}" proto tcp comment 'ia-local' >/dev/null
  done
  aplicar_reglas_tailscale
  # No cortarse el SSH actual si el cliente está fuera de la subred LAN.
  if [[ -n "${CLIENTE_SSH}" ]]; then
    ufw allow from "${CLIENTE_SSH}" to any port 22 proto tcp comment 'ia-local' >/dev/null
  fi
  # Ollama: solo desde la subred de la red Docker de n8n, no desde todo
  # 172.16.0.0/12. En este punto Docker puede no estar instalado y la
  # red de n8n aún no existir: se pone la del bridge como provisional y
  # ajustar_regla_ollama_docker la corrige a la real tras crear la red
  # (y se vuelve a asegurar tras levantar el contenedor).
  ufw allow from "${SUBRED_DOCKER}" to any port "${PUERTO_OLLAMA}" proto tcp comment 'ia-local' >/dev/null
  if (( OPT_OLLAMA_TAILSCALE )); then
    aviso "Ollama accesible vía Tailscale: cualquiera en tu tailnet puede usarlo sin clave."
  fi
  ufw --force enable >/dev/null
  ok "ufw activo: 22/80/${PUERTO_N8N}/${PUERTO_OPENCODE} desde ${SUBRED_LAN} y tailscale0; ${PUERTO_OLLAMA} solo desde la red Docker de n8n"
}

# Tras instalar Docker y crear la red de n8n, la regla de Ollama pasa a
# la subred REAL de esa red (la provisional era la del bridge, de donde
# no viene el tráfico del contenedor). La provisional se retira si no
# coincide, para no dejar Ollama abierto a redes que no lo necesitan.
ajustar_regla_ollama_docker() {
  (( OPT_SIN_CORTAFUEGOS )) && return 0
  asegurar_red_n8n
  asegurar_regla_ollama_n8n
  if [[ -n "${SUBRED_RED_N8N}" && "${SUBRED_DOCKER}" != "${SUBRED_RED_N8N}" ]]; then
    ufw delete allow from "${SUBRED_DOCKER}" to any port "${PUERTO_OLLAMA}" proto tcp >/dev/null 2>&1 || true
  fi
  if [[ -n "${SUBRED_RED_N8N}" && "${SUBRED_RED_N8N}" != "172.17.0.0/16" ]]; then
    ufw delete allow from 172.17.0.0/16 to any port "${PUERTO_OLLAMA}" proto tcp >/dev/null 2>&1 || true
  fi
}

# ---------------------------------------------------------------- actualizador IP
instalar_actualizador_ip() {
  log "Instalando actualizador de IP (arranque + cada 5 min)…"
  cat > /usr/local/sbin/ia-local-actualizar-ip.sh <<'EOS'
#!/usr/bin/env bash
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:${PATH:-}"
# Re-detecta IP LAN, subred y Tailscale; si cambiaron, regenera el
# compose de n8n y SOLO si compose up + healthcheck pasan actualiza
# site_url de SuiteCRM, reglas ufw de subred, estado y credenciales.
# Si algo falla, el estado queda con los valores viejos y el timer
# reintenta a los 5 minutos.
set -Eeuo pipefail
DIR_ESTADO=/etc/ia-local
# shellcheck disable=SC1091
. "${DIR_ESTADO}/estado.env"
# shellcheck disable=SC1091
. "${DIR_ESTADO}/secretos.env"
SIN_CORTAFUEGOS="${SIN_CORTAFUEGOS:-0}"
VOLUMEN_N8N="${VOLUMEN_N8N:-ia-n8n-data}"
RED_N8N="${RED_N8N:-ia-n8n-net}"
SUBRED_LAN="${SUBRED_LAN:-}"
ruta="$(ip -4 route get 1.1.1.1 2>/dev/null || true)"
IP_NUEVA="$(echo "${ruta}" | awk '{for(i=1;i<=NF;i++) if($i=="src") print $(i+1)}' | head -n1)"
IFACE="$(echo "${ruta}" | awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1)}' | head -n1)"
[[ -n "${IP_NUEVA}" ]] || exit 0
cidr=""
if [[ -n "${IFACE}" ]]; then
  cidr="$(ip -4 -o addr show dev "${IFACE}" 2>/dev/null \
    | awk -v ip="${IP_NUEVA}" '{split($4,a,"/"); if (a[1]==ip) print $4}' | head -n1)"
fi
SUBRED_NUEVA="${SUBRED_LAN}"
if [[ -n "${cidr}" ]]; then
  SUBRED_NUEVA="$(python3 -c 'import ipaddress,sys; print(ipaddress.ip_interface(sys.argv[1]).network)' "${cidr}" 2>/dev/null || echo "${SUBRED_LAN}")"
fi
IP_TS_NUEVA=""
if command -v tailscale >/dev/null 2>&1; then
  candidata="$(tailscale ip -4 2>/dev/null | head -n1 || true)"
  [[ "${candidata}" =~ ^100\. ]] && IP_TS_NUEVA="${candidata}"
fi
if [[ "${IP_NUEVA}" == "${IP_LAN}" && "${IP_TS_NUEVA}" == "${IP_TAILSCALE:-}" \
      && "${SUBRED_NUEVA}" == "${SUBRED_LAN}" ]]; then
  exit 0
fi
logger -t ia-local "IP cambió: LAN ${IP_LAN} -> ${IP_NUEVA}, subred ${SUBRED_LAN} -> ${SUBRED_NUEVA}, Tailscale ${IP_TAILSCALE:-} -> ${IP_TS_NUEVA}"
# 1) n8n: regenerar compose con los nuevos binds y recrear.
mkdir -p /opt/ia-local/n8n
{
  echo "# Generado por ia-local-actualizar-ip.sh — no editar a mano."
  echo "services:"
  echo "  n8n:"
  echo "    image: docker.n8n.io/n8nio/n8n:latest"
  echo "    container_name: ia-n8n"
  echo "    restart: unless-stopped"
  echo "    ports:"
  echo "      - \"${IP_NUEVA}:5678:5678\""
  [[ -n "${IP_TS_NUEVA}" ]] && echo "      - \"${IP_TS_NUEVA}:5678:5678\""
  cat <<EOF2
    environment:
      - N8N_HOST=0.0.0.0
      - N8N_PORT=5678
      - N8N_PROTOCOL=http
      - N8N_WEBHOOK_URL=http://${IP_NUEVA}:5678/
      - WEBHOOK_URL=http://${IP_NUEVA}:5678/
      - N8N_SECURE_COOKIE=false
      - N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true
      - GENERIC_TIMEZONE=Europe/Madrid
      - TZ=Europe/Madrid
EOF2
  if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
    hash_escapado="${HASH_N8N_OWNER//\$/\$\$}"
    echo "      - N8N_INSTANCE_OWNER_MANAGED_BY_ENV=true"
    echo "      - N8N_INSTANCE_OWNER_EMAIL=${EMAIL_N8N_OWNER:-}"
    echo "      - N8N_INSTANCE_OWNER_FIRST_NAME=Admin"
    echo "      - N8N_INSTANCE_OWNER_LAST_NAME=IA Local"
    echo "      - N8N_INSTANCE_OWNER_PASSWORD_HASH=${hash_escapado}"
  fi
  cat <<EOF2
    volumes:
      - n8n_data:/home/node/.n8n
    extra_hosts:
      - "host.docker.internal:host-gateway"
volumes:
  n8n_data:
    name: ${VOLUMEN_N8N}
networks:
  default:
    name: ${RED_N8N}
    external: true
EOF2
} > /opt/ia-local/n8n/docker-compose.yml
chmod 600 /opt/ia-local/n8n/docker-compose.yml
if docker compose version >/dev/null 2>&1; then COMPOSE="docker compose";
elif command -v docker-compose >/dev/null 2>&1; then COMPOSE="docker-compose";
else COMPOSE=""; fi
if [[ -z "${COMPOSE}" ]]; then
  logger -t ia-local "ERROR: sin docker compose; no actualizo estado ni URLs."
  exit 1
fi
# La red de n8n es externa: si no existe (p. ej. se borró a mano), se
# crea y se asegura la regla ufw de Ollama para su subred real.
if ! docker network inspect "${RED_N8N}" >/dev/null 2>&1; then
  docker network create "${RED_N8N}" >/dev/null 2>&1 || true
fi
subred_red_n8n="$(docker network inspect "${RED_N8N}" -f '{{(index .IPAM.Config 0).Subnet}}' 2>/dev/null || true)"
if [[ "${subred_red_n8n}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+/[0-9]+$ \
      && "${SIN_CORTAFUEGOS}" != "1" ]] && command -v ufw >/dev/null 2>&1; then
  ufw allow from "${subred_red_n8n}" to any port 11434 proto tcp comment 'ia-local' >/dev/null 2>&1 || true
fi
# Sin || true: si compose up falla, no se marca el cambio como hecho.
if ! (cd /opt/ia-local/n8n && ${COMPOSE} up -d); then
  logger -t ia-local "ERROR: compose up falló con la IP ${IP_NUEVA}; estado sin tocar, reintento en 5 min."
  exit 1
fi
# Healthcheck antes de dar el cambio por bueno.
sano=0
for _ in $(seq 1 45); do
  if curl -fsS --max-time 5 "http://${IP_NUEVA}:5678/healthz" >/dev/null 2>&1; then
    sano=1; break
  fi
  sleep 2
done
if (( ! sano )); then
  logger -t ia-local "ERROR: n8n no responde en ${IP_NUEVA}:5678/healthz; estado sin tocar, reintento en 5 min."
  exit 1
fi
# 2) SuiteCRM site_url (sigue con la IP LAN por diseño).
config=/var/www/suitecrm/public/legacy/config.php
if [[ -f "${config}" ]]; then
  sed -i -E "s|'site_url' => '[^']*'|'site_url' => 'http://${IP_NUEVA}'|" "${config}"
  chown www-data:www-data "${config}" 2>/dev/null || true
  chmod 640 "${config}" 2>/dev/null || true
  rm -rf /var/www/suitecrm/cache/prod 2>/dev/null || true
fi
# 3) ufw: si cambió la subred LAN, regenerar las reglas de subred.
if [[ "${SUBRED_NUEVA}" != "${SUBRED_LAN}" && "${SIN_CORTAFUEGOS}" != "1" ]] \
   && command -v ufw >/dev/null 2>&1 \
   && grep -q '^Status: active' <<< "$(LC_ALL=C ufw status 2>/dev/null)"; then
  for puerto in 22 80 5678 4096; do
    if [[ -n "${SUBRED_LAN}" ]]; then
      ufw delete allow from "${SUBRED_LAN}" to any port "${puerto}" proto tcp >/dev/null 2>&1 || true
    fi
    ufw allow from "${SUBRED_NUEVA}" to any port "${puerto}" proto tcp comment 'ia-local' >/dev/null
  done
  logger -t ia-local "Reglas ufw regeneradas para la subred ${SUBRED_NUEVA}"
fi
# OpenCode apunta al bridge de Docker: no necesita cambio al variar la IP.
# 4) Estado y credenciales, ya con todo verificado.
sed -i "s|^IP_LAN=.*|IP_LAN='${IP_NUEVA}'|; s|^IP_TAILSCALE=.*|IP_TAILSCALE='${IP_TS_NUEVA}'|; s|^SUBRED_LAN=.*|SUBRED_LAN='${SUBRED_NUEVA}'|" "${DIR_ESTADO}/estado.env"
umask_previo="$(umask)"; umask 077
{
  echo "Credenciales IA local — actualizado por ia-local-actualizar-ip.sh"
  echo "IP LAN: ${IP_NUEVA}${IP_TS_NUEVA:+ · IP Tailscale: ${IP_TS_NUEVA}}"
  echo
  echo "SuiteCRM:  http://${IP_NUEVA}/   usuario: admin · clave: ${CLAVE_ADMIN_SUITECRM:-no consta}"
  if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
    echo "n8n:       http://${IP_NUEVA}:5678/   usuario: ${EMAIL_N8N_OWNER:-} · clave: ${CLAVE_N8N_OWNER:-}"
  else
    echo "n8n:       http://${IP_NUEVA}:5678/   (cuenta propietaria preexistente)"
  fi
  echo "OpenCode:  http://${IP_NUEVA}:4096/   usuario: opencode · clave: ${CLAVE_OPENCODE_SERVE}"
  echo "Ollama:    solo host/contenedor n8n (sin clave) · modelo: ${MODELO_PRINCIPAL}"
  if [[ -n "${IP_TS_NUEVA}" ]]; then
    echo
    echo "URLs por Tailscale:"
    echo "  SuiteCRM: http://${IP_TS_NUEVA}/"
    echo "  n8n:      http://${IP_TS_NUEVA}:5678/"
    echo "  OpenCode: http://${IP_TS_NUEVA}:4096/"
  fi
} > /root/credenciales-ia-local.txt
chmod 600 /root/credenciales-ia-local.txt
umask "${umask_previo}"
logger -t ia-local "Cambio de IP aplicado y verificado: ${IP_NUEVA} (${SUBRED_NUEVA})"
EOS
  chmod 755 /usr/local/sbin/ia-local-actualizar-ip.sh
  cat > /etc/systemd/system/ia-local-actualizar-ip.service <<'EOF'
[Unit]
Description=Actualizar IPs del stack IA local (LAN/Tailscale)
After=network-online.target docker.service tailscaled.service
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/ia-local-actualizar-ip.sh

[Install]
WantedBy=multi-user.target
EOF
  cat > /etc/systemd/system/ia-local-actualizar-ip.timer <<'EOF'
[Unit]
Description=Revisar cambios de IP del stack IA local

[Timer]
OnBootSec=1min
OnUnitActiveSec=5min
Unit=ia-local-actualizar-ip.service

[Install]
WantedBy=timers.target
EOF
  systemctl daemon-reload
  systemctl enable --now ia-local-actualizar-ip.timer >/dev/null 2>&1 || true
  ok "Actualizador de IP instalado"
}

# ---------------------------------------------------------------- copias
instalar_copias() {
  (( OPT_CON_COPIAS )) || return 0
  log "Instalando copia diaria con rotación de 7 días…"
  cat > /usr/local/sbin/ia-local-copia.sh <<'EOS'
#!/usr/bin/env bash
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:${PATH:-}"
set -Eeuo pipefail
# Las copias llevan secretos (config) y datos: solo root.
umask 077
DEST=/var/backups/ia-local
mkdir -p "${DEST}"
chmod 700 "${DEST}"
FECHA="$(date +%Y%m%d-%H%M)"
# Base de datos SuiteCRM.
mariadb-dump --single-transaction suitecrm | gzip > "${DEST}/suitecrm-${FECHA}.sql.gz"
# Volumen de n8n: nombre fijo ia-n8n-data (o el heredado n8n_n8n_data);
# si no, resolver el mountpoint desde el contenedor.
MONTAJE=""
for volumen in ia-n8n-data n8n_n8n_data; do
  MONTAJE="$(docker volume inspect -f '{{ .Mountpoint }}' "${volumen}" 2>/dev/null || true)"
  [[ -n "${MONTAJE}" && -d "${MONTAJE}" ]] && break
  MONTAJE=""
done
if [[ -z "${MONTAJE}" ]]; then
  MONTAJE="$(docker inspect ia-n8n \
    -f '{{range .Mounts}}{{if eq .Destination "/home/node/.n8n"}}{{.Source}}{{end}}{{end}}' \
    2>/dev/null || true)"
fi
if [[ -n "${MONTAJE}" && -d "${MONTAJE}" ]]; then
  tar -czf "${DEST}/n8n-volumen-${FECHA}.tar.gz" -C "${MONTAJE}" .
else
  logger -t ia-local "AVISO copia: no encuentro el volumen de n8n; copia sin n8n."
fi
# Configuración del stack (incluye secretos: queda 600 por la umask).
tar -czf "${DEST}/config-${FECHA}.tar.gz" \
  /etc/ia-local /opt/ia-local /etc/apache2/sites-available/suitecrm.conf \
  /etc/systemd/system/suitecrm-messenger.service 2>/dev/null || true
chmod 600 "${DEST}"/*-"${FECHA}".* 2>/dev/null || true
find "${DEST}" -type f -mtime +7 -delete
logger -t ia-local "Copia diaria completada en ${DEST}"
EOS
  chmod 755 /usr/local/sbin/ia-local-copia.sh
  cat > /etc/systemd/system/ia-local-copia.service <<'EOF'
[Unit]
Description=Copia diaria del stack IA local
After=docker.service mariadb.service

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/ia-local-copia.sh
EOF
  cat > /etc/systemd/system/ia-local-copia.timer <<'EOF'
[Unit]
Description=Copia diaria del stack IA local

[Timer]
OnCalendar=*-*-* 03:30:00
Persistent=true
Unit=ia-local-copia.service

[Install]
WantedBy=timers.target
EOF
  systemctl daemon-reload
  systemctl enable --now ia-local-copia.timer >/dev/null 2>&1 || true
  ok "Copias diarias 03:30 en /var/backups/ia-local (rotación 7 días)"
}

# ---------------------------------------------------------------- desinstalar
desinstalar() {
  exigir_root
  detectar_sistema
  detectar_usuario_objetivo
  if [[ -r "${F_ESTADO}" ]]; then
    # shellcheck disable=SC1090
    . "${F_ESTADO}"
    USUARIO_OBJETIVO="${USUARIO_OBJETIVO:-root}"
    HOGAR_OBJETIVO="${HOGAR_OBJETIVO:-/root}"
  fi
  echo "Se quitará: contenedor y volumen de n8n, SuiteCRM (archivos, BD y"
echo "worker Messenger),"
  echo "Ollama (servicio, binario y modelos), OpenCode del usuario"
  echo "${USUARIO_OBJETIVO}, servicios ia-local, reglas ufw 'ia-local' y"
  echo "credenciales. NO se quitan Apache, MariaDB ni Docker (paquetes"
  echo "compartidos): retíralos a mano si no los usas para otra cosa."
  confirmar "¿Seguro que quieres desinstalar?" || { log "Cancelado."; exit 0; }

  # n8n
  local compose; compose="$(comando_compose || true)"
  if [[ -n "${compose}" && -f "${DIR_N8N}/docker-compose.yml" ]]; then
    ( cd "${DIR_N8N}" && ${compose} down -v ) || true
  fi
  docker volume rm ia-n8n-data n8n_n8n_data n8n_data >/dev/null 2>&1 || true
  docker network rm ia-n8n-net >/dev/null 2>&1 || true
  rm -rf /opt/ia-local
  # Servicios propios
  systemctl disable --now ia-local-actualizar-ip.timer ia-local-copia.timer \
    opencode.service suitecrm-messenger.service >/dev/null 2>&1 || true
  rm -f /etc/systemd/system/ia-local-actualizar-ip.{service,timer} \
        /etc/systemd/system/ia-local-copia.{service,timer} \
        /etc/systemd/system/opencode.service \
        /etc/systemd/system/suitecrm-messenger.service \
        /usr/local/sbin/ia-local-actualizar-ip.sh \
        /usr/local/sbin/ia-local-copia.sh
  # SuiteCRM
  a2dissite suitecrm >/dev/null 2>&1 || true
  rm -f /etc/apache2/sites-available/suitecrm.conf /etc/cron.d/suitecrm
  systemctl restart apache2 >/dev/null 2>&1 || true
  rm -rf "${DIR_SUITECRM}"
  if command -v mariadb >/dev/null 2>&1; then
    mariadb -uroot -e "DROP DATABASE IF EXISTS suitecrm;
      DROP USER IF EXISTS 'suitecrm'@'127.0.0.1'; FLUSH PRIVILEGES;" || true
  fi
  # Ollama
  systemctl disable --now ollama >/dev/null 2>&1 || true
  rm -rf /etc/systemd/system/ollama.service.d /etc/systemd/system/ollama.service \
         /usr/local/bin/ollama /usr/local/lib/ollama /usr/share/ollama
  if id ollama >/dev/null 2>&1; then userdel ollama >/dev/null 2>&1 || true; fi
  if getent group ollama >/dev/null 2>&1; then groupdel ollama >/dev/null 2>&1 || true; fi
  # OpenCode del usuario objetivo
  rm -rf "${HOGAR_OBJETIVO}/.opencode" "${HOGAR_OBJETIVO}/.config/opencode"
  # Tailscale: solo si lo instaló este script o con confirmación explícita.
  if command -v tailscale >/dev/null 2>&1; then
    if [[ "${TAILSCALE_INSTALADO_POR_SCRIPT:-0}" == "1" ]] || \
       confirmar "Tailscale no lo instaló este script. ¿Quitarlo también (logout + paquete)?"; then
      tailscale logout >/dev/null 2>&1 || true
      DEBIAN_FRONTEND=noninteractive apt-get remove -y -qq tailscale || true
      rm -f /etc/apt/sources.list.d/tailscale.list \
            /usr/share/keyrings/tailscale-archive-keyring.gpg \
            /var/lib/tailscale/tailscaled.state /etc/sysctl.d/99-tailscale.conf
      log "Tailscale retirado (borra también el dispositivo en su consola web)."
    else
      log "Tailscale se conserva."
    fi
  fi
  # Reglas ufw con comentario ia-local
  if command -v ufw >/dev/null 2>&1; then
    local n
    while n="$(ufw status numbered 2>/dev/null | grep 'ia-local' | head -n1 | sed -E 's/^\[[[:space:]]*([0-9]+)\].*/\1/')" && [[ -n "${n}" ]]; do
      ufw --force delete "${n}" >/dev/null 2>&1 || break
    done
  fi
  systemctl daemon-reload
  rm -rf "${DIR_ESTADO}" "${F_CREDENCIALES}"
  ok "Desinstalación completada. Quedan Apache/MariaDB/Docker y las copias en /var/backups/ia-local si las había."
}

# ---------------------------------------------------------------- resumen
resumen_final() {
  echo
  echo "=================================================================="
  echo " IA local instalada en ${NOMBRE_EQUIPO} (${IP_LAN})"
  echo "=================================================================="
  echo " SuiteCRM:  http://${IP_LAN}/          (usuario: admin, en castellano)"
  if [[ -n "${HASH_N8N_OWNER:-}" ]]; then
    echo " n8n:       http://${IP_LAN}:${PUERTO_N8N}/   (propietaria: ${EMAIL_N8N_OWNER},"
    echo "                                      con la clave que elegiste)"
  else
    echo " n8n:       http://${IP_LAN}:${PUERTO_N8N}/   (cuenta propietaria preexistente)"
  fi
  echo " OpenCode:  http://${IP_LAN}:${PUERTO_OPENCODE}/  (usuario: opencode)"
  echo "            o en terminal como ${USUARIO_OBJETIVO}:  opencode"
  echo " Ollama:    ${OLLAMA_BIND}:${PUERTO_OLLAMA} (solo host y n8n, sin clave) · modelo ${MODELO_PRINCIPAL}"
  echo "            desde n8n usa http://host.docker.internal:${PUERTO_OLLAMA}"
  if [[ -n "${IP_TAILSCALE}" ]]; then
    echo " Por Tailscale (cifrado):"
    echo "   SuiteCRM http://${IP_TAILSCALE}/ · n8n http://${IP_TAILSCALE}:${PUERTO_N8N}/ · OpenCode http://${IP_TAILSCALE}:${PUERTO_OPENCODE}/"
  elif command -v tailscale >/dev/null 2>&1; then
    echo " Tailscale instalado sin autenticar:  sudo tailscale up"
    echo "   (después, las URLs 100.x aparecerán en ${F_CREDENCIALES})"
  fi
  echo " Claves (las tuyas y las generadas) en: ${F_CREDENCIALES} (600, solo root)"
  echo " Log de instalación:  ${F_LOG}"
  echo " Aviso: HTTP sin cifrar en la LAN; para acceso remoto usa Tailscale."
  echo "=================================================================="
}

# ---------------------------------------------------------------- principal
principal() {
  analizar_argumentos "$@"
  exigir_root
  # Umask normal para todo lo no secreto; los secretos ponen 077 y
  # restauran. Sin esto, una umask 077 heredada dejaba ~/.config 700.
  umask 022
  mkdir -p "$(dirname "${F_LOG}")"
  touch "${F_LOG}"; chmod 600 "${F_LOG}"
  exec > >(tee -a "${F_LOG}") 2>&1
  log "=== instalar-ia-local.sh v${VERSION_INSTALADOR} ==="
  if (( OPT_DESINSTALAR )); then
    desinstalar
    return 0
  fi
  detectar_sistema
  # Todo el stack son servicios systemd: sin systemd como PID 1
  # (contenedor, WSL sin systemd, init alternativo) no hay nada que
  # hacer; mejor decirlo ahora que morir en el primer systemctl.
  if [[ ! -d /run/systemd/system ]] || ! command -v systemctl >/dev/null 2>&1; then
    morir "No detecto systemd en marcha (/run/systemd/system). Este instalador necesita Debian/Ubuntu con systemd como PID 1; en contenedor o WSL activa systemd primero."
  fi
  detectar_usuario_objetivo
  instalar_base
  detectar_red
  detectar_hardware_y_modelo
  # Claves al principio: se piden antes de las descargas largas.
  pedir_claves_necesarias
  # Cortafuegos ANTES de levantar servicios (sin ventana de exposición)
  # y antes de Docker (reglas consistentes).
  configurar_cortafuegos
  instalar_docker
  ajustar_regla_ollama_docker
  instalar_php_y_apache
  instalar_mariadb
  preparar_bd_suitecrm
  instalar_suitecrm
  instalar_ollama
  instalar_opencode
  instalar_tailscale
  aplicar_reglas_tailscale
  instalar_n8n
  guardar_estado
  instalar_actualizador_ip
  instalar_copias
  escribir_credenciales
  # Si la IP cambió respecto a una instalación anterior, sincronizar.
  actualizar_site_url_suitecrm "${IP_LAN}"
  resumen_final
}

principal "$@"
