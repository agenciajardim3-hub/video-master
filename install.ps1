# Video Master Installer for Windows (Antigravity)
$ErrorActionPreference = "Stop"

$TargetDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\video-master"
$SourceDir = $PSScriptRoot

if (-not (Test-Path (Split-Path $TargetDir))) {
    New-Item -ItemType Directory -Path (Split-Path $TargetDir) -Force | Out-Null
}

if (Test-Path $TargetDir) {
    Write-Host "Atualizando instalacao existente em $TargetDir..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force $TargetDir
}

Copy-Item -Recurse -Force $SourceDir $TargetDir
Write-Host "Video Master instalado com sucesso em: $TargetDir" -ForegroundColor Green
Write-Host "Abra o Antigravity e peca qualquer tarefa de video ou audio!" -ForegroundColor Cyan
