sudo install -o voz -g voz -m 750 /srv/proyecto/voz/puente.py /srv/voz/puente.py
sudo tee /etc/systemd/system/puente-voz.service >/dev/null <<'EOF'
[Unit]
Description=Puente de voz IA (Whisper + Qwen + Piper)
After=network.target ollama.service asterisk.service
[Service]
User=voz
ExecStart=/srv/voz/venv/bin/python /srv/voz/puente.py
Restart=on-failure
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ReadWritePaths=/srv/voz
MemoryMax=6G
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload && sudo systemctl enable --now puente-voz
journalctl -u puente-voz -f   # en otra terminal mientras pruebas
