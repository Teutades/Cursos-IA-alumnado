sudo apt install -y apache2 libapache2-mod-php php8.4 php8.4-{cli,mysql,xml,mbstring,curl,zip,gd,intl,soap,bcmath,ldap,imap}
sudo a2enmod rewrite headers
# Descarga la última 8.x desde suitecrm.com y verifica el checksum publicado
cd /tmp && wget https://suitecrm.com/download/ -O suitecrm.zip  # ajusta a la URL de la versión elegida
sudo mkdir -p /var/www/suitecrm
sudo unzip -q suitecrm.zip -d /var/www/suitecrm
sudo chown -R www-data:www-data /var/www/suitecrm
sudo find /var/www/suitecrm -type d -exec chmod 2755 {} \;
sudo find /var/www/suitecrm -type f -exec chmod 0644 {} \;
