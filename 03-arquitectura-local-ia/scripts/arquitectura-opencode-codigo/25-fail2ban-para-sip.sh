sudo tee /etc/fail2ban/jail.d/asterisk.local >/dev/null <<'EOF'
[asterisk]
enabled = true
port = 5060,5061
protocol = udp
filter = asterisk
logpath = /var/log/asterisk/messages
maxretry = 5
bantime = 3600
EOF
sudo systemctl restart fail2ban
