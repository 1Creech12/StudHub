# StudHub

[![CI](https://github.com/1Creech12/StudHub/actions/workflows/ci.yml/badge.svg)](https://github.com/1Creech12/StudHub/actions/workflows/ci.yml)

Витрина студенческих проектов с отзывами и рейтингом.
Десктопное приложение на **C# 12 / .NET 8 / Avalonia UI 11**, данные — **MySQL 8.0** через **EF Core 8**.

> Источник требований: `ТЗ_—_Платформа_отзывов_о_студенческих_проектах.md` (версия 1.0).

## Команда

| Участник | Роль | GitHub |
|---|---|---|
| Онацкий Александр | Scrum Master, дизайнер, разработчик | [@1Creech12](https://github.com/1Creech12) |
| Балябин Кирилл | Product Owner, главный разработчик | [@TaynoDerny](https://github.com/TaynoDerny) |
| Замятин Владимир | Архитектор, аналитик, разработчик | [@VolodyPRO2008](https://github.com/VolodyPRO2008) |

---

## Стек

| Компонент | Технология |
|---|---|
| Язык и платформа | C# 12, .NET 8 |
| Интерфейс | Avalonia UI 12, CommunityToolkit.Mvvm |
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
│   ├── workflows/ci.yml          сборка и тесты на каждый push/PR
│   ├── CODEOWNERS                кто отвечает за какие папки
│   └── PULL_REQUEST_TEMPLATE.md  чек-лист перед мержем
├── src/
│   ├── StudHub.Domain/           [ядро] сущности, enum'ы, RatingCalculator, SlugGenerator
│   │   ├── Entities/             User, Project, Review, Comment, Tag, ...
│   │   ├── Enums/                UserRole, ReviewCriterion
│   │   └── Services/             RatingCalculator, ValidationRules, SlugGenerator, CredentialsGenerator
│   ├── StudHub.Data/             [сервер] EF Core: контекст, конфигурации, миграции
│   │   ├── Configurations/       IEntityTypeConfiguration для каждой таблицы
│   │   ├── Migrations/           миграции (создаются командой dotnet ef)
│   │   ├── Security/             PasswordHasher (BCrypt)
│   │   └── Services/             AccountService — вход, создание аккаунтов, роли
│   └── StudHub.App/              [клиент] Avalonia 11
│       ├── Views/                XAML-экраны
│       ├── ViewModels/           MVVM-модели экранов
│       ├── Services/             SessionService, DatabaseService
│       ├── Styles/               тема (тёмная, GitHub-стиль)
│       └── Assets/               иконки, изображения, шрифты
├── tests/
│   └── StudHub.Tests/            xUnit-тесты
│       ├── Domain/               рейтинг, slug, валидация, генерация доступа
│       └── Data/                 AccountService на EF Core InMemory
├── db/                           всё про MySQL
│   ├── docker-compose.yml        MySQL 8 для локальной разработки
│   ├── README.md                 запуск, миграции, бэкапы
│   ├── seed/01_admin.sql         первый администратор
│   ├── schema.sql                DDL из миграций (для чтения)
│   ├── scripts/                  setup.ps1, backup.ps1, restore.ps1
│   └── backups/                  дампы (не коммитятся)
├── docs/
│   ├── setup.md                  установка окружения (WSL, Docker, ошибки)
│   ├── concept.md                концепция проекта
│   ├── architecture.md           описание слоёв и решений
│   ├── requirements.md           ТЗ
│   └── requirements-deviations.md  отличия от ТЗ
├── uml/                          use-case, class, component
├── design/
│   └── links.md                  ссылки на макеты
├── CONTRIBUTING.md               правила работы команды
├── Directory.Build.props         общие настройки сборки
├── .editorconfig                 стиль кода
├── .gitignore
└── StudHub.sln
```

### Про «клиент и сервер»

В ТЗ (раздел 5.1) приложение **двухзвенное**: клиент Avalonia работает с MySQL напрямую через EF Core.
Отдельного серверного приложения нет — поэтому проекты лежат по слоям, а не в папках `client/` и
`server/`. Так же делают в обычных .NET-решениях: `src/` + тесты + инфраструктура.

| Часть | Где находится |
|---|---|
| Клиент | `src/StudHub.App` |
| Домен и бизнес-правила | `src/StudHub.Domain` |
| «Серверная» часть: доступ к БД, SQL, транзакции | `src/StudHub.Data` |
| База данных, Docker, бэкапы | `db/` |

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

## Что в какой папке

У каждой папки свой README — открывайте тот, который нужен.

| Папка | README | О чём |
|---|---|---|
| `src/` | [src/README.md](src/README.md) | проекты решения и направление зависимостей |
| `src/StudHub.App/` | [README](src/StudHub.App/README.md) | клиент Avalonia: экраны, ViewModel, тема |
| `src/StudHub.Domain/` | [README](src/StudHub.Domain/README.md) | сущности, формулы рейтинга, валидация |
| `src/StudHub.Data/` | [README](src/StudHub.Data/README.md) | EF Core, миграции, аккаунты |
| `tests/` | [README](tests/README.md) | что покрыто и как запускать тесты |
| `db/` | [README](db/README.md) | Docker, миграции, бэкапы, первый админ |
| `docs/` | [README](docs/README.md) | установка, концепция, архитектура, ТЗ |
| `uml/` | [README](uml/README.md) | диаграммы PlantUML |
| `design/` | [README](design/README.md) | макеты и палитра |
| `.github/` | [CODEOWNERS](.github/CODEOWNERS) | CI, владельцы кода, шаблон PR |

---

## Установка окружения

Полная инструкция для нового разработчика — [docs/setup.md](docs/setup.md).
Там пошагово: .NET, WSL 2, Docker Desktop, проверка и таблица типичных ошибок.

Короткая версия для Windows:

```powershell
# 1. PowerShell от администратора
wsl --install --no-distribution
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

# 2. Перезагрузить компьютер

# 3. Установить Docker Desktop: Per-user + WSL 2, без Windows Containers

# 4. Проверить
docker --version
docker compose version
```

> Без перезагрузки Docker выдаёт `virtualization-not-detected` — это самая частая проблема.

---

## Быстрый старт

### 1. Требования

- .NET SDK 8.0 или новее
- Docker Desktop (для MySQL) — либо установленный MySQL 8.0
- Git

### 2. Клонирование и настройка

```bash
git clone https://github.com/1Creech12/StudHub.git
cd StudHub
cp db/.env.example db/.env
```

### 3. База данных, миграции и админ — одной командой

```powershell
powershell -ExecutionPolicy Bypass -File db\scripts\setup.ps1
```

Скрипт сам поднимет MySQL, дождётся готовности, применит миграции, создаст первого админа
(`admin` / `admin12345`) и загрузит демо-данные, если база пустая. Повторный запуск безопасен.

### Вручную (если скрипт не подходит)

```bash
docker compose -f db/docker-compose.yml up -d
dotnet tool restore
dotnet ef database update --project src/StudHub.Data --startup-project src/StudHub.App
Get-Content db/seed/01_admin.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
Get-Content db/seed/02_demo_data.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
```

Демо-данные необязательны: без них витрина будет пустой. Подробности и демо-логины — в
[`db/README.md`](db/README.md#демо-данные).

### 4. Запуск

```bash
dotnet run --project src/StudHub.App
```

### 5. Тесты

```bash
dotnet test
```

---

## Репозиторий на GitHub

Командный репозиторий: <https://github.com/1Creech12/StudHub> (приватный, доступ по приглашению).

```bash
git remote -v
# origin  https://github.com/1Creech12/StudHub.git (fetch)
# origin  https://github.com/1Creech12/StudHub.git (push)
```

### Как подключиться к работе над проектом

```bash
git clone https://github.com/1Creech12/StudHub.git
cd StudHub
```

Права на push выдаёт владелец репозитория: Settings → Collaborators → Add people → роль **Write**.
Без приглашения можно работать через форк и Pull Request:

```bash
gh repo fork 1Creech12/StudHub --clone
git remote add upstream https://github.com/1Creech12/StudHub.git
```

Перед началом работы — `git pull --rebase origin main`, дальше ветка `feature/...` по
[CONTRIBUTING.md](CONTRIBUTING.md).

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
- миграция `InitialCreate` — схема MySQL готова к `dotnet ef database update`;
- папка `db/`: docker-compose, сид первого админа, скрипты бэкапа и восстановления;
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
