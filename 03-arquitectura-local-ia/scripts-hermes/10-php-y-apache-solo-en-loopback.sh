for f in /etc/php/8.4/apache2/php.ini /etc/php/8.4/cli/php.ini; do
  sudo sed -i -E 's/^memory_limit.*/memory_limit = 512M/;
    s/^upload_max_filesize.*/upload_max_filesize = 64M/;
    s/^post_max_size.*/post_max_size = 64M/;
    s/^max_execution_time.*/max_execution_time = 300/' "$f"
done
sudo a2enmod rewrite headers
echo 'Listen 127.0.0.1:8080' | sudo tee /etc/apache2/ports.conf
