sudo -iu operador tee /srv/proyecto/AGENTS.md >/dev/null <<'EOF'
# Arquitectura local SuiteCRM + n8n + Ollama + Asterisk
- Debian 13 nativo con systemd. Sin Docker salvo decision expresa.
- n8n 2.x por npm en modo cola. No actualizar a 3.x sin plan.
- Modelos CPU: codigo-local (9B), voz-es (4B), clasifica-es (2B).
- Secretos en /etc/proyecto/*.env (600). Nunca en git ni en flujos.
- Flujos n8n exportados en flujos/ como JSON, sin credenciales.
- Antes de cambiar un servicio: explicar, mostrar diff, esperar OK.
- Teléfono: respuestas de máximo dos frases. Transferir a humano ante duda.
- Idioma de trabajo y de clientes: castellano.
EOF
