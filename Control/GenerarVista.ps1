#requires -Version 7.0
# Genera solo la vista local a partir de los Markdown de confianza de esta edicion.
[CmdletBinding(SupportsShouldProcess)]
param()
$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath $PSScriptRoot).Parent.FullName
$output = Join-Path $root 'ABRIR.html'
$meta = Get-Content -LiteralPath (Join-Path $root 'VERSION.json') -Raw | ConvertFrom-Json
$v = $meta.version
if ($v -notmatch '^\d+\.\d+\.\d+([-+][\w.-]+)?$') { throw 'Revisar version' }
$date = [datetime]::ParseExact($meta.modificacion_edicion, 'yyyy-MM-dd', $null).ToString('dd/MM/yyyy')
$apd = "Sistema APD/$v"
$tpl = 'Reglas de IA/Plantillas'
# La primera frase de los créditos del historial se usa también en la portada.
$history = [IO.File]::ReadAllText((Join-Path $root 'HISTORIAL.md'))
$creditText = [regex]::Match($history, '(?m)^## Créditos del proyecto\r?\n\r?\n([^\r\n]+)').Groups[1].Value
if (!$creditText) { throw 'Faltan los créditos del proyecto en HISTORIAL.md' }
$creditHtml = (ConvertFrom-Markdown -InputObject $creditText).Html.Trim()
$sections = [ordered]@{
  'Guía' = [ordered]@{'INICIO.md'='Cómo empezar'; 'HISTORIAL.md'='Historial maestro'}
  'Sistema APD' = [ordered]@{
    "$apd/APD.md"='Núcleo y permisos'; "$apd/CONTEXTO.md"='Contexto y pruebas'
    "$apd/APRENDIZAJE.md"='Aprendizaje'; "$apd/TRABAJO.md"='Trabajo y revisión'
    'Sistema APD/HISTORIAL.md'='Historial de APD'
  }
  'Reglas de IA' = [ordered]@{
    'Reglas de IA/REGLAS-IA.md'='Procedimiento'; 'Reglas de IA/RECORDATORIOS.md'='Recordatorios'; "$tpl/PROYECTO.md"='Ficha de proyecto'
    "$tpl/TAREA.md"='Tarea'; "$tpl/CONTINUIDAD.md"='Continuidad'; "$tpl/CIERRE.md"='Cierre'
    "$tpl/ASISTENTES.md"='Asistentes'; 'Reglas de IA/HISTORIAL.md'='Historial de reglas'
  }
  'Control y pruebas' = [ordered]@{
    'Control/REVISION.md'='Auditoría'; 'Control/CASOS.md'='Casos de prueba'
    'Control/CONSERVACION.md'='Copias y recuperación'; 'testing/README.md'='Guía de evaluación'
  }
}
$ids = @{}
$nav = foreach ($group in $sections.GetEnumerator()) {
    "<div><b>$($group.Key)</b>"
    foreach ($entry in $group.Value.GetEnumerator()) {
        $id = 'doc-' + ($ids.Count + 1)
        $ids[$entry.Key] = $id
        '<a href="#{0}">{1}</a>' -f $id,$entry.Value
    }
    '</div>'
}
$articles = foreach ($group in $sections.GetEnumerator()) {
    foreach ($entry in $group.Value.GetEnumerator()) {
        $file = Get-Item -LiteralPath (Join-Path $root $entry.Key)
        $html = (ConvertFrom-Markdown -LiteralPath $file.FullName).Html -replace ' id="[^"]+"',''
        $html = $html -replace 'href="([^"]+)"', {
            $href = $_.Groups[1].Value
            if ($href -match '^https://') { return $_.Value }
            $target = [IO.Path]::GetFullPath([uri]::UnescapeDataString($href), $file.DirectoryName)
            $relative = [IO.Path]::GetRelativePath($root, $target).Replace('\','/')
            if ($relative.StartsWith('..') -or [IO.Path]::IsPathRooted($relative)) { throw "Enlace fuera de la carpeta: $relative" }
            if ($ids.ContainsKey($relative)) { return 'href="#{0}"' -f $ids[$relative] }
            if ($relative -eq 'ABRIR.html') { return 'href="#portada"' }
            $url = ($relative.Split('/') | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
            'href="{0}"' -f $url
        }
        $html = $html.Replace('<table>','<div class="scroll"><table>').Replace('</table>','</table></div>')
        $original = $entry.Key.Replace(' ','%20')
        '<article id="{0}"><header><span>{1}</span><a href="{2}">Ver Markdown</a></header>{3}<a class="back" href="#portada">↑ Volver al mapa</a></article>' -f $ids[$entry.Key],$group.Key,$original,$html
    }
}
$page = @"
<!doctype html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; base-uri 'none'; form-action 'none'">
<meta name="referrer" content="no-referrer">
<title>APD - Framework · $v</title>
<style>
*{box-sizing:border-box}html{scroll-padding-top:20px}body{margin:0;color:#1b303a;background:#f6f5f0;font:16px/1.6 "Segoe UI",sans-serif}
main{width:min(1200px,94%);margin:34px auto;display:grid;grid-template-columns:215px minmax(0,1fr);gap:44px}
nav{position:sticky;top:24px;align-self:start;max-height:calc(100vh - 48px);overflow:auto;font-size:14px}
nav b,header span,.eyebrow{display:block;text-transform:uppercase;letter-spacing:.13em;font-weight:700;font-size:11px;color:#37625e}
nav div{margin-top:20px}nav a{display:block;color:#264449;text-decoration:none;padding:3px 4px}nav a:hover,nav a:focus-visible{background:#e0eae4}
a{color:#006959;text-underline-offset:.2em}a:focus-visible{outline:3px solid #d88a39;outline-offset:2px}
.logo{font-size:23px;font-weight:800;letter-spacing:-.05em;color:#103d3b}#portada{background:#0e3536;color:#f6f5eb;border-radius:16px;padding:clamp(22px,4vw,48px)}
#portada .eyebrow{color:#a7e8ca}#portada h1{font:500 clamp(32px,4vw,52px)/1.07 Georgia,serif;letter-spacing:-.035em;margin:19px 0}
#portada p{max-width:60ch;color:#dbebe4}#portada a{color:inherit}.tree{display:grid;grid-template-columns:repeat(2,1fr);gap:16px;position:relative;padding-top:32px}
.tree:before{content:"";position:absolute;top:16px;left:25%;width:50%;height:15px;border:1px solid #76a29b;border-bottom:0}
.tree:after{content:"";position:absolute;top:0;left:50%;height:16px;border-left:1px solid #76a29b}
.tree a{padding:18px;border:1px solid #598985;border-radius:10px;text-decoration:none;background:#194749}
.tree a:hover{background:#275c5b}.tree strong{display:block;font-size:21px;color:#f9d99d}.tree span{font-size:14px;display:block;margin-top:6px;color:#ecf5f0}
.quick{display:flex;gap:12px 24px;flex-wrap:wrap;font-size:14px;margin-top:24px}
#creditos{border-top:1px solid #47736f;margin-top:24px;padding-top:18px}
#portada #creditos p{font-size:15px;margin:6px 0 0;max-width:76ch;text-wrap:pretty}
#creditos strong{color:#f9d99d;white-space:nowrap}
article{background:white;border:1px solid #dfdfd7;border-radius:14px;margin-top:24px;padding:clamp(18px,3vw,40px);overflow-wrap:anywhere}
article:target{border-color:#5a9a8d}header{display:flex;align-items:center;justify-content:space-between;font-size:13px;border-bottom:1px solid #e8e8e2;padding-bottom:14px}
h1,h2{line-height:1.2;letter-spacing:-.025em}h1{font-size:clamp(25px,3vw,34px)}h2{font-size:21px;margin:1.6em 0 .65em}
li+li{margin-top:.55em}code,pre{font:14px/1.6 Consolas,monospace;background:#eff4f1}pre{padding:16px;overflow:auto}blockquote{margin:1em 0;background:#eff6f1;border-left:4px solid #267461;padding:6px 20px}
.scroll{overflow-x:auto;margin:18px 0}table{border-collapse:collapse;font-size:14px;width:100%;overflow-wrap:normal}
th,td{text-align:left;padding:10px 12px;border-bottom:1px solid #e2e8e4;vertical-align:top;min-width:85px}th{background:#eaf1ec}tbody tr:nth-child(even){background:#fafbf9}
.back{display:inline-block;font-size:13px;margin-top:15px}
.smallnav{display:none}
@media(max-width:850px){main{display:block;margin:14px auto}nav{display:grid;grid-template-columns:1fr 1fr;position:static;max-height:none;gap:12px;margin:16px 0}nav div{margin:0}main{display:flex;flex-direction:column;gap:0}nav{order:2}section{min-width:0}nav:before{content:"Índice";grid-column:span 2;font-size:20px;font-weight:bold}.logo{display:none}.smallnav{display:inline}#portada{overflow-wrap:anywhere}}
@media(max-width:510px){.tree{grid-template-columns:1fr;gap:10px;padding-top:4px}.tree:after,.tree:before{display:none}.tree a{padding:12px}}
@media print{body{background:white}main{display:block;width:100%}nav,.back,header a{display:none}article{break-before:page;border:0;padding:0}.scroll,pre{overflow:visible;white-space:normal}table{font-size:10px}th,td{min-width:0;padding:4px}tr,h2{break-inside:avoid}#portada,#portada *{color:#123!important;background:white!important}}
</style></head>
<body><main><nav id="indice" aria-label="Índice de la edición"><a class="logo" href="#portada">APD / 04</a>$($nav -join '')</nav>
<section><div id="portada"><span class="eyebrow">Ramón · Edición candidata $v · $date</span>
<h1>APD - Framework</h1>
<p>Escribe <strong>Reglas IA</strong>, <strong>Sistema APD 3.0</strong> para aprender o <strong>Sistema APD 3.1</strong> para trabajar. Si nombras las dos versiones juntas, el modo se adapta a la tarea.</p>
<div class="tree">
<a href="#$($ids['Reglas de IA/REGLAS-IA.md'])"><strong>Reglas de IA ↗</strong><span>Preparar un proyecto, repartir tareas, comprobar cambios y cerrar la jornada.</span></a>
<a href="#$($ids["$apd/APD.md"])"><strong>Sistema APD ↗</strong><span>Elegir entre aprender, trabajar o revisar. Definir qué información necesita la IA.</span></a>
</div>
<div class="quick"><a class="smallnav" href="#indice">Índice completo</a><a href="#$($ids["$apd/CONTEXTO.md"])">Preguntas y pruebas</a><a href="#$($ids['HISTORIAL.md'])">Historial maestro</a><a href="#$($ids['Control/CASOS.md'])">Evaluación</a><a href="#$($ids['testing/README.md'])">Repetir pruebas</a></div>
<div id="creditos"><span class="eyebrow">Créditos del proyecto</span>$creditHtml</div>
</div>$($articles -join [char]10)</section></main></body></html>
"@
if ($PSCmdlet.ShouldProcess($output,'Generar vista de lectura')) {
    [IO.File]::WriteAllText($output,$page,[Text.UTF8Encoding]::new($false))
    "ABRIR.html | $($ids.Count) documentos"
}
