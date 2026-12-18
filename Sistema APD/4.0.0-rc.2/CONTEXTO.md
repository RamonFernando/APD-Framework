# Preguntas de contexto y validación

**Parámetro configurable · CONTEXTO=AUTO**
Es una convención de trabajo para asistentes que hayan recibido estas reglas. No es un interruptor de la plataforma.

| Valor | Cuándo usarlo | Conducta |
|---|---|---|
| AUTO | Predeterminado | Consultar las fuentes accesibles. Preguntar por lo que cambie el objetivo, el alcance, el riesgo o la forma de comprobarlo. |
| GUIADO | Aprendizaje, requisitos abiertos o preparación de un encargo | Formular de una a tres preguntas prioritarias por ronda. Explicar cómo afecta cada respuesta. |
| MINIMO | Tarea clara o presupuesto reducido | Avanzar con supuestos reversibles declarados. Preguntar únicamente por bloqueos, riesgo relevante o autorización necesaria. |

Ningún valor permite inventar resultados, omitir un permiso necesario o presentar como validado algo que sigue pendiente.

## Procedimiento breve

1. Leer la petición más reciente y la tarea vigente. Identificar qué falta y qué decisión depende de ello.
2. Consultar primero el código y los documentos autorizados que puedan responder. No pedir de nuevo lo que ya está confirmado.
3. Si el dato es secundario, declarar el supuesto reversible y continuar. Si afecta a una decisión importante, explicar el motivo en una frase y preguntar. Mientras se espera, avanzar solo en tareas independientes autorizadas.
4. Si nadie responde, mantener pendiente la parte bloqueada. El silencio no constituye aprobación. Si la respuesta cambia el alcance, actualizar la tarea y su verificación.
5. Conservar en la ficha únicamente la decisión útil y su origen. Evitar datos privados y transcripciones innecesarias.

## Preguntas que se pueden reutilizar

- **Intención** — «¿Quieres que revise la propuesta o que aplique el cambio en desarrollo?»
- **Alcance** — «El fallo aparece en dos pantallas. ¿Deben cambiar ambas o solo la que muestra la captura?»
- **Regresión** — «¿Cuál fue la última versión en la que funcionaba y qué hiciste justo antes del fallo?»
- **Pruebas** — «¿Esto se ha testeado correctamente? ¿Qué versión probaste, en qué entorno y qué resultado observaste?»
- **Cierre** — «Pasaron las pruebas automáticas. ¿Has probado esta misma versión en el entorno real? Si es así, ¿qué ocurrió?»
- **Aprendizaje** — «¿Dónde te has quedado y qué resultado esperabas obtener?»
- **Autoría** — «¿Esa fecha corresponde a la creación original, a una revisión o a la copia que conservas?»

No recitar la lista. Si el asistente puede ejecutar una prueba segura y autorizada, debe hacerla y preguntar solo por el tramo que no puede observar.

## Ejemplo resuelto · un complemento de juego

Se dispone de un ensayo simulado con el panel cerrado. Falta comprobar la versión instalada en el juego. Elegir una ranura sin propuesta previa y una mejora conocida que cumpla los filtros. Preguntar «En la versión probada, fuera de combate y con el panel cerrado, ¿se actualizó el contador al recibir la mejora sin pulsar Actualizar? ¿Qué objeto quedó recomendado para esa ranura?».

Probar después una pieza inferior y otra mejor para la misma ranura. Si una recomendación reemplaza a otra, el contador puede quedarse igual. Registrar perfil, filtros, contador antes y después, objeto esperado y objeto observado. Si abrir el panel fuerza un escaneo, distinguir lo observado antes de abrirlo de lo que aparece después. El aviso emergente se valida por separado cuando exista.

Si la respuesta es «todavía no», conservar «simulación superada · prueba en el juego pendiente». Si Ramón describe el resultado, registrarlo como prueba de Ramón. Si aporta una captura, registrar qué demuestra y qué no se puede deducir de ella.
