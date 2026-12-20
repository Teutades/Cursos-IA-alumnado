# Exportar flujos desde el servidor (sin credenciales en el JSON)
sudo -u n8n HOME=/srv/n8n n8n export:workflow --all \
  --output=/srv/proyecto/flujos/
ls /srv/proyecto/flujos/
