sudo apt install -y postgresql-17 redis-server mariadb-server
sudo systemctl enable --now postgresql redis-server mariadb
# PostgreSQL: base y usuario de n8n
sudo -u postgres psql <<'SQL'
CREATE USER n8n WITH PASSWORD 'CAMBIA_ESTA_CLAVE';
CREATE DATABASE n8n OWNER n8n;
\c n8n
CREATE EXTENSION IF NOT EXISTS vector;
SQL
# MariaDB: base y usuario de SuiteCRM
sudo mariadb <<'SQL'
CREATE DATABASE suitecrm CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'suitecrm'@'localhost' IDENTIFIED BY 'CAMBIA_ESTA_CLAVE';
GRANT ALL PRIVILEGES ON suitecrm.* TO 'suitecrm'@'localhost';
FLUSH PRIVILEGES;
SQL
