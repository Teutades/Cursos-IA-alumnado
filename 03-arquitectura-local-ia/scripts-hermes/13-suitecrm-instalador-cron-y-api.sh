# Planificador cada minuto como www-data
echo '* * * * * www-data cd /var/www/suitecrm/public/legacy && php -f cron.php >/dev/null 2>&1' \
  | sudo tee /etc/cron.d/suitecrm
sudo chmod 644 /etc/cron.d/suitecrm
