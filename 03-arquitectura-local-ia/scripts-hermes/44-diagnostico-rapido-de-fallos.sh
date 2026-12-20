journalctl -u n8n -u n8n-worker@1 -u ollama -u caddy \
  --since '30 min ago' --no-pager | tail -100
sudo tail -50 /var/log/apache2/suitecrm-error.log
redis-cli -a 'CLAVE' LLEN bull:jobs:wait
