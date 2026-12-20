# 1) Webhook web de prueba
curl -s -X POST https://hooks.ejemplo.es/webhook/lead-web \
  -H 'Content-Type: application/json' -d '{
  "envio_id":"prueba-001","nombre":"Prueba",
  "telefono":"600000000","email":"prueba@ejemplo.es",
  "mensaje":"Quiero cita mañana por la tarde",
  "consent_whatsapp":"on"}'
# 2) Repetir el mismo envío: NO debe crear otro lead
# 3) Enviar BAJA: debe suprimir consentimientos
# 4) Servicios y puertos
systemctl is-active caddy apache2 mariadb postgresql redis-server n8n ollama
curl -s http://127.0.0.1:11434/api/tags | jq -r '.models[].name'
