# Material por sesiones — IA Comercio de Proximidad

**Aplicación y gestión de la inteligencia artificial en el pequeño comercio o comercio de proximidad** · Curso **9/12/L1/2026/00032** · Bizkaia | CECOBI.

Paquete generado programáticamente con `scripts/generar.py` a partir de
`datos/sesiones.json` y `datos/examenes.json` (con `datos/calendario-base.json`
como base de fechas y módulos). No editar los documentos generados a mano:
corregir los datos y volver a generar.

## Alcance: 72 sesiones / 360 horas frente a 80 sesiones / 400 horas oficiales

Este paquete cubre **72 sesiones de 5 horas = 360 horas**, del
jueves 7 de enero de 2027 al lunes 26 de abril de 2027.

El itinerario oficial completo es de **80 sesiones / 400 horas**. La diferencia
(8 sesiones / 40 horas) corresponde al tramo del itinerario que
queda **fuera de este paquete** y no está incluida en estos documentos; debe
confirmarse contra la planificación oficial del curso antes de dar el paquete
por completo.

## Reparto por módulos

| Módulo | Sesiones | Horas | Fechas |
|---|---:|---:|---|
| 1. Introducción a la IA en el comercio y PYME | 5 | 25 | 07/01/2027 – 13/01/2027 |
| 2. Herramientas IA en la gestión ofimática del comercio y PYME | 14 | 70 | 14/01/2027 – 02/02/2027 |
| 3. Gestión y desarrollo de marketing digital con IA | 10 | 50 | 03/02/2027 – 16/02/2027 |
| 4. Herramientas y aplicaciones de IA en las actividades del negocio | 15 | 75 | 17/02/2027 – 09/03/2027 |
| 5. Ética y seguridad en la utilización de procesos IA | 8 | 40 | 10/03/2027 – 19/03/2027 |
| 6. Desarrollo final de proyecto práctico aplicado a comercio y/o PYME | 20 | 100 | 30/03/2027 – 26/04/2027 |
| **Total del paquete** | **72** | **360** | 07/01/2027 – 26/04/2027 |

## Festivos y huecos del calendario

No hay sesiones entre el **22 y el 26 de marzo de 2027** ni el **29 de marzo de
2027** (periodo festivo excluido del calendario base): la sesión anterior es el
viernes 19 de marzo y la siguiente, el martes 30 de marzo de 2027. Tampoco hay
sesiones en fines de semana.

## Estructura de la entrega

```
entrega/
  00-calendario-sesiones.pdf / .xlsx   fecha, día, n.º, módulo, tema, objetivos, examen
  INDICE-MAESTRO.md                    índice enlazado de todo el paquete
  README.md                            este documento
  sesiones/sesion-NN-AAAA-MM-DD/
    mapa-mental.pdf                    esquema visual radial de la sesión
    presentacion.pptx                  presentación editable (~10 diapositivas)
    material-didactico.pdf             contenidos, conceptos, caso y recursos
    material-practico.pdf              actividades del alumnado, SIN soluciones
  examenes/<id>/
    alumnado.pdf                       test + prácticos, SIN respuestas
```

## Exámenes

