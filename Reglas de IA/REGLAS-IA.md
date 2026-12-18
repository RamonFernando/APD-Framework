# Reglas de IA para proyectos · 4.0.0-rc.2

Ramón define el objetivo y las autorizaciones. Aplicar el [núcleo APD](<../Sistema APD/4.0.0-rc.2/APD.md>) y [CONTEXTO=AUTO](<../Sistema APD/4.0.0-rc.2/CONTEXTO.md>) salvo ajuste expreso. Este documento es la referencia de procedimiento. El proyecto concreto aporta sus datos, permisos y restricciones. [Historial de reglas](HISTORIAL.md).

## 1. Preparar una sola vez

1. Confirmar carpeta raíz, titular, cuenta, visibilidad, rama de producción y destino real. Si falta un repositorio, comprobar que no se está operando en un directorio superior ajeno. No inicializar ni publicar un repositorio al hacer una simple revisión.
2. Rellenar la [ficha de proyecto](Plantillas/PROYECTO.md). Incorporar solo las plantillas necesarias. Conservar instrucciones previas y resolver incompatibilidades antes de sustituirlas. Registrar versión APD y diferencias locales.
3. Definir qué prueba acredita éxito, qué datos no se comparten y cómo restaurar. Excluir credenciales, configuraciones privadas, dependencias generadas y datos de usuarios antes del primer commit. Revisar la lista efectiva de archivos.
4. Si el proyecto admite IA, mantener entradas breves para cada herramienta apuntando a las mismas reglas. Una IA sin acceso debe pedir el mínimo fragmento relevante. No copiar expedientes, reglas de otros clientes o todo el histórico al repositorio.

## 2. Responsabilidades

| Rol | Responsabilidad |
|---|---|
| Dirección | Ramón o el responsable designado decide alcance, conflictos e integración |
| Planificación y auditoría | Define criterios, evalúa riesgos y contrasta evidencia |
| Implementación | Ejecuta solo el encargo y conserva la autoría real |
| Pruebas | Reproduce casos y registra resultados, límites y entorno |
| Integración | Revisa la versión candidata y ejecuta el cierre autorizado |

Asignar por competencia y disponibilidad. Un modelo o una persona puede desempeñar varios roles. No presentar una autorrevisión como independiente. Conservar prefijos G, C y U si el proyecto ya los usa. Usar identificadores estables por tarea, incidencia, auditoría y decisión. Las iniciales no certifican la identidad de un modelo.

## 3. Día natural de desarrollo

Al retomar o activar APD, incluso si solo se recibe el comando, aplicar primero los [recordatorios de integración](RECORDATORIOS.md). Cada día natural de Madrid va desde las 00:00 incluidas hasta las 00:00 del día siguiente excluidas. Al cambiar la fecha, comprobar los pendientes antes de continuar. Ni la fecha ni la consulta autorizan integrar cambios.

Aplicar este flujo en proyectos Git de Ramón que adopten el cierre diario. Un ejercicio sin Git no necesita crear ramas. En equipos externos respetar el procedimiento autorizado del repositorio.

1. Al iniciar, leer solo la tarea, el estado y los límites necesarios. Comprobar `git status -sb`, raíz y ramas. Actualizar referencias cuando esté autorizado. Preservar cambios ajenos. Si la ficha difiere de la rama, la versión o los archivos reales, comunicar al usuario la diferencia y su efecto **antes de la primera escritura**, incluso si hay poca cuota. Si el alcance sigue claro, continuar con la referencia comprobada. Si la diferencia cambia el encargo o los permisos, aclarar primero el punto afectado.
2. Solo en días de trabajo, crear o reutilizar una rama `dev-DDMMYYYY` con fecha de Madrid. Usar la rama estable actualizada como base si se crea. Si queda trabajo anterior sin integrar, contrastarlo antes de continuar. Nunca perder una regla o tarea pendiente por cambiar de fecha.
3. Crear o reutilizar la subrama de cada participante activo, por ejemplo `dev-DDMMYYYY-gpt`. Si trabajan a la vez usar copias independientes. Separar archivos o secciones y acordar el orden de integración. Si se solapan, coordinar antes de editarlos.
4. Definir una [tarea](Plantillas/TAREA.md) verificable. Si hay un defecto previo, documentar el estado inicial. Para riesgo alto, preparar un respaldo y una vía de recuperación antes de modificar. Registrar ideas ajenas al alcance como propuestas.
5. Hacer un commit funcional por punto con sus pruebas. Evitar mezclar correcciones independientes. Formato recomendado `G-001 Describir la tarea — hecho por GPT`. Usar `git show --stat <hash>` para contrastar ese punto. El historial puede agrupar referencias posteriores en un commit documental. Un hash definitivo no se conoce antes de crear el commit.
6. Respaldar cada avance verificado en su subrama remota autorizada. Verificar el hash remoto. Integrar en la diaria solo tareas revisadas. Si una tarea no pasa las pruebas, registrar el bloqueo y preservar el trabajo aislado sin marcarlo como completado. Si el proyecto permite un respaldo de trabajo incompleto, identificarlo como borrador y excluirlo de la candidata.
7. No enviar directamente a producción. No forzar envíos, rehacer commits ya publicados ni reescribir ramas compartidas. Un acuerdo de equipo, un bloqueo local y una protección del servidor son controles diferentes. Comprobar cuáles existen y dónde.

