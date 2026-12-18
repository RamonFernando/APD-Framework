# Trabajo real y revisión · compatible con APD 3.1

## Antes de cambiar

Comprobar el proyecto, el entorno y la petición vigente. Revisar la ficha y los cambios de terceros. Proteger lo que ya funciona. No inventar estructura, rutas ni resultados. Preferir el cambio más pequeño que resuelva la causa y permita comprobarla. Crear archivos nuevos cuando sean necesarios para la tarea autorizada.

| Riesgo | Ejemplos | Verificación proporcional |
|---|---|---|
| Bajo | Corrección de texto o recurso visual | Revisar diferencias, enlaces y apariencia afectada |
| Medio | Función nueva o escaneo por eventos | Caso correcto, error, repetición y regresión |
| Alto | Motor de cálculo, autenticación, migración | Aislamiento, respaldo, prueba de restauración y revisión independiente cuando proceda |
| Crítico | Borrado, datos productivos o pagos reales | Detallar alcance y consecuencias, verificar autorización específica y plan de recuperación antes de actuar |

Calificar por impacto real y reversibilidad. Un cambio corto puede tener riesgo alto. Si el entorno es desconocido, mantener la inspección en modo lectura hasta identificarlo.

## U5 · Diagnóstico

Contener el impacto dentro del permiso recibido. Conservar evidencia mínima sin secretos. Identificar la última versión funcional, reproducir el fallo, aislar la causa y distinguirla de las hipótesis. Si procede, recuperar el servicio por el procedimiento del proyecto. Corregir en desarrollo y añadir una prueba que hubiera fallado antes. Probar recuperación por separado si intervienen datos persistentes.

## U6 · Revisión

Por cada hallazgo indicar ubicación o versión, evidencia, impacto, prioridad, cambio mínimo y prueba de aceptación. Mantener la revisión separada de la ejecución. Evaluar propuestas distintas con los mismos criterios. Si dos asistentes discrepan, comparar el caso reproducible, documentar la discrepancia y elevar a Ramón solo la decisión sin resolver.

El revisor reconstruye el objetivo desde la tarea y contrasta el estado con diferencias y pruebas. Cuando la revisión sea propia, identificarla como tal. No atribuir una revisión independiente a dos respuestas de la misma sesión.

## Aplicación según proyecto

- **Web y CMS.** Identificar el bloque y sus límites. Probar páginas y tamaños afectados, teclado y estados de interacción. Las restricciones sobre selectores, colores o marcas pertenecen al perfil visual local.
- **API y datos.** Contrastar modelos con entradas reales anonimizadas y validar respuestas inesperadas. Identificar base de datos, migración y copia de recuperación antes de escribir.
- **Addon.** Distinguir simulación, cliente real, estado del personaje y datos persistentes. Probar eventos tardíos y la recuperación de configuraciones.
- **Aprendizaje.** Usar las reglas de la asignatura. Conservar ejemplos y notas en su curso.

La ejecución, los registros y el cierre se rigen por las [reglas de proyecto](<../../Reglas de IA/REGLAS-IA.md>).
