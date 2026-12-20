sudo tee /etc/systemd/system/opencode.service >/dev/null <<'EOF'
[Unit]
Description=OpenCode servidor privado
After=network.target ollama.service
[Service]
User=operador
WorkingDirectory=/srv/proyecto
Environment=OPENCODE_SERVER_PASSWORD=CAMBIA_ESTA_CLAVE
ExecStart=/home/operador/.opencode/bin/opencode serve --hostname 127.0.0.1 --port 4096
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload && sudo systemctl enable --now opencode
