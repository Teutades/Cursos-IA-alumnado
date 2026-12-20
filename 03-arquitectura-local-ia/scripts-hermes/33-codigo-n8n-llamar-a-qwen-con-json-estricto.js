// Nodo Code: validar la salida antes de usarla
const r = JSON.parse($json.message.content);
const ok = ['compra','cita','soporte','precio',
  'reclamacion','baja','otro'].includes(r.intencion);
if (!ok || typeof r.necesita_humano !== 'boolean')
  throw new Error('Salida LLM no válida: pasa a humano');
r.respuesta_borrador = String(r.respuesta_borrador ?? '').slice(0, 600);
return [{ json: { ...$('Normalizar evento').first().json, ia: r } }];
