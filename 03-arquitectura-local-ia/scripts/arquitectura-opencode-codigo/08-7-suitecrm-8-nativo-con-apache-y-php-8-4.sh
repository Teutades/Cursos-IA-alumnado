sudo tee /etc/apache2/sites-available/suitecrm.conf >/dev/null <<'EOF'
Listen 127.0.0.1:8080
<VirtualHost 127.0.0.1:8080>
  DocumentRoot /var/www/suitecrm/public
  <Directory /var/www/suitecrm/public>
    AllowOverride All
    Require all granted
  </Directory>
  php_admin_value memory_limit 512M
  php_admin_value upload_max_filesize 32M
  php_admin_value post_max_size 32M
</VirtualHost>
EOF
sudo a2ensite suitecrm && sudo systemctl reload apache2
# Cron de SuiteCRM (imprescindible para flujos y correo)
echo '* * * * * www-data cd /var/www/suitecrm && php bin/console suitecrm:cron >/dev/null 2>&1' \
  | sudo tee /etc/cron.d/suitecrm
