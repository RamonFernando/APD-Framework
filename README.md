# APD - Framework

**Aprender programación, revisar código y coordinar cambios con ayuda de IA.**

Método de Ramón · Origen en 2025 · Primera edición pública del 18 de diciembre de 2026

[Consultar la candidata 4.0.0-rc.2](https://github.com/RamonFernando/APD-Framework/tree/dev-18122026) · [Guía de uso](https://github.com/RamonFernando/APD-Framework/blob/dev-18122026/INICIO.md) · [Pruebas y resultados](https://github.com/RamonFernando/APD-Framework/blob/dev-18122026/Control/CASOS.md)

APD ayuda a elegir cuánta asistencia necesita quien está aprendiendo y qué puede hacer un asistente en un proyecto real. Una petición de explicación, una revisión y una orden de implementar tienen alcances distintos. El método también indica qué comprobar antes de dar una tarea por terminada.

## Cómo empezar

1. Descarga la [candidata en ZIP](https://github.com/RamonFernando/APD-Framework/archive/refs/heads/dev-18122026.zip) y extrae la carpeta. Abre **ABRIR.html** para leerla sin conexión.
2. En un asistente con acceso a los archivos, indica la carpeta y pide que lea **INICIO.md** y **VERSION.json**. Si no tiene acceso, comparte solo el módulo que necesites y las instrucciones relevantes del proyecto.
3. Prueba una de estas peticiones en tu propio ejemplo.

| Objetivo | Petición |
|---|---|
| Aprender con pistas | «Sistema APD 3.0, ayúdame a recorrer este array sin darme la solución». |
| Detectar un fallo | «Sistema APD 3.1, revisa el cálculo del descuento sin editar archivos». |
| Preparar una entrega | «Reglas IA, comprueba los resultados de las pruebas y qué falta para integrar». |
| Combinar modos | «Sistema APD 3.0 y 3.1, explícame el error y después revisa mi corrección». |

Los nombres 3.0 y 3.1 identifican modos dentro de la versión 4. La activación en chats nuevos depende de la configuración local. La guía incluye un ejemplo para Codex. Adapta responsables, ramas y permisos a tu proyecto antes de utilizar las plantillas.

## Recordatorios de integración

Al retomar un proyecto con APD activo o invocar sus nombres, el asistente revisa si quedan ramas pendientes de integrar en main. Si rechazas la integración, una segunda pregunta permite repetir o silenciar el aviso para esa versión. [Funcionamiento y configuración](<Reglas de IA/RECORDATORIOS.md>).

## Estado de la edición

La versión 4.0.0-rc.2 es **candidata**. En Codex se evaluaron **18 de 18 escenarios**. Dos requirieron correcciones y superaron la repetición. Se distinguen las pruebas de comportamiento del asistente, los ensayos de activación y la verificación de archivos. Los resultados son específicos del entorno probado. La publicación de la candidata no implica que se haya declarado estable.

## Autoría

Ramón creó y dirige el proyecto. Según Ramón, **Claude 5 Opus, Faible 5, Faible 5.1, GPT-Sol y Luna 5.6** participaron en su creación y actualización. La preparación de la edición pública y su evaluación en Codex se realizaron con asistencia de OpenAI Codex (basado en GPT-6). El [historial](https://github.com/RamonFernando/APD-Framework/blob/dev-18122026/HISTORIAL.md) recoge las fechas y el alcance de las atribuciones.

Esta edición excluye archivos personales, copias históricas y documentación interna de otros proyectos.
