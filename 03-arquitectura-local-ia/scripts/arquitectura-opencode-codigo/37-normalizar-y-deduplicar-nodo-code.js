const e = $input.first().json;
const canal = e.canal || 'web';
const remitente = e.remitente || {};
const clave = e.idempotency_key ||
  `${canal}:${remitente.telefono || remitente.email || 'anon'}:` +
  (e.id_proveedor || Date.now());
return [{ json: {
  idempotency_key: clave,
  canal,
  tipo: e.tipo || 'mensaje',
  remitente,
  texto: String(e.texto || '').trim().slice(0, 4000),
  recibido_en: e.recibido_en || new Date().toISOString(),
}}];
