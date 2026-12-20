# Código del manual «Arquitectura local en Debian 13»

Los 44 bloques de código del PDF, en archivos separados y en el mismo orden en que aparecen en el manual, para copiar sin teclear desde el PDF.

**Antes de ejecutar nada:** sigue el manual paso a paso; sustituye los dominios `ejemplo.es` y todos los valores de ejemplo (contraseñas, tokens, claves) por los tuyos, y revisa cada bloque: algunos son archivos de configuración (systemd, Caddy, `.env`, SQL, JavaScript), no comandos para pegar en la terminal.

Recuerda el aviso del manual: la vía 100 % nativa fija n8n 2.x por npm; n8n 3.x va en un único contenedor si prefieres longevidad.

## Índice

- `01-1-base-debian-13.sh` — 1 · Base Debian 13 (8 líneas)
- `02-usuarios-de-servicio-y-directorios.sh` — Usuarios de servicio y directorios (6 líneas)
- `03-cortafuegos-solo-ssh-http-y-https.sh` — Cortafuegos: solo SSH, HTTP y HTTPS (6 líneas)
- `04-2-node-js-24-y-caddy.sh` — 2 · Node.js 24 y Caddy (5 líneas)
- `05-caddy-desde-su-repositorio-oficial.sh` — Caddy desde su repositorio oficial (9 líneas)
- `06-3-bases-de-datos-y-cola.sh` — 3 · Bases de datos y cola (17 líneas)
- `07-redis-solo-en-loopback-y-con-contrasena.sh` — Redis solo en loopback y con contraseña (5 líneas)
- `08-tabla-de-eventos-e-idempotencia.sql` — Tabla de eventos e idempotencia (24 líneas)
- `09-4-suitecrm-8-nativo-con-apache.sh` — 4 · SuiteCRM 8 nativo con Apache (7 líneas)
- `10-php-y-apache-solo-en-loopback.sh` — PHP y Apache solo en loopback (8 líneas)
- `11-php-y-apache-solo-en-loopback.conf` — PHP y Apache solo en loopback (11 líneas)
- `12-php-y-apache-solo-en-loopback.sh` — PHP y Apache solo en loopback (2 líneas)
- `13-suitecrm-instalador-cron-y-api.sh` — SuiteCRM: instalador, cron y API (4 líneas)
- `14-suitecrm-instalador-cron-y-api.service` — SuiteCRM: instalador, cron y API (12 líneas)
- `15-suitecrm-instalador-cron-y-api.sh` — SuiteCRM: instalador, cron y API (2 líneas)
- `16-5-n8n-nativo-fijado-en-2-x.sh` — 5 · n8n nativo fijado en 2.x (5 líneas)
- `17-entorno-compartido-main-workers.env.example` — Entorno compartido main + workers (21 líneas)
- `18-n8n-como-servicios-systemd.service` — n8n como servicios systemd (16 líneas)
- `19-n8n-como-servicios-systemd.service` — n8n como servicios systemd (16 líneas)
- `20-n8n-como-servicios-systemd.sh` — n8n como servicios systemd (5 líneas)
- `21-6-ollama-y-qwen-3-5-9b.sh` — 6 · Ollama y Qwen 3.5 9B (7 líneas)
- `22-contexto-y-concurrencia-por-systemd.service` — Contexto y concurrencia por systemd (8 líneas)
- `23-contexto-y-concurrencia-por-systemd.sh` — Contexto y concurrencia por systemd (7 líneas)
- `24-7-hermes-como-operador-interno.sh` — 7 · Hermes como operador interno (3 líneas)
- `25-7-hermes-como-operador-interno.sh` — 7 · Hermes como operador interno (6 líneas)
- `26-8-caddy-borde-https.caddyfile` — 8 · Caddy: borde HTTPS (22 líneas)
- `27-8-caddy-borde-https.sh` — 8 · Caddy: borde HTTPS (4 líneas)
- `28-formulario-minimo-seguro.html` — Formulario mínimo seguro (22 líneas)
- `29-contrato-unico-de-evento.json` — Contrato único de evento (18 líneas)
- `30-codigo-n8n-normalizar-y-decidir-sin-ia.js` — Código n8n · normalizar y decidir sin IA (24 líneas)
- `31-insercion-idempotente-en-postgresql.sql` — Inserción idempotente en PostgreSQL (5 líneas)
- `32-codigo-n8n-llamar-a-qwen-con-json-estricto.js` — Código n8n · llamar a Qwen con JSON estricto (19 líneas)
- `33-codigo-n8n-llamar-a-qwen-con-json-estricto.js` — Código n8n · llamar a Qwen con JSON estricto (8 líneas)
- `34-suitecrm-desde-n8n-token-y-alta.http` — SuiteCRM desde n8n: token y alta (6 líneas)
- `35-suitecrm-desde-n8n-token-y-alta.http` — SuiteCRM desde n8n: token y alta (5 líneas)
- `36-suitecrm-desde-n8n-token-y-alta.http` — SuiteCRM desde n8n: token y alta (16 líneas)
- `37-rag-local-opcional-con-pgvector.sql` — RAG local opcional con pgvector (12 líneas)
- `38-rag-local-opcional-con-pgvector.sh` — RAG local opcional con pgvector (3 líneas)
- `39-seguridad-operativa.sh` — Seguridad operativa (5 líneas)
- `40-copias-de-seguridad-que-se-pueden-restaurar.sh` — Copias de seguridad que se pueden restaurar (14 líneas)
- `41-copias-de-seguridad-que-se-pueden-restaurar.sh` — Copias de seguridad que se pueden restaurar (3 líneas)
- `42-actualizacion-y-monitorizacion.sh` — Actualización y monitorización (6 líneas)
- `43-pruebas-de-aceptacion.sh` — Pruebas de aceptación (12 líneas)
- `44-diagnostico-rapido-de-fallos.sh` — Diagnóstico rápido de fallos (4 líneas)