- **Examen 1 — Módulos 1 y 2: IA, datos, BI y herramientas ofimáticas** (examen-1, 02/02/2027): 20 preguntas tipo test y 2 ejercicio(s) práctico(s). Cobertura: Módulo 1 (sesiones 1-5: qué es la IA, datos y calidad, BI y KPI, hojas verificables, diagnóstico) y Módulo 2 (sesiones 6-19: equipo y sistema operativo, archivos y permisos, red y periféricos, accesibilidad, aplicaciones, seguridad y copias, organización documental y nube, ofimática, IA en ofimática con revisión, OCR y metadatos, automatización administrativa). Caso EUSKAL DENDA ficticio, etiquetado como tal. Sesión de 5 horas: test orientativo 45 minutos y dos prácticas..
- **Examen 2 — Módulo 3: marketing digital con IA** (examen-2, 16/02/2027): 20 preguntas tipo test y 2 ejercicio(s) práctico(s). Cobertura: Módulo 3 (sesiones 20-29: marketing de proximidad y embudo local, buyer persona y propuesta de valor, segmentación ética, contenido asistido por IA con revisión editorial, imágenes y licencias, calendario editorial, automatización de campañas con aprobación, métricas, coste de adquisición y retorno, publicidad y transparencia), con base de datos, calidad y KPI de los módulos anteriores. Caso EUSKAL DENDA ficticio, etiquetado como tal. Sesión de 5 horas: test orientativo 45 minutos y dos prácticas..
- **Examen 3 — Módulos 4 y 5: herramientas del negocio, CRM, ética y seguridad** (examen-3, 19/03/2027): 20 preguntas tipo test y 2 ejercicio(s) práctico(s). Cobertura: Módulo 4 (sesiones 30-44: procesos y CRM, análisis comercial e inventario, SuiteCRM —cuentas, contactos, leads, importación y duplicados, roles—, IA en el CRM y atención trazable, copias y restauración) y Módulo 5 (sesiones 45-52: ética y control humano, RGPD —principios, bases jurídicas, derechos, evaluación de impacto—, sesgos y alucinaciones, cuentas seguras, phishing, malware y brechas). Caso EUSKAL DENDA ficticio, etiquetado como tal. Sesión de 5 horas: test orientativo 45 minutos y dos prácticas..
- **Examen 4 — Final integrador Módulos 1 a 6 con defensa del proyecto** (examen-4, 26/04/2027): 20 preguntas tipo test y 2 ejercicio(s) práctico(s). Cobertura: Integración de los Módulos 1 a 6 (sesiones 1-72): IA, datos y BI; ofimática y equipo; marketing digital con IA; CRM y actividades del negocio; ética, RGPD y seguridad; y proyecto práctico final (sesiones 53-72: diagnóstico, alcance y criterios de aceptación, herramientas, arquitectura de datos y flujos, implantación, pruebas, indicadores contra línea base, documentación y defensa). Incluye defensa del proyecto con demostración. Caso EUSKAL DENDA ficticio o comercio real anonimizado. Sesión de 5 horas: test orientativo 45 minutos, defensa y auditoría cruzada..
- **Examen 5 — Competencias digitales básicas para el comercio** (examen-competencias-digitales, 10/05/2027): 20 preguntas tipo test y 2 ejercicio(s) práctico(s). Cobertura: Bloque de competencias digitales básicas (27/04-10/05/2027, 49 horas; fecha orientativa de cierre): uso del ordenador y sistema operativo, archivos y carpetas, internet y navegación segura, correo electrónico, seguridad básica —contraseñas, segundo factor, phishing, antivirus y actualizaciones—, trámites en línea y herramientas digitales para el comercio —hoja de cálculo, procesador de textos y videollamadas—. Datos ficticios en todas las prácticas. Sesión de 5 horas: test orientativo 45 minutos y dos prácticas..

## Material del alumnado

- Este paquete es la versión del alumnado: `material-practico.pdf` y
  `examenes/<id>/alumnado.pdf` **no contienen soluciones ni respuestas**.

## Caso EUSKAL DENDA

EUSKAL DENDA es un **comercio ficticio** creado para la práctica del curso. En
todos los documentos aparece etiquetado como ficticio.

## Cómo regenerar

```bash
cd sesiones-diarias-2027
.venv/bin/python scripts/generar.py            # datos/ -> entrega/
.venv/bin/python scripts/generar.py --sesion 12   # solo una sesión (y calendario/índice)
```

La cabecera lleva los logotipos originales de Bizkaia (izquierda) y CECOBI
(derecha), extraídos del libro del alumnado sin deformar, en todos los PDF,
mapas mentales, presentaciones y el calendario Excel.

## Descarga en GitHub y comprobación de enlaces

En GitHub los documentos de este paquete se descargan en el ZIP
[sesiones-diarias-ia-comercio-2027-alumnado.zip](sesiones-diarias-ia-comercio-2027-alumnado.zip); los ficheros sueltos no están subidos uno a uno,
así que el [índice maestro](INDICE-MAESTRO.md) enlaza cada documento a ese
ZIP. Al extraerlo, cada documento queda en su ruta de la tabla.

Para que no vuelva a haber enlaces rotos, antes de subir una versión nueva
ejecuta el comprobador sobre la copia local que se va a subir:

```bash
python3 comprobar-enlaces.py <directorio-del-repositorio>
```

[comprobar-enlaces.py](comprobar-enlaces.py) recorre todos los Markdown,
verifica que cada enlace relativo exista en el árbol y sale con error si
alguno apunta a un fichero que solo va dentro de un ZIP o que no se ha
subido. No subir si marca enlaces rotos.
