def responde(historial):
    r = requests.post(OLLAMA, timeout=60, json={
        "model": "voz-es", "stream": False,
        "messages": historial,
        "options": {"num_predict": 80, "temperature": 0.3}})
    r.raise_for_status()
    return r.json()["message"]["content"].strip()

def atiende(conn):
    agi = AGI(conn)
    número = agi.vars.get("agi_callerid", "desconocido")
    historial = [{"role": "system", "content":
        "Recepción telefónica en castellano. Máximo dos frases. "
        "Si piden una persona, hay enfado o no sabes: responde [HUMANO]. "
        "Si la conversación termina: responde [FIN]."}]
    transcripcion = []
    agi.stream("custom/saludo")
    for turno in range(8):  # máximo 8 turnos por llamada
        with tempfile.TemporaryDirectory(dir="/srv/voz/tmp") as td:
            base = os.path.join(td, "turno")
            agi.graba(base)
            texto = transcribe(base + ".wav")
            if not texto:
                agi.stream("custom/despedida"); break
            transcripcion.append(("cliente", texto))
            historial.append({"role": "user", "content": texto})
            agi.stream("custom/espera")
            respuesta = responde(historial)
            if "[HUMANO]" in respuesta:
                agi.cmd('EXEC Goto humano,s,1'); break
            if "[FIN]" in respuesta:
                agi.stream("custom/despedida"); break
            historial.append({"role": "assistant", "content": respuesta})
            transcripcion.append(("asistente", respuesta))
            salida = os.path.join(td, "respuesta")
            sintetiza(respuesta, salida)
            agi.stream(salida)
    try:
        requests.post(N8N_HOOK, timeout=10, json={
            "canal": "telefono", "telefono": número,
            "transcripcion": transcripcion})
    except requests.RequestException:
        pass  # n8n caido no debe tumbar la llamada

if __name__ == "__main__":
    srv = socket.socket(); srv.setsockopt(socket.SOL_SOCKET,
                                           socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 4573)); srv.listen(5)
    print("Puente de voz escuchando en 127.0.0.1:4573", flush=True)
    while True:
        conn, _ = srv.accept()
        try: atiende(conn)
        except Exception as e: print("Error en llamada:", e, flush=True)
        finally: conn.close()
