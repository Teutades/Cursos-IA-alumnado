sudo useradd -r -m -d /srv/n8n -s /usr/sbin/nologin n8n
sudo useradd -r -m -d /srv/voz -s /usr/sbin/nologin voz
sudo useradd -m -s /bin/bash operador   # cuenta humana para OpenCode
sudo mkdir -p /srv/proyecto/{flujos,scripts,backups} /etc/proyecto
sudo chown -R operador:operador /srv/proyecto
sudo chmod 750 /etc/proyecto
