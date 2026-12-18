# Solo lectura. Ejecutar dentro de una copia de confianza.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath $PSScriptRoot).Parent.FullName
$index = 'Control/INVENTARIO.csv'
$files = @{}
$entries = Get-ChildItem -LiteralPath $root -Force | Where-Object Name -ne '.git' | ForEach-Object {
    if ($_.PSIsContainer) { Get-ChildItem -LiteralPath $_.FullName -Recurse -File -Force } else { $_ }
}
foreach ($file in $entries) {
    $path = $file.FullName.Substring($root.Length + 1).Replace('\','/')
    if ($path -ne $index) { $files[$path] = $file }
}
$rows = @(Import-Csv -LiteralPath (Join-Path $root $index) -Encoding UTF8)
if ($rows.Count -eq 0) { throw 'Inventario vacio.' }
$reviewed = @{}
$issues = [System.Collections.Generic.List[string]]::new()
foreach ($row in $rows) {
    $name = $row.Ruta
    if ([string]::IsNullOrWhiteSpace($name)) { throw 'Fila sin ruta.' }
    if ($reviewed.ContainsKey($name)) { $issues.Add("Ruta duplicada: $name"); continue }
    $reviewed[$name] = $true
    if (!$files.ContainsKey($name)) { $issues.Add("Falta: $name"); continue }
    $file = $files[$name]
    if ($file.Length -ne [long]$row.Bytes -or
        (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -ne $row.SHA256) {
        $issues.Add("Modificado: $name")
    }
}
foreach ($name in $files.Keys) {
    if (!$reviewed.ContainsKey($name)) { $issues.Add("Adicional: $name") }
}
if ($issues.Count) { throw ($issues -join [Environment]::NewLine) }

$version = Get-Content -LiteralPath (Join-Path $root 'VERSION.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$required = @('INICIO.md','HISTORIAL.md','Reglas de IA/HISTORIAL.md','Sistema APD/HISTORIAL.md',
    'Control/Verificar.ps1', 'ABRIR.html', $version.componentes.reglas, $version.componentes.apd,
    "Sistema APD/$($version.version)/CONTEXTO.md", $version.componentes.habilidad_codex, $version.componentes.acceso_clasico)
if ($version.name -ne 'APD - Framework' -or
    'Reglas IA' -notin $version.activacion.reglas -or
    'Sistema APD 3.0' -notin $version.activacion.aprendizaje -or
    'Sistema APD 3.1' -notin $version.activacion.trabajo -or
    'Sistema APD 3.0 y 3.1' -notin $version.activacion.auto) { throw 'Revisar nombres de activacion' }
foreach ($name in $required) {
    if (!$files.ContainsKey($name)) { throw "Falta componente de esta version: $name" }
}
$links = 0
foreach ($name in $files.Keys) {
    if ($name -notlike '*.md' -or $name -like 'Archivo/Fuentes/*') { continue }
    $doc = $files[$name]
    $content = [IO.File]::ReadAllText($doc.FullName)
    foreach ($match in [regex]::Matches($content,'\]\(<?([^)>]+)>?\)')) {
        $url = $match.Groups[1].Value.Split('#')[0]
        if (!$url -or $url -match '^https?://') { continue }
        $dest = [IO.Path]::GetFullPath([IO.Path]::Combine($doc.DirectoryName,[uri]::UnescapeDataString($url)))
        if (!$dest.StartsWith($root + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
            throw "Enlace fuera de la carpeta: $name -> $url"
        }
        $relative = $dest.Substring($root.Length + 1).Replace('\','/')
        if ($relative -ne $index -and !$files.ContainsKey($relative)) { throw "Enlace roto: $name -> $url" }
        $links++
    }
}
"OK APD $($version.version) | $($files.Count) archivos SHA-256 | $links enlaces locales en Markdown"
