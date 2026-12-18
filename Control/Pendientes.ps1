#requires -Version 7.0
# Solo consulta Git. Las respuestas de aplazamiento se guardan en el directorio interno de Git.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Proyecto,
    [ValidateSet('Consultar','Preparar','NoIntegrar','Repetir','Silenciar','Reactivar')]
    [string]$Accion = 'Consultar',
    [ValidatePattern('^([a-f0-9]{40}|[a-f0-9]{64})$')][string]$Commit,
    [switch]$VerTodos,
    [switch]$IncluirHoy,
    [switch]$Json,
    [datetimeoffset]$Instante = [datetimeoffset]::UtcNow
)
$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath $Proyecto).FullName
function Read-ApdGit {
    $out = & git -C $root @args
    if ($LASTEXITCODE -ne 0) { throw "Git no pudo consultar $root. No se ha confirmado el estado." }
    $out
}
if (!(Test-Path -LiteralPath (Join-Path $root '.git')) -or
    (Get-Item -LiteralPath (Read-ApdGit rev-parse --show-toplevel)).FullName -ne $root) {
    throw 'Indica la raíz exacta del proyecto Git.'
}
if ($Accion -ne 'Consultar' -and !$Commit) { throw 'Falta el hash completo del aviso.' }
if ((Read-ApdGit rev-parse --is-shallow-repository) -eq 'true') { throw 'Historial parcial. Comprueba el remoto antes de revisar pendientes.' }
try { $zone = [TimeZoneInfo]::FindSystemTimeZoneById('Europe/Madrid') }
catch { $zone = [TimeZoneInfo]::FindSystemTimeZoneById('Romance Standard Time') }
$today = [TimeZoneInfo]::ConvertTime($Instante,$zone).Date
$gitdir = Read-ApdGit rev-parse --path-format=absolute --git-common-dir
$store = Join-Path $gitdir 'apd-recordatorios'
$refs = @{}
foreach ($line in Read-ApdGit for-each-ref '--format=%(objectname) %(refname)' refs/heads refs/remotes/origin) {
    $sha,$ref = $line -split ' ',2
    $refs[$ref] = $sha
}
$base = 'refs/heads/main'
if ((Read-ApdGit remote) -contains 'origin' -or $refs['refs/remotes/origin/main']) {
    $base = 'refs/remotes/origin/main'
}
$main = $refs[$base]
if (!$main) { throw "Falta $base. Actualiza las referencias antes de continuar." }
$candidates = @{}
foreach ($ref in $refs.Keys) {
    if ($ref -notmatch '^refs/(?:heads|remotes/origin)/(dev-(\d{8})(?:-[\w.-]+)?)$') { continue }
    $branch,$stamp = $Matches[1],$Matches[2]
    $date = [datetime]::MinValue
    if (![datetime]::TryParseExact($stamp,'ddMMyyyy',[cultureinfo]::InvariantCulture,'None',[ref]$date) -or $date -gt $today -or ($date -eq $today -and !$IncluirHoy)) { continue }
    $sha = $refs[$ref]
    if ($candidates.ContainsKey($sha) -and $candidates[$sha].Rama.Length -le $branch.Length) { continue }
    $candidates[$sha] = @{Rama=$branch; Fecha=$date}
}
$items = @(
    foreach ($sha in $candidates.Keys) {
        if ($Commit -and $sha -ne $Commit) { continue }
        $info = $candidates[$sha]
        $range = "$main..$sha"
        $total = [int](Read-ApdGit rev-list --count $range)
        if (!$total) { continue }
        # Una rama integrada por squash puede dejar un árbol idéntico con otro hash.
        if ((Read-ApdGit rev-parse "$sha^{tree}") -eq (Read-ApdGit rev-parse "$main^{tree}")) { continue }
        $stateFile = Join-Path $store "$sha.json"
        $state = 'Preguntar'
        if (Test-Path -LiteralPath $stateFile) {
            $saved = Get-Content -LiteralPath $stateFile -Raw | ConvertFrom-Json
            if ($saved.Commit -ne $sha -or $saved.Estado -notin 'Preguntar','ConfirmarRepeticion','Silenciado') {
                throw 'Estado local de aviso inválido. Revisar antes de continuar.'
            }
            $state = $saved.Estado
        }
        if ($Accion -eq 'Consultar' -and $state -eq 'Silenciado' -and !$VerTodos) { continue }
        $name = Split-Path $root -Leaf
        $dateText = $info.Fecha.ToString('dd/MM/yyyy')
        $short = $sha.Substring(0,10)
        $titles = @(Read-ApdGit log '--format=%s' -n 3 $range)
        $summary = ($titles | ForEach-Object { if ($_.Length -gt 100) { $_.Substring(0,97)+'...' } else { $_ } }) -join ' · '
        if ($total -gt 3) { $summary += " (+$($total-3) más)" }
        $writeState = $false
        if ($Accion -in 'Repetir','Silenciar' -and $state -ne 'ConfirmarRepeticion') { throw 'Primero falta la respuesta a la pregunta de integración.' }
        switch ($Accion) {
            'NoIntegrar' { $state = 'ConfirmarRepeticion'; $writeState = $true }
            'Silenciar'  { $state = 'Silenciado'; $writeState = $true }
            'Repetir'    { $state = 'Preguntar'; $writeState = $true }
            'Reactivar'  { $state = 'Preguntar'; $writeState = $true }
            'Preparar'   { if ($state -ne 'Preguntar') { throw 'Resuelve primero la preferencia del aviso.' } }
        }
        if ($writeState) {
            if ((Test-Path -LiteralPath $store) -and (Get-Item -LiteralPath $store -Force).LinkType) { throw 'El directorio de avisos es un enlace.' }
            [void][IO.Directory]::CreateDirectory($store)
            $payload = @{Commit=$sha; Estado=$state; Actualizado=[datetimeoffset]::UtcNow.ToString('o')} | ConvertTo-Json
            $temp = Join-Path $store ([guid]::NewGuid().ToString('N')+'.tmp')
            [IO.File]::WriteAllText($temp,$payload)
            [IO.File]::Move($temp,$stateFile,$true)
            if ([IO.File]::ReadAllText($stateFile) -ne $payload) { throw 'No se pudo confirmar la preferencia.' }
        }
        $message = "Quedó pendiente una actualización de $name del $dateText ($($info.Rama), $short). Cambios: $summary. ¿Quieres integrarla en main si supera las comprobaciones? (Sí/No)"
        if ($state -eq 'ConfirmarRepeticion') { $message = "¿Quieres que vuelva a recordarte esta actualización de $name del $dateText ($short) cuando retomes el proyecto? (Sí/No)" }
        if ($state -eq 'Silenciado') { $message = "Aviso silenciado para $name ($short)." }
        if ($Accion -in 'Repetir','Reactivar') { $message = "Volveré a avisarte cuando retomes $name si el cambio $short sigue pendiente." }
        if ($Accion -eq 'Preparar') { $message = "Revisar $name ($short) y sus pruebas antes de integrar. No se ha modificado main." }
        [pscustomobject]@{Proyecto=$name; Fecha=$dateText; Rama=$info.Rama; Commit=$sha; Base=$base; BaseCommit=$main; Cambios=$summary; Estado=$state; Mensaje=$message}
    }
)
if ($Commit -and !$items.Count) { throw 'La versión ya no está pendiente o ha cambiado. Vuelve a comprobar el proyecto.' }
$items = @($items | Sort-Object @{Expression={[datetime]::ParseExact($_.Fecha,'dd/MM/yyyy',[cultureinfo]::InvariantCulture)}},Rama)
if ($Json) { ConvertTo-Json -InputObject $items -Depth 3 }
else { $items }
