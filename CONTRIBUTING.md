# Как работаем

Репозиторий на троих. Ниже — договорённости, чтобы не мешать друг другу.

## Роли

| Разработчик | Зона | Папки |
|---|---|---|
| 1 | Клиент, UI, тема | `src/StudHub.App` |
| 2 | Домен и БД | `src/StudHub.Domain`, `src/StudHub.Data`, `db/` |
| 3 | Тесты, документация, UML | `tests/`, `docs/`, `uml/`, `design/` |

Роли — про ответственность, а не про запрет. Менять чужой код можно, но через Pull Request.

## Первый запуск

```bash
git clone https://github.com/TaynoDerny/StudHub.git
cd StudHub
cp db/.env.example db/.env
docker compose -f db/docker-compose.yml up -d
dotnet tool restore
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
Get-Content db/seed/01_admin.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
dotnet run --project src/StudHub.App
```

## Ветки

```
main              стабильная, напрямую не пушим
feature/<тема>    новая функциональность
fix/<тема>        исправление
docs/<тема>       документация
test/<тема>       тесты
```

Пример: `feature/project-card`, `fix/rating-hidden-reviews`.

```bash
git switch main
git pull
git switch -c feature/project-card
```

## Коммиты

Conventional Commits, по-русски:

```
feat: карточка проекта с рейтингом
fix: скрытый отзыв не влияет на средний балл
test: тесты AccountService
docs: схема БД в db/README.md
chore: обновлён .gitignore
```

Один коммит — одно смысловое изменение. Не смешивайте рефакторинг и новую фичу.

## Pull Request

1. Ветка обновлена от `main`.
2. `dotnet build` и `dotnet test` проходят локально.
3. В PR заполнен шаблон: что сделано, как проверить, скриншот для UI.
4. Нужен хотя бы один approve от другого разработчика.
5. Конфликты решает автор PR.

## Куда что класть

| Что добавляете | Куда |
|---|---|
| Новый экран | `src/StudHub.App/Views` + `ViewModels` |
| Правило расчёта, валидация | `src/StudHub.Domain/Services` |
| Новая таблица | `src/StudHub.Domain/Entities` + `src/StudHub.Data/Configurations` |
| Миграция | `dotnet ef migrations add <Имя>` (не руками) |
| SQL-скрипт для БД | `db/seed` или `db/scripts` |
| Тест | `tests/StudHub.Tests/<слой>` |

## Правила кода

- nullable reference types включены, `null!` — только в навигационных свойствах EF;
- асинхронные методы БД принимают `CancellationToken`;
- проверки прав — в сервисах, не только в UI;
- секреты и строки подключения — в `.env`, не в коде и не в git;
- стиль — по `.editorconfig`, форматирование `dotnet format`.

## Definition of Done

- [ ] сборка без ошибок;
- [ ] новые тесты на новую логику;
- [ ] все тесты зелёные;
- [ ] документация обновлена, если менялось поведение;
- [ ] PR проверен вторым разработчиком.
