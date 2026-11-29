# База данных StudHub

MySQL 8.0 в Docker. Схема создаётся **миграциями EF Core** — SQL-файлы руками не накатываем,
иначе миграции разойдутся с базой.

## Запуск

```bash
# из корня репозитория
docker compose -f db/docker-compose.yml up -d
```

| Параметр | Значение по умолчанию |
|---|---|
| Хост | `localhost` |
| Порт | `3306` |
| База | `studhub` |
| Пользователь | `studhub` |
| Пароль | `studhub` |
| root-пароль | `root` |

Значения меняются в `.env` (см. `.env.example`).

## Миграции

Схема уже описана миграцией `InitialCreate` — достаточно применить её:

```bash
dotnet tool restore          # dotnet-ef из .config/dotnet-tools.json
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
```

Новая миграция после изменения сущностей:

```bash
dotnet ef migrations add <Имя> --project src/StudHub.Data --startup-project src/StudHub.App
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
```

## Первый администратор

Регистрации в приложении нет, поэтому первого админа создаём сидом:

```bash
# Windows
Get-Content db/seed/01_admin.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub

# Linux / macOS
docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub < db/seed/01_admin.sql
```

Логин `admin`, пароль `admin12345`. После первого входа пароль нужно сменить.

## Резервная копия

```powershell
pwsh db/scripts/backup.ps1
```

Дампы кладутся в `db/backups/` и не коммитятся.

Восстановление:

```powershell
pwsh db/scripts/restore.ps1 -File db/backups/studhub-2026-11-29.sql
```

## Полезное

```bash
# зайти в консоль MySQL
docker exec -it studhub-mysql mysql -ustudhub -pstudhub studhub

# посмотреть таблицы
docker exec -it studhub-mysql mysql -ustudhub -pstudhub studhub -e "SHOW TABLES;"

# остановить
docker compose -f db/docker-compose.yml down

# остановить и удалить данные
docker compose -f db/docker-compose.yml down -v
```
