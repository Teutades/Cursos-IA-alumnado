sudo adduser --system --group --home /var/lib/asterisk --no-create-home asterisk
sudo chown -R asterisk:asterisk /etc/asterisk /var/lib/asterisk \
  /var/log/asterisk /var/spool/asterisk /var/run/asterisk 2>/dev/null || true
sudo sed -i 's/^;runuser.*/runuser = asterisk/; s/^;rungroup.*/rungroup = asterisk/' \
  /etc/asterisk/asterisk.conf
sudo tee /etc/systemd/system/asterisk.service >/dev/null <<'EOF'
[Unit]
Description=Asterisk PBX
After=network.target
[Service]
Type=forking
ExecStart=/usr/sbin/asterisk -F
ExecReload=/usr/sbin/asterisk -rx "core reload"
ExecStop=/usr/sbin/asterisk -rx "core stop now"
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload && sudo systemctl enable --now asterisk
sudo asterisk -rx "core show version"
sudo asterisk -rx "pjsip show transports"
