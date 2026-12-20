sudo sed -i "s/^# requirepass.*/requirepass CAMBIA_ESTA_CLAVE/" /etc/redis/redis.conf
grep -E '^(bind|requirepass)' /etc/redis/redis.conf
sudo systemctl restart redis-server
redis-cli -a 'CAMBIA_ESTA_CLAVE' ping
