sudo a2dissite 000-default; sudo a2ensite suitecrm
sudo apache2ctl configtest && sudo systemctl restart apache2
