# Estado general en un vistazo
systemctl --failed
systemctl status caddy n8n ollama asterisk puente-voz opencode --no-pager
df -h / && free -h && ollama ps
sudo asterisk -rx "pjsip show registrations"
sudo asterisk -rx "core show channels"
journalctl -u n8n -u puente-voz --since today -p warning --no-pager
