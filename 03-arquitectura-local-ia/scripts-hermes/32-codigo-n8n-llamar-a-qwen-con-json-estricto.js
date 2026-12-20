// Nodo Code: prepara la petición a Ollama
const e = $json;
return [{ json: {
  model: 'qwen3.5:9b', stream: false, format: 'json',
  options: { temperature: 0, num_ctx: 8192 },
  messages: [
    { role: 'system', content:
      'Clasifica mensajes de clientes de un comercio. ' +
      'Responde SOLO JSON válido con: intencion ' +
      '(compra|cita|soporte|precio|reclamacion|baja|otro), ' +
      'urgencia (alta|media|baja), resumen (max 25 palabras), ' +
      'datos {producto, fecha, presupuesto_eur}, ' +
      'respuesta_borrador (max 60 palabras, sin inventar ' +
      'precios, stock ni plazos), necesita_humano (bool).' },
    { role: 'user', content:
      'Historial resumido: ' + (e.historial_resumen ?? 'sin historial') +
      '\nMensaje: ' + e.mensaje.texto }
  ]
}}];
