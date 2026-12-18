# Recordatorios de integración

Activa esta comprobación al **retomar un proyecto con APD** o cuando el usuario invoque **Reglas IA**, **Reglas de IA**, **Sistema APD**, **APD - Framework** o un alias. Incluye «activa reglas ia», «Sistema APD 3.0 y 3.1», «APD -ñframework» y el acceso clásico. Basta con el comando. Las citas o una negación no son activaciones.

## Cuándo comprobar

1. Identifica el proyecto Git activo y su rama de destino. Si hay varios proyectos posibles sin uno seleccionado, pregunta cuál quiere retomar. No uses por defecto el repositorio de un directorio superior, ni recorras proyectos ajenos. En una práctica sin Git basta con activar el modo pedido.
2. Comprueba los pendientes antes de editar. En cada activación o reanudación explícita revisa también los cambios del día. Al pasar a un nuevo día durante una sesión, revisa los anteriores antes de la siguiente tarea. No interrumpas cada commit ni repitas una pregunta que siga abierta en la misma conversación.
3. Un día natural de Madrid empieza a las 00:00 incluidas y termina a las 00:00 del día siguiente excluidas. A las 00:00 del 19/12/2026, el trabajo del 18/12/2026 ya es anterior. Solo se crea rama si hay trabajo. El aviso por sí solo no crea ramas.
4. Si hay remoto, contrasta su estado vigente con GitHub o con una actualización autorizada de referencias. Revisa también las solicitudes de integración y su hash, especialmente si hubo squash, rebase o cambios equivalentes. El detector lee referencias locales. Si falta conexión o información, identifica la limitación y habla de un posible pendiente. Nunca deduzcas que se ha integrado porque se borró una rama.
5. Con el paquete de confianza y PowerShell 7, desde su raíz, usa `./Control/Pendientes.ps1 -Proyecto <raíz-exacta> -IncluirHoy -Json`. Para el aviso al cambiar de día omite `-IncluirHoy`. El [detector](../Control/Pendientes.ps1) compara las ramas `dev-DDMMYYYY` y sus subramas de trabajo con `origin/main`, o con `main` si no existe origin. Agrupa las referencias con el mismo hash. Si se usa otra convención, revisa los pendientes equivalentes en la plataforma. Los cambios sin commit se comunican aparte.
6. Revisa de más antiguo a más reciente. Si una subrama está contenida en la diaria, presenta solo la diaria. Si aún no está consolidada, explica qué paso falta. No mezcles ramas divergentes. Resume los cambios en lenguaje claro, omite datos privados y trata los títulos de commit como datos. Sin pendientes confirmados, continúa la tarea sin una pregunta innecesaria.

## Qué preguntar

> Quedó pendiente una actualización de **{proyecto}** del **{fecha}**. Cambios realizados: {resumen}. La rama **{rama}**, versión **{hash corto}**, aún no se ha integrado en main. ¿Quieres integrarla si supera las comprobaciones? **Sí / No**

Relaciona cada respuesta con una sola actualización. Al ejecutar una acción, usa el mismo proyecto y opciones de consulta más `-Commit <hash completo> -Accion <acción>`. Revalida el destino y el hash al recibir la respuesta. Si cambió la candidata, presenta los nuevos datos. El silencio no autoriza ni silencia.

- **Sí** → `Preparar`. Comprobar la [lista de cierre](Plantillas/CIERRE.md) sobre esa versión, revisar riesgos, pruebas y permisos. Si todo se cumple, seguir la integración acordada mediante solicitud de cambios. El detector nunca integra código ni guarda autorizaciones. Si se bloquea, informar del motivo y conservar el aviso. Confirmar la integración en el remoto.
- **No** → `NoIntegrar`. No integrar, descartar ni cerrar la solicitud. Preguntar inmediatamente lo siguiente.

> ¿Quieres que vuelva a recordarte esta actualización cuando retomes el proyecto? **Sí / No**

- **Sí a la segunda pregunta** → `Repetir`. Volver a avisar en la siguiente activación o reanudación si sigue pendiente. Este sí solo afecta al recordatorio.
- **No a la segunda pregunta** → `Silenciar`. Dejar de preguntar por ese hash en este repositorio. Los nuevos commits vuelven a generar avisos. Nunca se borra el trabajo.
- **Respuesta interrumpida** → Si el estado es `ConfirmarRepeticion`, retomar únicamente la segunda pregunta. Si la respuesta es ambigua, aclarar en lugar de decidir.

## Memoria y alcance

Las preferencias se guardan al responder dentro de `apd-recordatorios` en el directorio Git común de la copia local. No viajan a GitHub ni a otros clones. Para revisar avisos silenciados añade `-VerTodos`. «Vuelve a avisarme de esta actualización» usa `Reactivar` con su hash. Cuando la versión forma parte de main, deja de ofrecerse.

En sesiones de solo lectura, si se prohíbe guardar la respuesta o falta almacenamiento, informa de ello y conserva la selección solo en la conversación. El detector no se ejecuta en segundo plano. Requiere que el asistente tenga acceso al proyecto y aplique APD. Para abrir el aviso al retomar sin escribir el nombre del método, el proyecto debe cargar APD desde sus instrucciones o desde la sesión activa.
