#!/usr/bin/env bash
# /usr/local/sbin/backup-arquitectura
set -euo pipefail
FECHA=$(date +%F-%H%M); DEST=/var/backups/arquitectura/$FECHA
install -d -m 700 "$DEST"
sudo -u postgres pg_dump -Fc n8n    > "$DEST/n8n.dump"
sudo -u postgres pg_dump -Fc eventos > "$DEST/eventos.dump"
mariadb-dump --single-transaction suitecrm | gzip > "$DEST/suitecrm.sql.gz"
tar -czf "$DEST/suitecrm-files.tgz" -C /var/www suitecrm
tar -czf "$DEST/config.tgz" /etc/caddy /etc/apache2/sites-available \
  /etc/systemd/system/n8n.service /etc/systemd/system/n8n-worker@.service
# Los .env y la clave de cifrado: copia cifrada aparte, nunca en claro
find /var/backups/arquitectura -maxdepth 1 -type d -mtime +14 -exec rm -rf {} +
echo "OK $DEST"
