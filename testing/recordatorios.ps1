#requires -Version 7.0
# Laboratorio sin red. Solo se crean repositorios locales desechables.
$ErrorActionPreference = 'Stop'
$detector = Join-Path (Split-Path $PSScriptRoot) 'Control/Pendientes.ps1'
$lab = Join-Path ([IO.Path]::GetTempPath()) ('APD-avisos-' + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($lab)
$repo = Join-Path $lab 'Ejemplo'
$script:count = 0
function Check-ApdCase($condition,[string]$label) {
    if (!$condition) { throw "Fallo en $label" }
    $script:count++
    "OK $label"
}
function Invoke-LabGit {
    $out = & git -C $repo @args
    if ($LASTEXITCODE) { throw "Error de Git en la prueba $args" }
    $out
}
function Read-LabNotices {
    & $detector -Proyecto $repo -Instante '2026-12-19T00:00:00+01:00' @args
}
function Add-LabCommit([string]$label) {
    [IO.File]::WriteAllText((Join-Path $repo 'texto.txt'),$label)
    Invoke-LabGit add -- texto.txt
    Invoke-LabGit commit -qm $label
    Invoke-LabGit rev-parse HEAD
}
[void][IO.Directory]::CreateDirectory($repo)
Invoke-LabGit init -q -b main
Invoke-LabGit config user.email ensayo@example.invalid
Invoke-LabGit config user.name Laboratorio
$base = Add-LabCommit 'Inicio'
Invoke-LabGit switch -qc dev-18122026
$c1 = Add-LabCommit 'Corregir descuentos'
Invoke-LabGit branch dev-18122026-gpt
$before = '2026-12-18T22:59:59Z'
Check-ApdCase (@(& $detector -Proyecto $repo -Instante $before).Count -eq 0) 'Antes de medianoche todavía es el mismo día'
$active = @(& $detector -Proyecto $repo -Instante $before -IncluirHoy)
Check-ApdCase ($active.Count -eq 1 -and $active[0].Commit -eq $c1) 'Activación o reanudación en el mismo día'
$pending = @(Read-LabNotices)
Check-ApdCase ($pending.Count -eq 1 -and $pending[0].Fecha -eq '18/12/2026' -and $pending[0].Rama -eq 'dev-18122026') 'Medianoche de Madrid y deduplicación'
Check-ApdCase ($pending[0].Mensaje -match 'Ejemplo.*18/12/2026.*Corregir descuentos.*main') 'Proyecto, fecha, cambios y destino'
Check-ApdCase ((Read-LabNotices -Commit $c1 -Accion Preparar).Mensaje -match 'Revisar') 'Sí solicita las comprobaciones'
$second = Read-LabNotices -Commit $c1 -Accion NoIntegrar
Check-ApdCase ($second.Estado -eq 'ConfirmarRepeticion' -and $second.Mensaje -match 'recordarte') 'No abre la segunda pregunta'
Check-ApdCase ((Read-LabNotices).Estado -eq 'ConfirmarRepeticion') 'Reanudar la pregunta interrumpida'
$null = Read-LabNotices -Commit $c1 -Accion Repetir
Check-ApdCase ((Read-LabNotices).Estado -eq 'Preguntar') 'No y después sí vuelve a preguntar'
$null = Read-LabNotices -Commit $c1 -Accion NoIntegrar
$null = Read-LabNotices -Commit $c1 -Accion Silenciar
Check-ApdCase (@(Read-LabNotices).Count -eq 0 -and (Read-LabNotices -VerTodos).Estado -eq 'Silenciado') 'Dos negativas silencian el cambio'
$null = Read-LabNotices -Commit $c1 -Accion Reactivar
Check-ApdCase ((Read-LabNotices).Estado -eq 'Preguntar') 'Reactivación explícita'
$null = Read-LabNotices -Commit $c1 -Accion NoIntegrar
$null = Read-LabNotices -Commit $c1 -Accion Silenciar
Check-ApdCase ((Invoke-LabGit rev-parse main) -eq $base -and !(Invoke-LabGit status --porcelain)) 'Sin cambios en main ni en el árbol de trabajo'
$c2 = Add-LabCommit 'Mejorar el redondeo'
Check-ApdCase (@(Read-LabNotices).Count -eq 1 -and (Read-LabNotices).Commit -eq $c2) 'Nuevo commit vuelve a avisar'
Invoke-LabGit branch -f dev-18122026-gpt $c2
$rejected = $false
try { $null = Read-LabNotices -Commit $c1 -Accion Preparar } catch { $rejected = $_.Exception.Message -like 'La versión*' }
Check-ApdCase $rejected 'No reutiliza una decisión obsoleta'
Invoke-LabGit switch -q main
Invoke-LabGit merge --ff-only -q dev-18122026
Check-ApdCase (@(Read-LabNotices -VerTodos).Count -eq 0) 'Tras integrar ya no se ofrece el cambio'
Invoke-LabGit switch -qc dev-01072026
$summer = Add-LabCommit 'Horario de verano'
Check-ApdCase (@(& $detector -Proyecto $repo -Instante '2026-07-01T22:00:00Z').Count -eq 1) 'Medianoche de verano en Madrid'
$wrongRoot = $false
try { $null = & $detector -Proyecto $lab } catch { $wrongRoot = $_.Exception.Message -like 'Indica la raíz*' }
Check-ApdCase $wrongRoot 'No toma el repositorio de una carpeta superior'
"TOTAL $script:count comprobaciones correctas"
