# StudHub.Data — доступ к базе

EF Core 8 + Pomelo MySQL. Здесь живёт всё, что связано с MySQL: контекст, конфигурации таблиц,
миграции, хеширование паролей и работа с аккаунтами.

## Структура

```
StudHub.Data/
├── AppDbContext.cs          DbSet'ы, подключение конфигураций, snake_case для колонок
├── AppDbContextFactory.cs   фабрика для `dotnet ef` (design-time)
├── Configurations/          правила таблиц: длины, индексы, FK, CHECK
├── Migrations/              миграции EF Core (создаются командой, не руками)
├── Security/
│   └── PasswordHasher       BCrypt: Hash / Verify
└── Services/
    ├── AccountService       вход, создание аккаунтов, роли, блокировка
    └── OperationResult      результат операции: Success + Error
```

## Схема

| Таблица | Назначение |
|---|---|
| `users` | аккаунты, уникальный `login`, BCrypt-хеш |
| `projects` | проекты, уникальный `slug`, кэш рейтинга |
| `project_links` | ссылки проекта |
| `tags`, `project_tags` | теги и связь многие-ко-многим |
| `reviews` | отзывы, пять оценок, CHECK 1–5, один отзыв на проект от пользователя |
| `comments` | комментарии |

## Соглашения

- Таблицы и колонки — `snake_case` (`password_hash`, `cover_image`). Переименование делает
  конвенция в `AppDbContext.OnModelCreating`, отдельно в каждой конфигурации писать не нужно.
- Удаление проекта каскадно удаляет отзывы, комментарии, ссылки и теги.
- Удалить пользователя, у которого есть проекты, нельзя (`Restrict`).
- Обложка хранится в БД как `longblob`.

## Миграции

```bash
dotnet tool restore
dotnet ef migrations add <Имя> --project src/StudHub.Data --startup-project src/StudHub.App
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
```

Файлы миграций не редактируем вручную. Если миграция ещё не ушла в `main` — удалить и создать заново:

```bash
dotnet ef migrations remove --project src/StudHub.Data --startup-project src/StudHub.App
```

## Как добавить таблицу

1. Сущность в `src/StudHub.Domain/Entities`.
2. `DbSet` в `AppDbContext`.
3. Конфигурация в `Configurations/`.
4. Миграция.
5. Тест в `tests/StudHub.Tests/Data`, если есть логика.

## Аккаунты

Самостоятельной регистрации нет. `AccountService`:

- `SignInAsync` — вход, BCrypt, проверка блокировки;
- `CreateAccountAsync` — только админ;
- `SuggestLoginAsync` — свободный логин из имени;
- `ResetPasswordAsync`, `ChangeRoleAsync`, `SetBlockedAsync` — только админ.

Каждый привилегированный метод начинается с проверки роли актора, а не полагается на UI.
