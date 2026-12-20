sudo chmod 700 /usr/local/sbin/backup-arquitectura
# /etc/cron.d/backup-arquitectura
30 3 * * * root /usr/local/sbin/backup-arquitectura >>/var/log/backup-arquitectura.log 2>&1
