sudo systemctl enable --now postgresql redis-server mariadb
# PostgreSQL: n8n + eventos
sudo -u postgres psql <<'SQL'
CREATE ROLE n8n LOGIN PASSWORD 'CAMBIA_ESTA_CLAVE';
CREATE DATABASE n8n OWNER n8n;
CREATE ROLE eventos LOGIN PASSWORD 'CAMBIA_OTRA_CLAVE';
CREATE DATABASE eventos OWNER eventos;
\c eventos
CREATE EXTENSION IF NOT EXISTS vector;
SQL
# MariaDB: SuiteCRM
sudo mariadb <<'SQL'
CREATE DATABASE suitecrm CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'suitecrm'@'localhost' IDENTIFIED BY 'CAMBIA_ESTA_CLAVE';
GRANT ALL PRIVILEGES ON suitecrm.* TO 'suitecrm'@'localhost';
FLUSH PRIVILEGES;
SQL
