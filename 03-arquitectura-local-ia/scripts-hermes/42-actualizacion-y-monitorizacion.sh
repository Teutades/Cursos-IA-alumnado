# Semanal: sistema y estado
sudo apt update && apt list --upgradable
systemctl status caddy apache2 mariadb postgresql \
  redis-server n8n n8n-worker@1 ollama --no-pager
df -h /; free -h; ollama ps
journalctl -u n8n -u n8n-worker@1 --since today -p warning
