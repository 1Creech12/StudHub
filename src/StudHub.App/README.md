# StudHub.App — клиент

Десктопное приложение на Avalonia UI 11. Тёмная тема, MVVM через CommunityToolkit.Mvvm.

## Структура

```
StudHub.App/
├── App.axaml            стили, DataTemplate'ы экранов, тема
├── App.axaml.cs         сборка зависимостей, стартовое окно
├── MainWindow.axaml     каркас: боковое меню + текущий экран
├── Program.cs           точка входа
├── Views/               XAML-экраны
│   ├── LoginView        вход (без регистрации)
│   └── ShowcaseView     витрина проектов
├── ViewModels/          логика экранов
│   ├── MainWindowViewModel   навигация, текущий пользователь
│   ├── LoginViewModel        вход
│   ├── ShowcaseViewModel     поиск, фильтр, сортировка
│   └── ProjectCardViewModel  карточка в сетке
├── Services/
│   ├── SessionService        кто вошёл (в памяти)
│   └── DatabaseService       создание AppDbContext, проверка связи
├── Styles/Theme.axaml   палитра и общие стили
└── Assets/              иконки, изображения, шрифты
```

## Как добавить экран

1. `Views/MyView.axaml` + `Views/MyView.axaml.cs` (наследник `UserControl`).
2. `ViewModels/MyViewModel.cs` (наследник `ViewModelBase`).
3. Зарегистрировать `DataTemplate` в `App.axaml`:

```xml
<DataTemplate DataType="vm:MyViewModel">
  <views:MyView />
</DataTemplate>
```

4. Переключать экран через `MainWindowViewModel.CurrentPage`.

## Правила

- XAML-биндинги компилируемые: у `UserControl`/`Window` обязателен `x:DataType`.
- Никаких запросов к БД из View — только через ViewModel → `DatabaseService`/сервис.
- Ошибки базы показываем текстом и кнопкой повтора, приложение не закрываем.
- Размеры шрифтов: 12, 14, 16, 20, 24. Радиус 6 px. Сетка 8 px.
- Минимальный размер окна 1024×700.

## Запуск

```bash
dotnet run --project src/StudHub.App
```

Нужна запущенная база — см. [db/README.md](../../db/README.md).
