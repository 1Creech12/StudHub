# Полная подготовка базы StudHub: контейнер, миграции, первый администратор и демо-данные.
# Запуск из корня репозитория:
#   powershell -ExecutionPolicy Bypass -File db\scripts\setup.ps1
# Повторный запуск безопасен: миграции идемпотентны, сид проверяет наличие админа,
# демо-данные применяются только к пустой витрине.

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
docker info --format "{{.ServerVersion}}" 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "Docker не запущен. Откройте Docker Desktop и дождитесь статуса Engine running."
}

Write-Step "Файл окружения"
if (-not (Test-Path "db\.env")) {
    Copy-Item "db\.env.example" "db\.env"
    Write-Host "Создан db\.env из db\.env.example"
} else {
    Write-Host "db\.env уже существует"
}

Write-Step "Запуск MySQL 8.0"
docker compose -f db\docker-compose.yml up -d
if ($LASTEXITCODE -ne 0) {
    throw "Не удалось запустить контейнер. Проверьте: docker compose -f db\docker-compose.yml up -d"
}

Write-Step "Ожидание готовности MySQL"
$health = ""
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
if ($LASTEXITCODE -ne 0) {
    throw "dotnet tool restore завершился с ошибкой."
}

Write-Step "Миграции EF Core"
dotnet ef database update --project src\StudHub.Data --startup-project src\StudHub.App
if ($LASTEXITCODE -ne 0) {
    throw "Миграции не применились."
}

Write-Step "ФИО в users и необязательный app_type"
cmd /c "docker exec -i studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub -pstudhub studhub < db\migrations\20261207_user_fio_optional_app_type.sql"
if ($LASTEXITCODE -ne 0) {
    throw "Не удалось применить db\migrations\20261207_user_fio_optional_app_type.sql"
}

if (-not $SkipSeed) {
    Write-Step "Первый администратор"

    # Перенаправление делает cmd, поэтому UTF-8 из файла доходит до mysql без искажений.
    cmd /c "docker exec -i studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub -pstudhub studhub < db\seed\01_admin.sql"
    if ($LASTEXITCODE -ne 0) {
        throw "Не удалось применить db\seed\01_admin.sql"
    }

    Write-Host "Логин: admin    Пароль: admin12345"

    Write-Step "Демо-данные"

    # Сид использует фиксированные id и ссылается на admin (id = 1),
    # поэтому применяем его только к пустой витрине.
    # MYSQL_PWD вместо -p: без предупреждения в stderr, которое при
    # $ErrorActionPreference = "Stop" обрывает скрипт.
    $adminId = (docker exec -e MYSQL_PWD=studhub studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub studhub -N -B -e "SELECT id FROM users WHERE login = 'admin';" | Out-String).Trim()
    $userCount = (docker exec -e MYSQL_PWD=studhub studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub studhub -N -B -e "SELECT COUNT(*) FROM users;" | Out-String).Trim()
    $projectCount = (docker exec -e MYSQL_PWD=studhub studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub studhub -N -B -e "SELECT COUNT(*) FROM projects;" | Out-String).Trim()

    if ($adminId -ne "1") {
        Write-Host "  Пропуск: admin имеет id=$adminId, а сид рассчитан на id=1."
        Write-Host "  Примените db\seed\02_demo_data.sql вручную, если это ожидаемо."
    } elseif ($userCount -ne "1" -or $projectCount -ne "0") {
        Write-Host "  Пропуск: в базе уже есть данные (пользователей: $userCount, проектов: $projectCount)."
        Write-Host "  Сид не применяется, чтобы не перезаписать существующие записи."
    } else {
        cmd /c "docker exec -i studhub-mysql mysql --default-character-set=utf8mb4 -ustudhub -pstudhub studhub < db\seed\02_demo_data.sql"
        if ($LASTEXITCODE -ne 0) {
            throw "Не удалось применить db\seed\02_demo_data.sql"
        }

        Write-Host "Загружено: 35 проектов, 33 тега, 70 ссылок, 65 отзывов и 45 комментариев."
        Write-Host "  ivan_petrov / password    (Teacher)"
        Write-Host "  maria_s     / password    (Teacher)"
        Write-Host "  student1    / password    (Student)"
    }
}

Write-Step "Готово"
Write-Host "База studhub доступна на localhost:3306"
Write-Host "Запуск приложения: dotnet run --project src\StudHub.App"
