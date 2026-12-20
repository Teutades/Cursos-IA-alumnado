# 📝 Exámenes encadenados — IA para el comercio de proximidad

Nueve exámenes que se construyen **uno sobre otro**, sobre la misma máquina virtual de cada alumno/a: primero se instala el sistema operativo, después el agente en ese sistema, y así hasta tener el sistema completo del comercio funcionando y defendido.

Cada examen tiene **20 preguntas tipo test** y **2 ejercicios prácticos**. El caso de trabajo es **EUSKAL DENDA, un comercio ficticio** creado para el curso; todos los datos de clientes, productos y campañas usados en los exámenes son ficticios.

## Planificación propuesta

Fechas propuestas a partir de finales de enero, pendientes de confirmar con el calendario del centro. Se evita la pausa de Semana Santa propuesta (22–29/03/2027) y el curso termina el 16/04/2027.

| Nº | Fecha propuesta | Qué se construye | Qué se necesita del anterior |
|:--|:--|:--|:--|
| [1](examen-01.md) | Jue 28/01/2027 | Instalar el sistema operativo: Debian 13 en máquina virtual, usuario, red, actualizaciones y snapshot | Nada: máquina virtual limpia |
| [2](examen-02.md) | Lun 08/02/2027 | Instalar el agente en ese sistema: agente local con permisos acotados y primera tarea supervisada | El Debian 13 del examen 1 funcionando |
| [3](examen-03.md) | Jue 18/02/2027 | Modelo local: Ollama + Qwen, API local, prompts con salida JSON y límites de contexto | Sistema y agente de los exámenes 1–2 |
| [4](examen-04.md) | Lun 01/03/2027 | CRM del comercio: SuiteCRM, ficha de EUSKAL DENDA (ficticio), contactos y consentimientos | La VM con agente y modelo local |
| [5](examen-05.md) | Jue 11/03/2027 | Automatización: n8n, webhook de formulario, idempotencia y alta en el CRM | El SuiteCRM del examen 4 |
| [6](examen-06.md) | Vie 19/03/2027 | Canales y marketing: formulario web/chat simulado, contenido con revisión editorial y métricas | El flujo n8n → CRM del examen 5 |
| [7](examen-07.md) | Mié 31/03/2027 | Conocimiento y personalización: RAG local, contexto de cliente con consentimiento y reglas anti-invención | CRM, automatización y canal de los exámenes 4–6 |
| [8](examen-08.md) | Jue 08/04/2027 | Seguridad y operación: RGPD, copias y restauración, monitorización, niveles de autonomía y derivación a humano | El sistema completo de los exámenes 1–7 |
| [9](examen-09.md) | Jue 15/04/2027 | Integración final: sistema completo funcionando, demostración, defensa y prueba de recuperación | Todo lo anterior, con copia de seguridad del examen 8 |

## Normas comunes

- **Duración:** cada examen se hace dentro de una sesión de 5 horas (09:00–14:00, descanso incluido). Orientativo: test 45 minutos y el resto para las dos prácticas y la puesta en común.
- **Puntuación:** test 40 % (4 puntos, 0,2 por pregunta) y prácticas 60 % (3 puntos cada una). Total sobre 10.
- **Snapshot antes de empezar:** antes de cada examen se hace una instantánea (snapshot) de la máquina virtual. Es el punto de restauración si algo sale mal.
- **Si la máquina falla:** se restaura el snapshot y se continúa; un mismo fallo técnico no se penaliza dos veces. Lo importante es demostrar el procedimiento, no tener suerte con la máquina.
- **Materiales permitidos:** libro del alumnado, fichas de ejercicios prácticos y los scripts de arquitectura local del repositorio. No se usan datos personales ni credenciales reales: donde haga falta una clave se escribe un valor de práctica tipo `CAMBIA_...`.
- **Adaptaciones:** cada examen incluye variante de refuerzo (pasos más guiados) y de ampliación (reto extra) según el nivel digital.

## Relación con el resto del material

- Libro del alumnado y ejercicios prácticos de sesión: carpeta superior `01-ia-comercio-proximidad/`.
- Manuales y scripts de instalación (Hermes y OpenCode): `../../03-arquitectura-local-ia/`.
