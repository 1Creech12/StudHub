# Восстановление базы из дампа.
# Запуск из корня репозитория: pwsh db/scripts/restore.ps1 -File db/backups/studhub-2026-11-29.sql

param(
    [Parameter(Mandatory = $true)]
    [string]$File,

    [string]$Container = "studhub-mysql",
    [string]$Database = "studhub",
    [string]$User = "studhub",
    [string]$Password = "studhub"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $File)) {
    throw "Файл не найден: $File"
}

Get-Content $File -Raw | docker exec -i $Container mysql -u $User -p$Password $Database

if ($LASTEXITCODE -ne 0) {
    throw "Восстановление завершилось с ошибкой"
}

Write-Host "База $Database восстановлена из $File"
