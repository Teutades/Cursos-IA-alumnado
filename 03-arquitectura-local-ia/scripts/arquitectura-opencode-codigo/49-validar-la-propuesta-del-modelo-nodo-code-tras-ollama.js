const bruto = $input.first().json.message.content;
const ctx = $('Construir contexto').first().json;
let s;
try { s = JSON.parse(bruto); } catch { s = null; }
const NIVEL = { ninguna:1, consultar_pedido:1, consultar_cita:1,
  reservar_cita:2, mover_cita:2, crear_caso:2,
  enviar_recordatorio:2, actualizar_dato:2,
  preparar_borrador:3, derivar_humano:4 };
const techo = Math.min(ctx.contexto.nivel_autonomia_max,
                       Number($env.NIVEL_AUTONOMIA_GLOBAL || 1));
if (!s || !(s.accion in NIVEL) || typeof s.respuesta !== 'string') {
  s = { respuesta: 'Te paso con una persona para ayudarte mejor.',
        accion: 'derivar_humano', parametros: {}, confianza: 0 };
}
if (NIVEL[s.accion] > techo && s.accion !== 'derivar_humano')
  s.accion = 'preparar_borrador';       // se degrada, no se ejecuta
if ((s.confianza ?? 0) < 0.6 && NIVEL[s.accion] === 2)
  s.accion = 'preparar_borrador';
return [{ json: { ...ctx, salida: s } }];
