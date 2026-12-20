sudo tee -a /etc/asterisk/pjsip.conf >/dev/null <<'EOF'

; --- Extension humana 201 y softphone de pruebas 202 ---
[201]
type=endpoint
transport=transport-udp
context=internas
disallow=all
allow=alaw,ulaw,opus
auth=201-auth
aors=201-aor
callerid="Recepción" <201>
[201-auth]
type=auth
auth_type=userpass
username=201
password=CLAVE_LARGA_Y_ALEATORIA_201
[201-aor]
type=aor
max_contacts=2
remove_existing=yes

[202]
type=endpoint
transport=transport-udp
context=internas
disallow=all
allow=alaw,ulaw,opus
auth=202-auth
aors=202-aor
[202-auth]
type=auth
auth_type=userpass
username=202
password=CLAVE_LARGA_Y_ALEATORIA_202
[202-aor]
type=aor
max_contacts=2
remove_existing=yes
EOF
sudo asterisk -rx "pjsip reload"
sudo asterisk -rx "pjsip show endpoints"