## 4. Evidencia y continuidad

Cada hecho tiene un registro principal. El resto de documentos enlaza por ID. Usar una única [ficha de continuidad](Plantillas/CONTINUIDAD.md) en proyectos pequeños o separar las secciones si crecen.

| Registro | Pregunta que responde |
|---|---|
| Reparto y estado actual | ¿Qué está aprobado, bloqueado o por hacer y quién lo lleva? |
| Historial de trabajo | ¿Qué pasó, cuándo, con qué autor, modelo, versión y hash? |
| Decisiones | ¿Por qué se eligió una opción y qué se descartó? |
| Errores | ¿Cómo se reproduce, qué causa se comprobó y qué impide repetirlo? |
| Auditoría | ¿Qué riesgo, evidencia, responsable y criterio de cierre quedan? |
| Pruebas | ¿Qué se ejecutó exactamente sobre qué versión y con qué resultado? |
| Recuperación | ¿Qué copia utilizable existe y cómo se verificó la restauración? |

Conservar separados los estados de implementación, pruebas automáticas, pruebas reales, revisión independiente, aprobación, integración y publicación. Usar pendiente, superado, fallido, bloqueado o no aplicable con motivo según corresponda. Nunca inferir una etapa de la anterior.

## 5. Cierre y recuperación

Completar la [lista de cierre](Plantillas/CIERRE.md) sobre la candidata final. Revisar la diferencia completa contra la rama estable y verificar que no contiene secretos. Ejecutar las pruebas aplicables y comprobar el comportamiento real afectado. Una simulación por sí sola no acredita una prueba en el cliente. Ante un fallo o una comprobación necesaria pendiente, dejar el cambio en desarrollo. Registrar el motivo.

Solo en el cierre acordado o al resolver un pendiente, con las pruebas superadas y aprobación expresa de Ramón para esa candidata, integrar mediante solicitud de cambios que conserve los commits. Comprobar el resultado remoto. Crear etiqueta y ZIP verificado cuando exista una nueva versión estable. No confundir integración con instalación o publicación. Si cambia el contenido aprobado, evaluar y repetir la validación afectada.

Para recuperar, distinguir código, preferencias y datos. Elegir la última copia comprobada y revertir en una rama de recuperación. Identificar los padres de una fusión antes de decidir cómo deshacerla. No aplicar instrucciones de reversión mecánicamente. Probar, registrar el resultado y pasar por revisión antes de integrar. En urgencias, seguir el plan de contingencia aprobado para ese proyecto.

## 6. Seguridad, coste y cambios del método

- Limitar acceso y registros a lo necesario. No imprimir tokens, inventarios, datos personales ni volcados sin filtrar. Si existe una exposición, avisar sin repetir el secreto y seguir el plan de respuesta.
- Distinguir host, contenedor, cliente, pruebas y producción. No añadir dependencias ni actualizar versiones mayores sin el alcance correspondiente. Registrar motivo, versión y vigencia de aprobaciones tecnológicas.
- Leer por tarea. Usar pruebas dirigidas durante el cambio y la batería completa al cierre. Un cambio posterior que afecte al resultado requiere volver a probarlo.
- Registrar también los cambios a las propias reglas. Identificar versión previa, fecha original, fecha de edición, modelo o persona, evidencia de autoría y motivo. Probar el nuevo comportamiento antes de recomendar su adopción. El [registro maestro](../HISTORIAL.md) conserva el procedimiento.
