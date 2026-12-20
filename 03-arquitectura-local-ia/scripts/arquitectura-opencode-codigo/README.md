# Código del manual «Arquitectura local con OpenCode» (54 págs.)

Los 50 bloques de código del PDF final (OpenCode + teléfono sin gráfica + capítulo 24 de atención autónoma personalizada), en archivos separados y en el mismo orden en que aparecen en el manual, para no copiarlos desde el PDF.

## Antes de ejecutar nada

- Sustituye `ejemplo.es`, los dominios, IPs, usuarios y todos los valores tipo `CAMBIA_...` por los tuyos.
- Revisa cada bloque contra su capítulo: algunos son fragmentos (por ejemplo, el 32 continúa el puente de voz del 31; el 20 es un ejemplo de bloque MCP para insertar en `opencode.json`; el 40 y el 50 describen nodos HTTP de n8n).
- Los bloques `.sh` se ejecutan en el orden numerado solo donde el manual lo indica; no es un instalador único.
- n8n va fijado en 2.x en la vía 100 % nativa (n8n 3.x no publica paquete npm), como avisa la portada del manual.

## Índice

- `01-5-base-debian-13-y-seguridad.sh` — 5. Base Debian 13 y seguridad
- `02-usuarios-y-directorios-del-proyecto.sh` — Usuarios y directorios del proyecto
- `03-5-1-node-js-24-y-caddy.sh` — 5.1 Node.js 24 y Caddy
- `04-5-1-node-js-24-y-caddy.sh` — 5.1 Node.js 24 y Caddy
- `05-6-postgresql-17-redis-y-mariadb-11-8.sh` — 6. PostgreSQL 17, Redis y MariaDB 11.8
- `06-redis-solo-local-y-con-contrasena.sh` — Redis solo local y con contraseña
- `07-7-suitecrm-8-nativo-con-apache-y-php-8-4.sh` — 7. SuiteCRM 8 nativo con Apache y PHP 8.4
- `08-7-suitecrm-8-nativo-con-apache-y-php-8-4.sh` — 7. SuiteCRM 8 nativo con Apache y PHP 8.4
- `09-8-n8n-nativo-en-modo-cola.sh` — 8. n8n nativo en modo cola
- `10-8-1-servicios-systemd-de-n8n.sh` — 8.1 Servicios systemd de n8n
- `11-9-ollama-en-cpu-y-descarga-de-modelos.sh` — 9. Ollama en CPU y descarga de modelos
- `12-descarga-de-modelos-unos-13-gb-en-total.sh` — Descarga de modelos (unos 13 GB en total)
- `13-9-1-modelos-derivados-con-parametros-fijos.sh` — 9.1 Modelos derivados con parámetros fijos
- `14-10-opencode-instalacion.sh` — 10. OpenCode: instalación
- `15-proyecto-bajo-control-de-versiones.sh` — Proyecto bajo control de versiones
- `16-10-1-opencode-json-ollama-local-y-permisos.sh` — 10.1 opencode.json: Ollama local y permisos
- `17-10-2-agents-md-y-agentes-especializados.sh` — 10.2 AGENTS.md y agentes especializados
- `18-agentes-del-proyecto.sh` — Agentes del proyecto
- `19-10-3-uso-diario-mcp-y-servidor-privado.sh` — 10.3 Uso diario, MCP y servidor privado
- `20-mcp-solo-herramientas-acotadas.sh` — MCP: solo herramientas acotadas
- `21-servidor-opencode-solo-por-vpn.sh` — Servidor OpenCode solo por VPN
- `22-11-caddy-y-dominios.sh` — 11. Caddy y dominios
- `23-13-asterisk-22-lts-compilacion-en-debian-13.sh` — 13. Asterisk 22 LTS: compilación en Debian 13
- `24-13-1-usuario-permisos-y-systemd.sh` — 13.1 Usuario, permisos y systemd
- `25-fail2ban-para-sip.sh` — fail2ban para SIP
- `26-14-telefonia-sip-trunk-y-extensiones.sh` — 14. Telefonía SIP: trunk y extensiones
- `27-14-1-extensiones-internas-y-dialplan.sh` — 14.1 Extensiones internas y dialplan
- `28-14-2-dialplan-entrantes-ia-y-humano.sh` — 14.2 Dialplan: entrantes, IA y humano
- `29-15-puente-de-voz-whisper-y-piper-en-cpu.sh` — 15. Puente de voz: Whisper y Piper en CPU
- `30-audios-pregrabados-latencia-cero.sh` — Audios pregrabados: latencia cero
- `31-15-1-codigo-del-puente-de-voz-1-2.py` — 15.1 Código del puente de voz (1/2)
- `32-15-2-codigo-del-puente-de-voz-2-2.py` — 15.2 Código del puente de voz (2/2)
- `33-15-3-servicio-systemd-y-prueba-de-llamada.sh` — 15.3 Servicio systemd y prueba de llamada
- `34-16-contrato-unico-de-evento-e-idempotencia.json` — 16. Contrato único de evento e idempotencia
- `35-16-contrato-unico-de-evento-e-idempotencia.sh` — 16. Contrato único de evento e idempotencia
- `36-17-flujos-n8n-paso-a-paso.sh` — 17. Flujos n8n paso a paso
- `37-normalizar-y-deduplicar-nodo-code.js` — Normalizar y deduplicar (nodo Code)
- `38-validar-la-salida-json-del-clasificador.js` — Validar la salida JSON del clasificador
- `39-prompt-de-clasificacion-modelo-clasifica-es.txt` — Prompt de clasificación (modelo clasifica-es)
- `40-suitecrm-api-v8-con-oauth2-nodos-http-de-n8n.http` — SuiteCRM API V8 con OAuth2 (nodos HTTP de n8n)
- `41-18-rag-local-opcional-con-pgvector.sh` — 18. RAG local opcional con pgvector
- `42-grabaciones-de-llamadas.sh` — Grabaciones de llamadas
- `43-20-copias-de-seguridad-y-restauracion.sh` — 20. Copias de seguridad y restauración
- `44-20-1-actualizaciones-y-monitorizacion.sh` — 20.1 Actualizaciones y monitorización
- `45-21-pruebas-de-aceptacion.sh` — 21. Pruebas de aceptación
- `46-24-3-identificacion-del-cliente-y-contexto-minimo.json` — 24.3 Identificación del cliente y contexto mínimo
- `47-24-4-prompt-con-contexto-del-cliente.txt` — 24.4 Prompt con contexto del cliente
- `48-construir-el-contexto-nodo-code.js` — Construir el contexto (nodo Code)
- `49-validar-la-propuesta-del-modelo-nodo-code-tras-ollama.js` — Validar la propuesta del modelo (nodo Code tras Ollama)
- `50-llamada-a-ollama-y-registro-en-suitecrm-nodos-http.http` — Llamada a Ollama y registro en SuiteCRM (nodos HTTP)
