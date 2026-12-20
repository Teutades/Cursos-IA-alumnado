const c = $input.first().json;   // contacto de SuiteCRM
const e = $('01-entrada').first().json;
const contexto = {
  cliente: { nombre: c.first_name, idioma: c.idioma_c || 'es',
    trato: c.trato_c || 'usted', segmento: c.segmento_c || null,
    identidad_verificada: !!e.identidad_verificada },
  pendiente: { cita: e.cita_pendiente || null,
               caso_abierto: e.caso_abierto || null },
  ultima_interaccion: (c.resumen_ia_c || '').slice(0, 400),
  consentimientos: { whatsapp: !!c.consentimiento_whatsapp_c },
  nivel_autonomia_max: Number(c.nivel_autonomia_c ?? 1),
  canal: e.canal,
};
return [{ json: { contexto, texto: e.texto,
                  contacto_id: c.id, canal: e.canal } }];
