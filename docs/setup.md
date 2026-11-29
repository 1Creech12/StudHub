# Установка окружения с нуля

Инструкция для нового разработчика: что поставить, в каком порядке и что делать, если что-то
не заводится. Проверено на Windows 11 + Docker Desktop 4.100.

---

## Что нужно

| Компонент | Зачем | Обязателен |
|---|---|---|
| .NET SDK 8.0+ | собрать и запустить приложение | да |
| Git | работать с репозиторием | да |
| Docker Desktop | MySQL 8.0 в контейнере | да |
| IDE: Rider / Visual Studio 2022 / VS Code | писать код | на выбор |

Проверка того, что уже стоит:

```powershell
dotnet --version
git --version
docker --version
```

---

## Windows

Docker Desktop на Windows работает через **WSL 2** — подсистему Linux. Поэтому сначала WSL,
потом Docker. Порядок важен: если поставить Docker первым, установщик упадёт с ошибкой
`One prerequisite is not fulfilled`.

### 1. Проверить виртуализацию

Диспетчер задач → «Производительность» → «ЦП» → строка **Виртуализация: Включена**.

Если выключена — включить в BIOS/UEFI: AMD SVM Mode или Intel VT-x.

### 2. Установить WSL 2

PowerShell **от имени администратора**:

```powershell
wsl --install --no-distribution
```

### 3. Включить «Платформу виртуальной машины»

Тот же терминал от администратора:

```powershell
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

Если команда вернула код **3010** — это нормально, требуется перезагрузка.

### 4. Перезагрузить компьютер

Без перезагрузки WSL 2 не запустится, а Docker будет писать
`virtualization-not-detected`. Это самая частая причина.

### 5. Проверить WSL

```powershell
wsl --status
wsl --set-default-version 2
```

В `wsl --status` должно быть «Версия по умолчанию: 2» и отсутствовать ошибка про виртуализацию.

### 6. Установить Docker Desktop

Скачать с <https://www.docker.com/products/docker-desktop/> или через winget:

```powershell
winget install Docker.DockerDesktop
```

В установщике выбрать:

- ✅ **Per-user installation (Recommended)**
- ✅ **WSL 2**
- ❌ All-users installation
- ❌ Docker VMM (Beta)
- ❌ Allow Windows Containers

Последний пункт важен: MySQL — это Linux-образ, Windows-контейнеры не нужны.

### 7. Запустить Docker и дождаться движка

Открыть Docker Desktop из меню «Пуск». В левом нижнем углу должен появиться зелёный значок
**Engine running**. Первый запуск занимает 1–3 минуты.

Проверка:

```powershell
docker --version
docker compose version
docker info --format "{{.ServerVersion}}"
```

Последняя команда должна вернуть номер версии, а не ошибку про `dockerDesktopLinuxEngine`.

> Включите **Settings → General → Start Docker Desktop when you sign in**, иначе после каждой
> перезагрузки движок придётся запускать руками.

---

## macOS

1. Поставить [Docker Desktop для Mac](https://www.docker.com/products/docker-desktop/)
   (Apple Silicon — версия Apple Chip, Intel — Intel Chip).
2. Запустить, дождаться Engine running.
3. Проверить `docker --version`.

WSL и DISM не нужны — на macOS виртуализация уже есть.

---

## Linux

```bash
# Docker Engine + Compose plugin
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
newgrp docker

docker --version
docker compose version
```

---

## Запуск проекта

```powershell
git clone https://github.com/TaynoDerny/StudHub.git
cd StudHub
copy db\.env.example db\.env
powershell -ExecutionPolicy Bypass -File db\scripts\setup.ps1
dotnet run --project src\StudHub.App
```

Скрипт `setup.ps1` сам поднимет MySQL, применит миграции и создаст администратора
`admin` / `admin12345`.

> `pwsh` — это PowerShell 7, отдельная программа. Если её нет, используйте
> `powershell -ExecutionPolicy Bypass -File ...`. Ошибка «Имя "pwsh" не распознано»
> означает именно это.

---

## Типичные ошибки

| Сообщение | Причина | Что делать |
|---|---|---|
| `One prerequisite is not fulfilled` при установке Docker | не установлен WSL 2 | шаги 2–4, затем перезагрузка |
| `virtualization-not-detected` в Docker | не включена «Платформа виртуальной машины» или не было перезагрузки | `dism` из шага 3 + перезагрузка |
| `WSL 2 installation is incomplete` | устаревшее ядро WSL | `wsl --update`, перезапустить Docker |
| `failed to connect to the docker API at npipe://...dockerDesktopLinuxEngine` | Docker Desktop не запущен | запустить Docker Desktop, дождаться Engine running |
| `Имя "pwsh" не распознано` | нет PowerShell 7 | `powershell -ExecutionPolicy Bypass -File ...` |
| `... не может быть загружен, так как выполнение сценариев отключено` | политика PowerShell | добавить `-ExecutionPolicy Bypass` |
| `Ports are not available: 3306` | порт занят другим MySQL | поменять `MYSQL_PORT` в `db/.env` и порт в строке подключения |
| `Access denied for user 'studhub'` | база создана со старым паролем | `docker compose -f db/docker-compose.yml down -v` и запустить `setup.ps1` заново |
| `MySQL не стал healthy за 3 минуты` | контейнер упал при старте | `docker logs studhub-mysql` |

---

## Полный сброс базы

Если база в странном состоянии — удалить контейнер вместе с данными и поднять заново:

```powershell
docker compose -f db/docker-compose.yml down -v
powershell -ExecutionPolicy Bypass -File db\scripts\setup.ps1
```

`-v` удаляет volume, то есть все данные. Для учебного проекта это нормально.

---

## Что читать дальше

- [README.md](../README.md) — обзор проекта
- [CONTRIBUTING.md](../CONTRIBUTING.md) — ветки, коммиты, правила PR
- [db/README.md](../db/README.md) — база, миграции, бэкапы
- [architecture.md](architecture.md) — слои и решения
