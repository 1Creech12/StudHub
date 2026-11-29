# Полная подготовка базы StudHub: контейнер, миграции, первый администратор.
# Запуск из корня репозитория: pwsh db/scripts/setup.ps1
# Повторный запуск безопасен: миграции идемпотентны, сид проверяет наличие админа.

param(
    [switch]$SkipSeed
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
Set-Location $repoRoot

function Write-Step([string]$text) {
    Write-Host ""
    Write-Host "==> $text" -ForegroundColor Cyan
}

Write-Step "Проверка Docker"
try {
    docker info --format "{{.ServerVersion}}" | Out-Null
} catch {
    throw "Docker не запущен. Откройте Docker Desktop и дождитесь статуса Engine running."
}

Write-Step "Файл окружения"
if (-not (Test-Path "db/.env")) {
    Copy-Item "db/.env.example" "db/.env"
    Write-Host "Создан db/.env из db/.env.example"
} else {
    Write-Host "db/.env уже существует"
}

Write-Step "Запуск MySQL 8.0"
docker compose -f db/docker-compose.yml up -d

Write-Step "Ожидание готовности MySQL"
$deadline = (Get-Date).AddMinutes(3)
do {
    Start-Sleep -Seconds 3
    $health = docker inspect --format "{{.State.Health.Status}}" studhub-mysql 2>$null
    Write-Host "  статус: $health"
} while ($health -ne "healthy" -and (Get-Date) -lt $deadline)

if ($health -ne "healthy") {
    throw "MySQL не стал healthy за 3 минуты. Смотрите: docker logs studhub-mysql"
}

Write-Step "Инструменты .NET"
dotnet tool restore

Write-Step "Миграции EF Core"
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App

if (-not $SkipSeed) {
    Write-Step "Первый администратор"
    $sql = Get-Content "db/seed/01_admin.sql" -Raw -Encoding UTF8
    $sql | docker exec -i studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub -pstudhub studhub
    Write-Host "Логин: admin    Пароль: admin12345"
}

Write-Step "Готово"
Write-Host "База studhub доступна на localhost:3306"
Write-Host "Запуск приложения: dotnet run --project src/StudHub.App"
