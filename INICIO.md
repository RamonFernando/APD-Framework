# APD - Framework

**Ramón · 4.0.0-rc.2 · 18/12/2026**
Versión candidata para evaluación. Creación de esta edición y última modificación el 18/12/2026. El origen declarado de la metodología se remonta a 2025.

Abre [ABRIR.html](ABRIR.html) para leer la edición completa en el navegador sin instalar nada. Los archivos Markdown contienen las instrucciones editables.

## Cómo llamarlo

Escribe el nombre solo o seguido de lo que necesitas. En Codex, el acceso directo es `$apd-framework`. La configuración de ejemplo en Windows usa la carpeta **APD - Framework** del Escritorio.

| Si escribes | Se aplica | Ejemplo |
|---|---|---|
| **Reglas IA** o **Reglas de IA** | Reglas de proyecto y núcleo APD | «Reglas IA, revisa qué pruebas faltan antes de cerrar la jornada» |
| **Sistema APD 3.0** | Aprendizaje y Profesor DAW | «Sistema APD 3.0, dame una pista para este ejercicio de PHP» |
| **Sistema APD 3.1** | Trabajo real y revisión | «Sistema APD 3.1, revisa el escáner de un complemento de juego sin modificarlo» |
| **Sistema APD 3.0 y 3.1**, **Sistema APD** o **APD - Framework** | AUTO según la tarea | «Sistema APD 3.0 y 3.1, explícame el fallo y revisa la función» |
| **Desactiva APD** | Terminar la selección | «Desactiva APD» |

Se conservan «3 a pd», «Sistema 3.0», «Sistema 3.1», «APD 3.0» y «APD 3.1». Los números 3.0 y 3.1 seleccionan modos dentro de la versión actual. La orden conjunta tiene prioridad sobre los números individuales. Una cita o una pregunta sobre los nombres no activa el método. La activación por sí sola no concede permisos sobre un proyecto.

En un chat nuevo vuelve a invocarlo. Si el asistente no conoce los nombres, usa el mensaje de inicio al final de esta página. En [Conservación](Control/CONSERVACION.md) figura cómo recuperar las dos habilidades locales de Codex.

## Recordatorios al activar o retomar

Al volver a un proyecto o escribir «Reglas IA», «Sistema APD» o «APD - Framework», el asistente revisa si quedan cambios sin integrar en main. Si rechazas la integración, te pregunta si debe recordártela de nuevo. El silencio se aplica solo al cambio elegido en la copia local. [Ver preguntas, ejemplos y opciones](<Reglas de IA/RECORDATORIOS.md>).

## Qué abrir

| Necesito | Empiezo por | Resultado |
|---|---|---|
| Aprender o practicar | [Aprendizaje](<Sistema APD/4.0.0-rc.2/APRENDIZAJE.md>) | Pistas ajustadas al ejercicio y evidencia de autonomía |
| Revisar o trabajar | [Núcleo APD](<Sistema APD/4.0.0-rc.2/APD.md>) y [reglas de proyecto](<Reglas de IA/REGLAS-IA.md>) | Alcance y permisos claros |
| Pedir o comprobar información | [Contexto y pruebas](<Sistema APD/4.0.0-rc.2/CONTEXTO.md>) | Preguntas concretas con motivo |
| Empezar un proyecto | [Plantillas](<Reglas de IA/Plantillas/PROYECTO.md>) | Entorno, responsables y límites locales |
| Retomar una jornada | [Continuidad](<Reglas de IA/Plantillas/CONTINUIDAD.md>) | Último estado contrastado con el proyecto |
| Consultar quién cambió qué | [Historial común](HISTORIAL.md) | Fechas, modelos, referencias y dudas |
| Ver las mejoras | [Auditoría](Control/REVISION.md) · [Pruebas del método](Control/CASOS.md) | Decisiones y casos aún por validar |
| Comprobar una copia | [Conservación](Control/CONSERVACION.md) | Inventario y recuperación |
| Repetir las pruebas | [Guía de evaluación](testing/README.md) | Escenarios, ejemplos y límites |

## Mapa de la carpeta maestra

```
APD - Framework/
├── ABRIR.html · INICIO.md · HISTORIAL.md · VERSION.json
├── Reglas de IA/              Cómo se organiza y verifica el trabajo
│   ├── REGLAS-IA.md · HISTORIAL.md
│   └── Plantillas/            Proyecto, tarea, continuidad, cierre y asistentes
├── Sistema APD/               Cómo responde y decide el asistente
│   ├── HISTORIAL.md
│   └── 4.0.0-rc.2/            Núcleo, contexto, aprendizaje y trabajo
├── Control/                   Revisión, casos, integridad y habilidades para Codex
└── testing/                   Ejemplos y guía de evaluación
```

## Uso en una sesión nueva

Si la IA dispone de acceso, indícale esta carpeta y el proyecto concreto. Si no lo tiene, comparte solo el núcleo, la ficha del proyecto y la tarea. No envíes el archivo histórico a terceros. Una carpeta guardada no implica que todos los asistentes puedan verla ni que la lean automáticamente.

> Lee INICIO.md, VERSION.json y los archivos señalados en componentes.apd y componentes.reglas. CONTEXTO=AUTO. Antes de actuar, distingue revisión, cambio local e integración. Identifica el proyecto correcto y respeta sus límites. Si falta un dato que decide el resultado, revisa las fuentes accesibles y pregúntame solo por lo que quede pendiente.

Para un proyecto nuevo, fija la versión elegida en su ficha y adapta las plantillas. Los ejemplos se refieren al proceso de Ramón. Si lo adaptas para tu equipo, sustituye el nombre del responsable y acuerda permisos, ramas y excepciones. Conserva los expedientes, datos privados y registros de tus proyectos fuera de esta edición pública.

La procedencia de la edición figura en el [registro común](HISTORIAL.md). Los originales se conservan aparte. Esta carpeta se traslada y se respalda como una unidad.
