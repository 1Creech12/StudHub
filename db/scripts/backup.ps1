# Дамп базы перед демонстрацией (раздел 7 ТЗ).
# Запуск из корня репозитория: pwsh db/scripts/backup.ps1

param(
    [string]$Container = "studhub-mysql",
    [string]$Database = "studhub",
    [string]$User = "studhub",
    [string]$Password = "studhub",
    [string]$OutputDirectory = "db/backups"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $OutputDirectory)) {
    New-Item -ItemType Directory -Path $OutputDirectory | Out-Null
}

$stamp = Get-Date -Format "yyyy-MM-dd-HHmm"
$fileName = "studhub-$stamp.sql"
$target = Join-Path $OutputDirectory $fileName

docker exec $Container mysqldump --single-transaction --routines --triggers `
    -u $User -p$Password $Database | Out-File -FilePath $target -Encoding utf8

if ($LASTEXITCODE -ne 0) {
    throw "mysqldump завершился с ошибкой"
}

Write-Host "Дамп сохранён: $target"
