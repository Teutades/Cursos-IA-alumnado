sudo useradd --system --home /var/lib/n8n --shell /usr/sbin/nologin n8n
sudo useradd --system --home /var/lib/hermes --shell /bin/bash hermes
sudo install -d -o n8n -g n8n -m 750 /var/lib/n8n /etc/n8n
sudo install -d -o hermes -g hermes -m 750 /var/lib/hermes
sudo install -d -o www-data -g www-data -m 750 /var/www/suitecrm
sudo install -d -m 750 /var/backups/arquitectura
