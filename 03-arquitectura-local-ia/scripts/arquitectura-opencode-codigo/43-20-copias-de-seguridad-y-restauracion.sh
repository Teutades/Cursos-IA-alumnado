sudo tee /srv/proyecto/scripts/backup.sh >/dev/null <<'EOS'
#!/bin/bash
set -euo pipefail
DEST=/srv/proyecto/backups/$(date +%F)
mkdir -p "$DEST"
sudo -u postgres pg_dump n8n | gzip > "$DEST/n8n-postgres.sql.gz"
sudo mariadb-dump suitecrm | gzip > "$DEST/suitecrm.sql.gz"
tar czf "$DEST/archivos.tgz" /var/www/suitecrm/public/upload \
  /srv/proyecto/flujos /srv/proyecto/voz /etc/caddy/Caddyfile \
  /etc/asterisk/pjsip.conf /etc/asterisk/extensions.conf 2>/dev/null
# Cifra antes de sacar la copia del servidor
tar czf - -C "$(dirname "$DEST")" "$(basename "$DEST")" \
  | openssl enc -aes-256-cbc -pbkdf2 -salt \
      -out "$DEST.tgz.enc" -pass file:/etc/proyecto/clave-backup
rm -rf "$DEST"
find /srv/proyecto/backups -name '*.tgz.enc' -mtime +30 -delete
EOS
sudo chmod 750 /srv/proyecto/scripts/backup.sh
echo '15 2 * * * root /srv/proyecto/scripts/backup.sh' | sudo tee /etc/cron.d/backup-proyecto
