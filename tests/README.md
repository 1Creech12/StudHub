# tests — тесты

xUnit. Тесты идут отдельным проектом и не попадают в сборку приложения.

## Структура

```
tests/StudHub.Tests/
├── Domain/
│   ├── RatingCalculatorTests    средние, рейтинг, распределение, критерии
│   ├── SlugGeneratorTests       транслитерация названия в ссылку
│   ├── ValidationRulesTests     логин, пароль, имя
│   └── CredentialsGeneratorTests  логин из имени, пароль
└── Data/
    ├── AccountServiceTests      вход, создание аккаунтов, роли, блокировка
    └── SeedDataTests            хеш админа в db/seed соответствует паролю
```

## Запуск

```bash
dotnet test
dotnet test --filter "FullyQualifiedName~RatingCalculator"
dotnet test --logger "console;verbosity=detailed"
```

Покрытие:

```bash
dotnet test --collect:"XPlat Code Coverage"
```

## Правила

- Тест называется по поведению: `SignIn_WrongPassword_IsRejected`.
- Одна проверка на тест, кроме параметризованных `[Theory]`.
- Домен тестируем без базы: он для этого и вынесен отдельно.
- Сервисы данных тестируем на EF Core InMemory, реальная MySQL — только для интеграционных.
- Новая бизнес-логика без теста не мержится (см. Definition of Done в CONTRIBUTING).

## Что пока не покрыто

- пересчёт рейтинга при скрытии отзыва на уровне `AppDbContext`;
- интеграционные тесты на живой MySQL;
- ViewModel'и.

Это следующие задачи по тестам.
