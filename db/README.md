# База данных StudHub

MySQL 8.0 в Docker. Схема создаётся **миграциями EF Core** — SQL-файлы руками не накатываем,
иначе миграции разойдутся с базой.

## Быстрый старт

Из корня репозитория:

```powershell
powershell -ExecutionPolicy Bypass -File db\scripts\setup.ps1
```

Скрипт поднимает контейнер, ждёт готовности MySQL, применяет миграции, создаёт первого админа
и загружает демо-данные, если витрина пустая. Повторный запуск безопасен.

> Если установлен PowerShell 7, команду можно сократить до `pwsh db/scripts/setup.ps1`.
> В обычном Windows PowerShell 5.1 используйте вариант с `-ExecutionPolicy Bypass`.

## Запуск вручную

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

Значения меняются в `db/.env` (см. `db/.env.example`).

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

## Демо-данные

`setup.ps1` загружает `db/seed/02_demo_data.sql` автоматически, но только если витрина пустая:
в базе есть один пользователь (`admin` с id = 1) и нет проектов. На существующей базе с данными
шаг пропускается, чтобы не перезаписать записи с теми же id.

Сид добавляет 35 проектов, 33 тега, 70 ссылок, 65 отзывов и 45 комментариев, а также демо-пользователей:

| Логин | Пароль | Роль |
|---|---|---|
| `ivan_petrov` | `password` | Teacher |
| `maria_s` | `password` | Teacher |
| `student1` | `password` | Student |

Применить вручную (например, к уже существующей базе):

```bash
# Windows
Get-Content db/seed/02_demo_data.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub

# Linux / macOS
docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub < db/seed/02_demo_data.sql
```

Скрипт идемпотентен, но использует фиксированные id (`users` 2–4, `projects` 1–35)
и `ON DUPLICATE KEY UPDATE`, поэтому повторный запуск обновит эти строки.

Если база уже заполнена и `setup.ps1` пропустил сид, обновите существующие демо-данные отдельным скриптом:

```bash
# Windows
Get-Content db/seed/03_update_demo.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub

# Linux / macOS
docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub < db/seed/03_update_demo.sql
```

`03_update_demo.sql` идемпотентен: обновляет описания и тексты по id, добавляет ссылки,
третий проект `student1` и два активных проекта без отзывов.

## Резервная копия

```powershell
powershell -ExecutionPolicy Bypass -File db\scripts\backup.ps1
```

Дампы кладутся в `db/backups/` и не коммитятся.

Восстановление:

```powershell
powershell -ExecutionPolicy Bypass -File db\scripts\restore.ps1 -File db\backups\studhub-2026-11-29.sql
```

## Что ещё лежит в папке

| Файл | Назначение |
|---|---|
| `docker-compose.yml` | MySQL 8.0, healthcheck, volume |
| `schema.sql` | DDL, сгенерированный из миграций — для чтения и показа преподавателю |
| `seed/01_admin.sql` | первый администратор |
| `seed/02_demo_data.sql` | демо-витрина: пользователи, проекты, теги, отзывы, комментарии |
| seed/03_update_demo.sql | обновление демо-данных существующей базы |
| `migrations/20261207_user_fio_optional_app_type.sql` | ФИО в `users` отдельными колонками и необязательный `app_type` |
| `scripts/setup.ps1` | всё сразу: контейнер + миграции + сиды |
| `scripts/backup.ps1` | дамп `mysqldump` в `backups/` |
| `scripts/restore.ps1` | восстановление из дампа |
| `sqlserver/schema.sql` | та же схема на T-SQL для SQL Server — только ради ER-диаграммы в SSMS |

`schema.sql` не выполняется вручную: источник истины — миграции. Патч
`migrations/20261207_user_fio_optional_app_type.sql` применяется в `setup.ps1` после миграций
и до сидов. Для уже существующей базы его можно выполнить вручную:

```bash
# Windows
Get-Content db/migrations/20261207_user_fio_optional_app_type.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub

# Linux / macOS
docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub < db/migrations/20261207_user_fio_optional_app_type.sql
```

Обновить `schema.sql` из миграций:

```bash
dotnet ef migrations script --project src/StudHub.Data --startup-project src/StudHub.App --output db/schema.sql --idempotent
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

## ER-диаграмма в SQL Server Management Studio

Приложение работает на MySQL, но диаграмму для отчёта удобнее рисовать в SSMS.

1. Открыть `db/sqlserver/schema.sql` в SSMS, подключиться к локальному серверу, нажать **Execute**.
   Скрипт сам создаст базу `StudHub` и все таблицы со связями.
2. В обозревателе объектов: `StudHub` → **Database Diagrams** → **New Database Diagram**.
3. В окне добавления выбрать все таблицы (`Ctrl+A`) → **Add**.

SSMS сам расставит таблицы и нарисует связи по внешним ключам. Диаграмму можно сохранить
и скопировать в отчёт как изображение.
