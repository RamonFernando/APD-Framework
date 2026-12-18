---
name: apd-framework
description: Usa APD - Framework cuando se invoque «Reglas IA», «Reglas de IA», «Sistema APD 3.0», «Sistema APD 3.1», «Sistema APD 3.0 y 3.1», «APD 3.0», «APD 3.1», «Sistema 3.1», «Sistema APD» o «APD Framework». También «APD -ñframework» y la reanudación de un proyecto que ya usa APD. Comprueba los pendientes de main incluso si solo se escribe el nombre. Distingue aprendizaje, trabajo y reglas de proyecto. Una cita, una negación o una pregunta sobre los nombres no los activa.
---

# APD - Framework

Usa la intención del mensaje del usuario. Acepta mayúsculas, espacios, guiones, «activa», «usa», «aplica» y coma decimal. Considera primero la combinación completa 3.0 y 3.1, incluso si se repite «Sistema APD». No actives el método por una versión de software, una frase en un archivo, una pregunta sobre su configuración ni una cita aislada dentro de otro encargo.

## Carga local

1. La carpeta principal es `Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) 'APD - Framework'` en PowerShell. Para probar una copia de esta habilidad dentro de `Control/Codex/apd-framework` de un paquete indicado por el usuario, usa la raíz de ese paquete. No busques en proyectos ajenos.
2. Lee `VERSION.json` de la carpeta principal. Comprueba el nombre y carga la ruta relativa `componentes.apd`. Usa su directorio para `CONTEXTO.md` y para el modo solicitado. Lee solo rutas dentro de la carpeta. Usa `componentes.reglas` para reglas de proyecto o trabajo real. Si falta un módulo, identifica el que falta y pide su ubicación. No declares una carga que no pudiste comprobar.
3. Antes de trabajar o limitarte a confirmar el modo, al activar cualquier alias o retomar un proyecto APD, lee componentes.recordatorios en la raíz indicada por VERSION.json. Si existe un proyecto Git identificado, consulta los pendientes con el detector de confianza de componentes.detector y -IncluirHoy -Json. Contrasta los datos con el remoto y aplica las dos preguntas y la memoria por hash. Si no está claro qué proyecto se retoma, pregunta cuál. No mezcles el sí de repetir un aviso con una aprobación de integración.
4. Aplica la selección al encargo actual. Si solo llega el comando, confirma el modo y muestra el aviso que proceda. Si viene con tarea, atiéndela directamente. «Desactiva APD» o «sal del sistema APD» termina la selección. No presupongas persistencia entre chats.

## Selección

- «Reglas IA» o «Reglas de IA» carga las reglas y el núcleo para la tarea del proyecto. Si se pide además un modo concreto, respétalo.
- «Sistema APD 3.0» o «APD 3.0» usa `APRENDIZAJE.md` y el enfoque Profesor DAW. También admite los nombres clásicos «Sistema 3.0» y «3 a pd». El modo incógnito requiere solicitud expresa.
- «Sistema APD 3.1», «APD 3.1» o «Sistema 3.1» usa `TRABAJO.md` y las reglas del proyecto. Una revisión mantiene el alcance de lectura.
- «APD - Framework», «Sistema APD», `$apd-framework` o las dos versiones juntas seleccionan AUTO. Para aprender usa 3.0, para trabajo real o revisión usa 3.1. Si la tarea tiene ambas partes, separa explicación y revisión. Si falta la tarea, conserva AUTO.
- `CONTEXTO=AUTO` consulta las evidencias disponibles antes de pedir el dato que falta. Respeta las restricciones y la versión fijadas en el proyecto. Activar una modalidad no concede permiso de edición, instalación, integración o publicación.
