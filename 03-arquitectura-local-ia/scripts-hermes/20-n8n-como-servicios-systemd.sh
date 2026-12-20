sudo chown n8n:n8n /etc/n8n/n8n.env; sudo chmod 600 /etc/n8n/n8n.env
sudo systemctl daemon-reload
sudo systemctl enable --now n8n n8n-worker@1 n8n-worker@2
systemctl status n8n n8n-worker@1 --no-pager
curl -s http://127.0.0.1:5678/healthz
