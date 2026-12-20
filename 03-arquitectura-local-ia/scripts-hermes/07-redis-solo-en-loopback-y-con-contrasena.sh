sudo sed -i "s/^bind .*/bind 127.0.0.1 -::1/" /etc/redis/redis.conf
echo "requirepass CAMBIA_CLAVE_REDIS" | sudo tee -a /etc/redis/redis.conf
echo "appendonly yes" | sudo tee -a /etc/redis/redis.conf
sudo systemctl restart redis-server
redis-cli -a 'CAMBIA_CLAVE_REDIS' ping   # PONG
