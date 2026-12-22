# 🤖 Arquitectura local de IA

Sistema local que une **SuiteCRM + n8n + Ollama/Qwen** con interacción por redes sociales, SMS, web, formularios y teléfono, montado de forma nativa en **Debian 13** con systemd.

**Idea central:** canales → n8n determinista → SuiteCRM como fuente de verdad. El LLM solo interviene cuando aporta; el agente (Hermes u OpenCode) es operador interno con aprobación humana, no atiende clientes directamente.

## Contenido

| Archivo | Descripción |
|:--|:--|
| [manual-hermes-debian-13.pdf](manual-hermes-debian-13.pdf) | Manual de 34 páginas: diagramas, gráficos y código completo con Hermes como operador interno. |
| [manual-opencode-telefono-sin-gpu.pdf](manual-opencode-telefono-sin-gpu.pdf) | Manual de 54 páginas: variante con OpenCode, atención telefónica en CPU sin gráfica (Qwen 4B, Whisper, Piper, Asterisk 22 LTS) y capítulo de IA autónoma personalizada por cliente desde SuiteCRM. |
| [scripts-hermes/](scripts-hermes/) | Los 44 bloques de código del manual con **Hermes** en archivos separados y en orden: Debian 13, SuiteCRM, n8n, Ollama/Qwen, Hermes como operador interno, Caddy, eventos, RAG, copias y pruebas. |
| [scripts-hermes.zip](scripts-hermes.zip) | Los scripts de Hermes empaquetados en un ZIP. |
| [scripts/](scripts/) | Los 50 bloques de código del manual de OpenCode en archivos separados y en orden: shell, JavaScript de n8n, puente de voz en Python, JSON, prompts y peticiones HTTP. |
| [scripts-opencode.zip](scripts-opencode.zip) | Los mismos scripts empaquetados en un ZIP. |
| [instalador-ia-local/](instalador-ia-local/) | **Instalador automático v1.2.0**: un solo script que deja SuiteCRM en castellano + n8n en Docker + OpenCode + Ollama (modelo según hardware) + Tailscale en Debian 11/12/13 y Ubuntu Server 22.04+, pidiendo las claves por terminal. La v1.1.0 queda en `instalador-ia-local/versiones/`. |

## Avisos antes de ejecutar nada

- Sustituye `ejemplo.es` y todos los valores `CAMBIA_...` por los tuyos.
- La vía 100 % nativa fija **n8n 2.x**, porque n8n 3.x ya no publica paquete npm; el manual explica la migración y la alternativa con un único contenedor.
- En CPU, la llamada telefónica con IA es por turnos, con pausas de segundos.
