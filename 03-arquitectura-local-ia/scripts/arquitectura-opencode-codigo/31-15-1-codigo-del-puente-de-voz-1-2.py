#!/usr/bin/env python3
import socket, subprocess, tempfile, os, json, requests
from faster_whisper import WhisperModel

OLLAMA = "http://127.0.0.1:11434/api/chat"
N8N_HOOK = "http://127.0.0.1:5678/webhook/llamada-ia"
VOZ = "/srv/voz/modelos/es_ES-davefx-medium.onnx"
PIPER = "/srv/voz/venv/bin/piper"
stt = WhisperModel("small", device="cpu", compute_type="int8",
                   cpu_threads=os.cpu_count() or 4)

class AGI:
    def __init__(self, conn):
        self.f = conn.makefile("rw", buffering=1, encoding="utf-8", newline="\n")
        self.vars = {}
        while True:
            linea = self.f.readline().strip()
            if not linea: break
            if ": " in linea:
                k, v = linea.split(": ", 1); self.vars[k] = v
    def cmd(self, orden):
        self.f.write(orden + "\n"); self.f.flush()
        return self.f.readline().strip()
    def stream(self, ruta_sin_ext):
        return self.cmd(f'STREAM FILE {ruta_sin_ext} ""')
    def graba(self, ruta_sin_ext, segundos=20):
        # Graba hasta 2 s de silencio o el máximo indicado
        return self.cmd(
            f'RECORD FILE {ruta_sin_ext} wav "#" {segundos*1000} 0 BEEP s=2')

def transcribe(ruta_wav):
    segmentos, _ = stt.transcribe(ruta_wav, language="es",
                                  beam_size=1, vad_filter=True)
    return " ".join(s.text for s in segmentos).strip()

def sintetiza(texto, destino_sin_ext):
    crudo = destino_sin_ext + "-22k.wav"
    subprocess.run([PIPER, "-m", VOZ, "-f", crudo],
                   input=texto.encode(), check=True)
    subprocess.run(["sox", crudo, "-r", "8000", "-c", "1", "-b", "16",
                    destino_sin_ext + ".wav"], check=True)
