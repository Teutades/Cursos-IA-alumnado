sudo tee /etc/caddy/Caddyfile >/dev/null <<'EOF'
crm.ejemplo.es {
    reverse_proxy 127.0.0.1:8080
    request_body { max_size 32MB }
    header {
        Strict-Transport-Security "max-age=31536000"
        X-Content-Type-Options nosniff
        Referrer-Policy same-origin
    }
}
n8n.ejemplo.es {
    reverse_proxy 127.0.0.1:5678
    request_body { max_size 16MB }
    # Editor solo desde tu IP o VPN; webhooks publicos con firma
    @editor path /home* /workflow* /executions* /settings*
    handle @editor {
        @noautorizado not remote_ip 203.0.113.10/32
        respond @noautorizado 403
        reverse_proxy 127.0.0.1:5678
    }
}
EOF
sudo caddy validate --config /etc/caddy/Caddyfile
sudo systemctl reload caddy
curl -I https://crm.ejemplo.es
