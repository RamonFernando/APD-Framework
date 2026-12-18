# Instalación y verificación

## Lectura y uso con un asistente

Extrae el ZIP completo de una versión de confianza. Abre [ABRIR.html](../ABRIR.html) sin conexión o consulta [Inicio](../INICIO.md) en GitHub. Si ya hay otras instrucciones en tu proyecto, compara los permisos y conserva las restricciones aplicables. La carpeta de ejemplos no necesita acceso a tus proyectos reales.

## Habilidades para Codex

1. Si usas Windows con la configuración del ejemplo, coloca el paquete en una carpeta llamada **APD - Framework** en el Escritorio. Si ya existe, conserva la versión instalada y compara ambas antes de actualizarla.
2. Lee las habilidades [apd-framework](Codex/apd-framework/SKILL.md) y [sistema-3-0](Codex/sistema-3-0/SKILL.md). Al usar otro sistema operativo o carpeta, ajusta la ruta de carga en tu copia de la habilidad principal.
3. Copia las dos carpetas de `Control/Codex` al directorio de habilidades de tu perfil, habitualmente `.codex/skills`. Conserva cualquier personalización previa. La segunda habilidad utiliza la primera y aporta el acceso clásico.
4. Abre una conversación nueva y prueba `$apd-framework` o `$sistema-3-0`. Comprueba qué versión ha leído antes de encargar un cambio. En otros asistentes utiliza el [modelo de instrucciones](<../Reglas de IA/Plantillas/ASISTENTES.md>).

La guía conserva el flujo de Ramón como ejemplo. Sustituye el responsable de las autorizaciones y los datos del proyecto antes de adoptarla en un equipo.

## Integridad y recuperación

Con PowerShell 7, desde la raíz, ejecuta `./Control/Verificar.ps1`. Comprueba la lista de archivos y sus huellas, la versión y los enlaces de los documentos. El inventario excluye su propio fichero y los metadatos de Git. Conserva una referencia independiente al commit de confianza. Si la verificación falla, conserva tus cambios y compara con una extracción limpia de ese commit.

Después de cambiar los Markdown en una copia de desarrollo, regenera la vista con `./Control/GenerarVista.ps1`. Revisa las diferencias y actualiza las huellas antes de preparar otra entrega. Una comprobación de archivos no evalúa las decisiones de una IA. Consulta la [guía de pruebas](../testing/README.md).
