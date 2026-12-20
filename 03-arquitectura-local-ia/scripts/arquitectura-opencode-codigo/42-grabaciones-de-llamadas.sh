# Borrado automático de grabaciones y temporales antiguos
sudo tee /etc/cron.d/retención-voz >/dev/null <<'EOF'
30 3 * * * asterisk find /var/spool/asterisk/monitor -name '*.wav' -mtime +180 -delete
45 3 * * * voz find /srv/voz/tmp -type f -mtime +1 -delete
EOF
