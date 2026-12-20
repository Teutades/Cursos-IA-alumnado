const bruto = $input.first().json.message.content;
let datos;
try { datos = JSON.parse(bruto); }
catch { datos = { intención: 'desconocida', urgencia: 'media',
                  resumen: 'Salida del modelo no valida' }; }
const intenciones = ['cita','precio','soporte','queja','baja','otra'];
if (!intenciones.includes(datos.intención)) datos.intención = 'otra';
if (!['baja','media','alta'].includes(datos.urgencia))
  datos.urgencia = 'media';
return [{ json: datos }];
