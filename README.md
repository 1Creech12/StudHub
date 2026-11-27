# StudHub

Витрина студенческих проектов с отзывами и рейтингом.
Десктопное приложение на **C# 12 / .NET 8 / Avalonia UI 11**, данные — **MySQL 8.0** через **EF Core 8**.

> Источник требований: `ТЗ_—_Платформа_отзывов_о_студенческих_проектах.md` (версия 1.0).

---

## Стек

| Компонент | Технология |
|---|---|
| Язык и платформа | C# 12, .NET 8 |
| Интерфейс | Avalonia UI 11, CommunityToolkit.Mvvm |
| Доступ к данным | EF Core 8 + Pomelo MySQL |
| База данных | MySQL 8.0 |
| Markdown | Markdown.Avalonia |
| Тесты | xUnit |
| Пароли | BCrypt.Net-Next |

---

## Структура репозитория

```
StudHub/
├── .github/
│   └── workflows/ci.yml          сборка и тесты на каждый push/PR
├── src/
│   ├── StudHub.Domain/           сущности, enum'ы, RatingCalculator, SlugGenerator
│   │   ├── Entities/             User, Project, Review, Comment, Tag, ...
│   │   ├── Enums/                UserRole, ReviewCriterion
│   │   └── Services/             RatingCalculator, ValidationRules, SlugGenerator
│   ├── StudHub.Data/             EF Core: контекст, конфигурации, миграции
│   │   ├── Configurations/       IEntityTypeConfiguration для каждой таблицы
│   │   ├── Migrations/           миграции (создаются командой dotnet ef)
│   │   ├── Security/             PasswordHasher (BCrypt)
│   │   └── Services/             AccountService — вход, создание аккаунтов, роли
│   └── StudHub.App/              Avalonia-клиент
│       ├── Views/                XAML-экраны
│       ├── ViewModels/           MVVM-модели экранов
│       ├── Services/             SessionService, DatabaseService
│       ├── Styles/               тема (тёмная, GitHub-стиль)
│       └── Assets/               иконки, изображения, шрифты
├── tests/
│   └── StudHub.Tests/            xUnit-тесты
│       └── Domain/               тесты RatingCalculator, SlugGenerator
├── docs/
│   ├── concept.md                концепция проекта
│   └── architecture.md           описание слоёв и решений
├── uml/                          use-case, class, component, sequence
├── design/
│   └── links.md                  ссылки на макеты
├── docker-compose.yml            MySQL 8 для локальной разработки
├── Directory.Build.props         общие настройки сборки
├── .editorconfig                 стиль кода
├── .gitignore
└── StudHub.sln
```

### Про «клиент и сервер»

В ТЗ (раздел 5.1) приложение **двухзвенное**: клиент Avalonia работает с MySQL напрямую через EF Core.
Отдельного серверного приложения нет, поэтому папки `server/` в структуре тоже нет.

Роли распределены так:

| Часть | Где находится |
|---|---|
| Клиент | `src/StudHub.App` |
| Домен и бизнес-правила | `src/StudHub.Domain` |
| «Серверная» часть: доступ к БД, SQL, транзакции | `src/StudHub.Data` |
| Хранилище | MySQL 8.0 (`docker-compose.yml`) |

Если позже понадобится трёхзвенная схема, добавляется `src/StudHub.Api` (ASP.NET Core) — клиент переключается с `DatabaseService` на HTTP-клиент, остальные слои не меняются.

### Аккаунты

Самостоятельной регистрации нет. Администратор создаёт аккаунт, система предлагает логин
(«Иван Петров» → `ivan.petrov`) и генерирует временный пароль, администратор передаёт их студенту
лично. При первом входе пользователь обязан сменить пароль. Роль назначает администратор.

Всё это реализовано в `StudHub.Data/Services/AccountService.cs`:

| Метод | Что делает |
|---|---|
| `SignInAsync(login, password)` | Вход, проверка BCrypt-хеша и блокировки |
| `CreateAccountAsync(...)` | Создание аккаунта, только админ |
| `SuggestLoginAsync(name)` | Свободный логин из имени |
| `ResetPasswordAsync(...)` | Новый временный пароль |
| `ChangeRoleAsync(...)` | Смена роли, только админ |
| `SetBlockedAsync(...)` | Блокировка и разблокировка |

---

## Быстрый старт

### 1. Требования

- .NET SDK 8.0 или новее
- Docker Desktop (для MySQL) — либо установленный MySQL 8.0
- Git

### 2. Клонирование и настройка

```bash
git clone https://github.com/<ваш-логин>/StudHub.git
cd StudHub
cp .env.example .env
```

### 3. База данных

```bash
docker compose up -d
```

MySQL будет доступен на `localhost:3306`, база `studhub`, пользователь `studhub` / `studhub`.

### 4. Миграции

```bash
dotnet tool install --global dotnet-ef   # один раз
dotnet ef migrations add InitialCreate --project src/StudHub.Data --startup-project src/StudHub.App
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
```

### 5. Запуск

```bash
dotnet run --project src/StudHub.App
```

### 6. Тесты

```bash
dotnet test
```

---

## Как создать репозиторий с нуля

```bash
# 1. Инициализация локального репозитория
git init
git add .
git commit -m "chore: инициализация структуры StudHub"

# 2. Создание репозитория на GitHub и привязка
#    вариант А — через GitHub CLI
gh repo create StudHub --public --source=. --remote=origin --push

#    вариант Б — вручную: создайте пустой репозиторий на github.com,
#    затем выполните
git remote add origin https://github.com/<ваш-логин>/StudHub.git
git branch -M main
git push -u origin main
```

Проверка:

```bash
git remote -v
git log --oneline
```

### Ветки и коммиты

```
main            стабильная ветка, только через Pull Request
feature/<тема>  новая функциональность, например feature/reviews
fix/<тема>      исправления
docs/<тема>     документация
```

Формат коммитов — Conventional Commits:

```
feat: добавлен расчёт рейтинга проекта
fix: скрытые отзывы больше не влияют на средний балл
docs: описание слоёв в docs/architecture.md
test: тесты RatingCalculator
chore: обновлён .gitignore
```

---

## Что уже готово в каркасе

- решение из 4 проектов, зависимости направлены `App → Data → Domain`;
- доменные сущности по разделам 3–4 ТЗ и расчёт рейтинга;
- `AppDbContext` с конфигурациями таблиц и ограничениями;
- `AccountService`: вход, создание аккаунтов админом, смена ролей, сброс пароля, блокировка;
- хеширование паролей BCrypt, генерация логина и временного пароля;
- экран входа (без формы регистрации) и каркас окна с боковой навигацией;
- 50 модульных тестов: рейтинг, slug, валидация, аккаунты;
- CI на GitHub Actions.

## Что делать дальше

1. `dotnet ef migrations add InitialCreate` — первая миграция.
2. Админ-панель: список пользователей, создание аккаунта, выдача логина/пароля, роли.
3. Экран смены временного пароля при первом входе (`MustChangePassword`).
4. Экраны: витрина с данными, карточка проекта, форма проекта, отзыв, профиль.
5. Сиды тестовых данных для демонстрации.
