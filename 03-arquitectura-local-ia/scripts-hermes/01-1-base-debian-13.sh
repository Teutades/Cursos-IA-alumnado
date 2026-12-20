sudo apt update && sudo apt full-upgrade -y
sudo apt install -y curl ca-certificates gnupg git unzip jq \
  ufw fail2ban unattended-upgrades apache2 \
  mariadb-server postgresql-17 postgresql-17-pgvector \
  redis-server php8.4-fpm libapache2-mod-php8.4 \
  php8.4-{cli,mysql,curl,xml,mbstring,zip,intl,gd,soap,imap,ldap,bcmath,opcache}
sudo timedatectl set-timezone Europe/Madrid
sudo dpkg-reconfigure -plow unattended-upgrades
