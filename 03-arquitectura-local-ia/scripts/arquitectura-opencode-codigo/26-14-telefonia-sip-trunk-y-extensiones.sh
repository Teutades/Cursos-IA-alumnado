sudo tee /etc/asterisk/pjsip.conf >/dev/null <<'EOF'
[global]
type=global
user_agent=PBX-Local

[transport-udp]
type=transport
protocol=udp
bind=0.0.0.0:5060
; external_media_address=TU_IP_PUBLICA
; external_signaling_address=TU_IP_PUBLICA
; local_net=192.168.1.0/24

; --- Trunk del proveedor ---
[trunk-reg]
type=registration
transport=transport-udp
outbound_auth=trunk-auth
server_uri=sip:sip.proveedor.example
client_uri=sip:USUARIO_TRUNK@sip.proveedor.example
retry_interval=60

[trunk-auth]
type=auth
auth_type=userpass
username=USUARIO_TRUNK
password=CLAVE_LARGA_DEL_TRUNK

[trunk-aor]
type=aor
contact=sip:sip.proveedor.example

[trunk]
type=endpoint
transport=transport-udp
context=entrantes
disallow=all
allow=alaw,ulaw,opus
outbound_auth=trunk-auth
aors=trunk-aor
from_user=USUARIO_TRUNK
EOF
sudo chown asterisk:asterisk /etc/asterisk/pjsip.conf
sudo chmod 640 /etc/asterisk/pjsip.conf
