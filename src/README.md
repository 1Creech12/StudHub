# src — исходный код

Три проекта решения. Зависимости идут только в одну сторону:

```
StudHub.App  →  StudHub.Data  →  StudHub.Domain
```

| Проект | Роль | Что внутри |
|---|---|---|
| [StudHub.App](StudHub.App/README.md) | клиент | Avalonia: окна, ViewModel, тема, навигация |
| [StudHub.Domain](StudHub.Domain/README.md) | ядро | сущности, формулы рейтинга, валидация |
| [StudHub.Data](StudHub.Data/README.md) | серверная часть | EF Core, миграции, доступ к MySQL, аккаунты |

## Правила

- `Domain` не знает ни про UI, ни про БД — только чистый C#.
- `App` не пишет SQL и не создаёт `DbContext` вручную вне `DatabaseService`.
- Новая таблица = сущность в `Domain` + конфигурация в `Data` + миграция.
- Новый экран = `Views` + `ViewModels` в `App`, бизнес-логика уходит в `Domain` или `Data`.

## Сборка

```bash
dotnet build StudHub.sln
dotnet test
```
