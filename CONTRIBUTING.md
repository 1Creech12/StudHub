# Как работаем

Репозиторий на троих. Ниже — договорённости, чтобы не мешать друг другу.

## Роли

| Разработчик | Зона | Папки |
|---|---|---|
| Александр (`@1Creech12`) | Клиент, UI, тема | `src/StudHub.App`, `design/` |
| Кирилл (`@TaynoDerny`) | Домен, данные, БД | `src/StudHub.Domain`, `src/StudHub.Data`, `db/` |
| Владимир (`@VolodyPRO2008`) | Тесты, документация, UML | `tests/`, `docs/`, `uml/` |

Роли — про ответственность, а не про запрет. Менять чужой код можно, но через Pull Request.

## Первый запуск

```bash
git clone https://github.com/1Creech12/StudHub.git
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
main                  стабильная, напрямую не пушим
dev/1creech12         личная ветка Александра
dev/taynoderny        личная ветка Кирилла
dev/volodypro2008     личная ветка Владимира
feature/<тема>        отдельная задача, если нужна изоляция
fix/<тема>            исправление
```

Три личные ветки уже созданы в репозитории — по одной на человека. В них удобно пушить
незаконченную работу: `main` остаётся рабочей, а прогресс виден всем.

**Ежедневный цикл:**

```bash
git switch dev/taynoderny     # своя ветка
git pull                      # забрать свои же изменения с другой машины
# ... работа ...
git add -A
git commit -m "feat: карточка проекта"
git push
```

**Как попасть в `main`:** Pull Request из своей ветки в `main`, зелёный CI, ревью второго
участника, merge. Напрямую в `main` не пушим — это правило, а не технический запрет.

**Если `main` ушёл вперёд**, свою ветку обновляем так:

```bash
git switch dev/taynoderny
git merge main
git push
```

Для одной крупной задачи можно ответвиться от личной ветки:

```bash
git switch dev/taynoderny
git switch -c feature/admin-panel
```

После мержа PR ветку задачи удаляем, личная ветка остаётся навсегда.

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
