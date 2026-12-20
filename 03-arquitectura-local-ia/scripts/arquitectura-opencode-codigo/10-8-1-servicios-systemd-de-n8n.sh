sudo tee /etc/systemd/system/n8n.service >/dev/null <<'EOF'
[Unit]
Description=n8n main
After=network.target postgresql.service redis-server.service
[Service]
User=n8n
EnvironmentFile=/etc/proyecto/n8n.env
Environment=HOME=/srv/n8n
ExecStart=/usr/bin/n8n start
Restart=on-failure
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ReadWritePaths=/srv/n8n
[Install]
WantedBy=multi-user.target
EOF
sudo tee /etc/systemd/system/n8n-worker@.service >/dev/null <<'EOF'
[Unit]
Description=n8n worker %i
After=network.target postgresql.service redis-server.service
[Service]
User=n8n
EnvironmentFile=/etc/proyecto/n8n.env
Environment=HOME=/srv/n8n
ExecStart=/usr/bin/n8n worker --concurrency=5
Restart=on-failure
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ReadWritePaths=/srv/n8n
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload
sudo systemctl enable --now n8n n8n-worker@1 n8n-worker@2
curl -s http://127.0.0.1:5678/healthz
