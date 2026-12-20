# Auditoría rápida de escucha
sudo ss -tulpn | grep -E ':(22|80|443|3306|5432|5678|6379|8080|11434)\b'
# Permisos de secretos
sudo stat -c '%a %U:%G %n' /etc/n8n/n8n.env
sudo systemctl --failed
