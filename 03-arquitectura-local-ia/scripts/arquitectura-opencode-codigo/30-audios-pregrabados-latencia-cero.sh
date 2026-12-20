sudo mkdir -p /var/lib/asterisk/sounds/custom
cat >/tmp/audios.txt <<'EOF'
aviso-grabación|Esta llamada puede grabarse para mejorar el servicio.
menu|Pulse 1 para hablar con el asistente, 2 para ventas o 0 para una persona.
saludo|Hola, soy el asistente virtual. En que puedo ayudarle?
espera|Un momento, lo consulto.
sin-respuesta|Ahora no podemos atenderle. Deje su mensaje después de la señal.
despedida|Gracias por su llamada. Hasta luego.
EOF
while IFS='|' read -r nombre texto; do
  echo "$texto" | sudo -u voz /srv/voz/venv/bin/piper \
    -m /srv/voz/modelos/es_ES-davefx-medium.onnx -f /tmp/$nombre.wav
  sudo sox /tmp/$nombre.wav -r 8000 -c 1 -b 16 \
    /var/lib/asterisk/sounds/custom/$nombre.wav
done </tmp/audios.txt
sudo chown -R asterisk:asterisk /var/lib/asterisk/sounds/custom
ls -lh /var/lib/asterisk/sounds/custom
