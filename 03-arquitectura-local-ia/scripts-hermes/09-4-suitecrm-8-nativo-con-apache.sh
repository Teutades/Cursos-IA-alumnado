cd /tmp
# Sustituye por el enlace oficial vigente de suitecrm.com/download
wget -O suitecrm.zip 'URL_OFICIAL_DEL_PAQUETE_8_10_2_O_POSTERIOR'
sudo unzip -q suitecrm.zip -d /var/www/suitecrm
sudo chown -R www-data:www-data /var/www/suitecrm
sudo find /var/www/suitecrm -type d -exec chmod 755 {} +
sudo find /var/www/suitecrm -type f -exec chmod 644 {} +
