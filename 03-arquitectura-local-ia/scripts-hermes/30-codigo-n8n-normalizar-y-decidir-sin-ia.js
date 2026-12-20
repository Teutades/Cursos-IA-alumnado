const b = $json.body ?? $json;
const tel = String(b.telefono ?? '').replace(/[^\d+]/g, '');
const telefono = tel.startsWith('+') ? tel
  : (tel.length === 9 ? '+34' + tel : tel);
const texto = String(b.mensaje ?? '').trim().slice(0, 4000);
const baja = /^(baja|stop|no quiero|darme de baja)\b/i.test(texto);
if (b.empresa_web) return [];              // honeypot: bot
if (!telefono.startsWith('+') && !b.email)
  throw new Error('Falta teléfono E.164 o correo');
return [{ json: {
  idempotency_key: 'web:' + (b.envio_id ?? $execution.id),
  canal: 'web', externo_id: b.envio_id ?? $execution.id,
  contacto: { nombre: String(b.nombre ?? '').slice(0,120),
    telefono_e164: telefono,
    email: String(b.email ?? '').trim().toLowerCase() || null },
  mensaje: { texto, tipo: 'texto' },
  es_baja: baja,
  consentimiento: {
    whatsapp: b.consent_whatsapp === 'on',
    sms: b.consent_sms === 'on',
    email: b.consent_email === 'on',
    origen: 'formulario-web' },
  metadatos: { url: b.origen ?? null }
}}];
