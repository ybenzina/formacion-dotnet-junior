<#
.SYNOPSIS
    Publica en Discord el anuncio de una semana del curso a partir de su README.

.DESCRIPTION
    Lee curso/SemanaN/README.md (titulo, "## Objetivos" y la tabla de "## Ejercicios")
    y envia un mensaje con un embed al webhook de la variable de entorno
    DISCORD_WEBHOOK_URL. La fuente de verdad es el README: el script no inventa texto,
    solo anade la nota opcional de quien lo lanza.

    Compatible con Windows PowerShell 5.1 y PowerShell 7. Fichero en ASCII a proposito:
    los textos con tilde se construyen con [char].

.EXAMPLE
    ./.github/scripts/Send-WeekAnnouncement.ps1 -Week 2 -DryRun
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateRange(1, 6)]
    [int]$Week,

    [string]$Note = '',

    [switch]$MentionEveryone,

    [switch]$DryRun,

    [string]$RepoUrl = 'https://github.com/ybenzina/formacion-dotnet-junior',

    [string]$Ref = 'main',

    [string]$Root = '.'
)

$ErrorActionPreference = 'Stop'

$o = [char]0x00F3  # o con tilde

$relativeReadme = "curso/Semana$Week/README.md"
$readmePath = Join-Path $Root $relativeReadme
if (-not (Test-Path $readmePath)) {
    Write-Output "::error::No existe $relativeReadme"
    exit 1
}

$blobBase = "$RepoUrl/blob/$Ref"
$weekBase = "$blobBase/curso/Semana$Week"
$lines = (Get-Content -Path $readmePath -Encoding UTF8) | ForEach-Object { $_.TrimEnd("`r") }

# Convierte los enlaces relativos de Markdown en absolutos (relativos a la carpeta de la semana).
function ConvertTo-AbsoluteLinks([string]$text) {
    return [regex]::Replace($text, '\]\((?!https?://)([^)\s]+)\)', { param($m) "]($weekBase/$($m.Groups[1].Value))" })
}

# Devuelve las lineas de una seccion "## Nombre" hasta la siguiente "## ".
function Get-Section([string]$heading) {
    $inside = $false
    $result = @()
    foreach ($line in $lines) {
        if ($line -match '^##\s') {
            if ($inside) { break }
            if ($line -match "^##\s+$heading") { $inside = $true }
            continue
        }
        if ($inside) { $result += $line }
    }
    return $result
}

$titleLine = $lines | Where-Object { $_ -match '^#\s+\S' } | Select-Object -First 1
if (-not $titleLine) {
    Write-Output "::error::$relativeReadme no tiene un titulo '# ...'"
    exit 1
}
$title = ($titleLine -replace '^#\s+', '').Trim()

$objectives = Get-Section 'Objetivos' | Where-Object { $_.Trim() -ne '' } | ForEach-Object { ConvertTo-AbsoluteLinks $_.Trim() }

$exercises = @()
foreach ($row in (Get-Section 'Ejercicios')) {
    $m = [regex]::Match($row, '^\|\s*\[([^\]]+)\]\(([^)]+)\)\s*\|')
    if ($m.Success) {
        $item = "- [$($m.Groups[1].Value)]($weekBase/$($m.Groups[2].Value))"
        if ($row -match '\|\s*Opcional') { $item += ' (opcional)' }
        $exercises += $item
    }
}

if ($objectives.Count -eq 0 -and $exercises.Count -eq 0) {
    Write-Output "::error::$relativeReadme no tiene secciones '## Objetivos' ni '## Ejercicios' con contenido"
    exit 1
}

$parts = @()
if ($objectives.Count -gt 0) { $parts += "**Objetivos**`n" + ($objectives -join "`n") }
if ($exercises.Count -gt 0) { $parts += "**Ejercicios**`n" + ($exercises -join "`n") }
$parts += "C${o}mo se trabaja en el curso: [curso/README.md]($blobBase/curso/README.md)"
$description = $parts -join "`n`n"
if ($description.Length -gt 4000) { $description = $description.Substring(0, 3990) + "`n..." }

$content = $Note.Trim()
if ($MentionEveryone) { $content = ("@everyone " + $content).Trim() }
if ($content.Length -gt 1900) { $content = $content.Substring(0, 1900) }

$mentions = @()
if ($MentionEveryone) { $mentions = @('everyone') }

$payload = [ordered]@{
    content          = $content
    allowed_mentions = @{ parse = $mentions }
    embeds           = @(
        [ordered]@{
            title       = $title
            url         = "$blobBase/$relativeReadme"
            description = $description
            color       = 5814783
        }
    )
}
$json = $payload | ConvertTo-Json -Depth 6

if ($env:GITHUB_STEP_SUMMARY) {
    $summary = @("### Anuncio de la semana $Week", '', '```json', $json, '```')
    if ($DryRun) { $summary += '', 'Modo prueba: no se ha enviado nada a Discord.' }
    $summary | Out-File -FilePath $env:GITHUB_STEP_SUMMARY -Append -Encoding utf8
}

if ($DryRun) {
    Write-Output $json
    Write-Output 'Modo prueba: no se ha enviado nada a Discord.'
    exit 0
}

if (-not $env:DISCORD_WEBHOOK_URL) {
    $secretName = $env:DISCORD_SECRET_NAME
    if (-not $secretName) { $secretName = "DISCORD_WEBHOOK_ANUNCIOS_<CANAL>" }
    Write-Output "::error::Falta DISCORD_WEBHOOK_URL: el secreto $secretName no existe o no tiene valor"
    exit 1
}

$body = [System.Text.Encoding]::UTF8.GetBytes($json)
Invoke-RestMethod -Method Post -Uri $env:DISCORD_WEBHOOK_URL -ContentType 'application/json; charset=utf-8' -Body $body | Out-Null
Write-Output "Anuncio de la semana $Week enviado a Discord."
