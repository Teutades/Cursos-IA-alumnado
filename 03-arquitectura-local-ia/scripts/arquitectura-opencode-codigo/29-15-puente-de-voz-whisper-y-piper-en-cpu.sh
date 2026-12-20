sudo install -d -o voz -g voz /srv/voz/modelos /srv/voz/tmp
sudo -u voz python3 -m venv /srv/voz/venv
sudo -u voz /srv/voz/venv/bin/pip install --upgrade pip
sudo -u voz /srv/voz/venv/bin/pip install faster-whisper piper-tts requests numpy
# Voz castellana Piper (modelo ONNX de unos 63 MB)
cd /srv/voz/modelos
sudo -u voz curl -L -o es_ES-davefx-medium.onnx \
  https://huggingface.co/rhasspy/piper-voices/resolve/main/es/es_ES/davefx/medium/es_ES-davefx-medium.onnx
sudo -u voz curl -L -o es_ES-davefx-medium.onnx.json \
  https://huggingface.co/rhasspy/piper-voices/resolve/main/es/es_ES/davefx/medium/es_ES-davefx-medium.onnx.json
ls -lh /srv/voz/modelos
