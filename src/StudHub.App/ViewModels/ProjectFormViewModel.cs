using System.Collections.ObjectModel;
using System.Globalization;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Models;
using StudHub.Data.Services;
using StudHub.Domain.Models;
using StudHub.Domain.Services;

namespace StudHub.App.ViewModels;

/// <summary>
/// Форма создания и редактирования проекта (ФТ-13–17). Сохранение выполняет
/// <see cref="ProjectService"/>: он же проверяет права, длины полей, теги и ссылки.
/// App только собирает <see cref="ProjectInput"/> и показывает ошибки сервиса.
/// </summary>
public partial class ProjectFormViewModel : ViewModelBase
{
    private const int TitleLimit = ValidationRules.ProjectTitleMaxLength;
    private const int ShortLimit = ValidationRules.ProjectShortDescriptionMaxLength;
    private const int FullLimit = ValidationRules.ProjectFullDescriptionMaxLength;

    private static readonly (string Name, string Code)[] Categories =
    {
        ("РПО", "rpo"),
        ("КГиД", "kgid"),
        ("ЭпК", "epk")
    };

    private static readonly (string Name, string Code)[] AppTypes =
    {
        ("Мобильное", "mobile"),
        ("Веб", "web"),
        ("Десктоп", "desktop")
    };

    private readonly DatabaseService _database;
    private readonly SessionService _session;
    private readonly int? _projectId;
    private readonly Action _cancel;
    private readonly Func<int, Task> _saved;

    private Bitmap? _coverBitmap;
    private bool _coverBitmapLoaded;

    [ObservableProperty]
    private string _title = string.Empty;

    [ObservableProperty]
    private string _shortDescription = string.Empty;

    [ObservableProperty]
    private string _fullDescription = string.Empty;

    [ObservableProperty]
    private string _category = string.Empty;

    [ObservableProperty]
    private string _appType = string.Empty;

    [ObservableProperty]
    private string _tagInput = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CoverBitmap))]
    [NotifyPropertyChangedFor(nameof(HasCover))]
    [NotifyPropertyChangedFor(nameof(CoverLetter))]
    private byte[]? _coverImage;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(IsEditorMode))]
    private bool _isPreviewMode;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CanSave))]
    private bool _isSaving;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CanSave))]
    private bool _isLoading;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasError))]
    private string? _error;

    public ProjectFormViewModel(
        DatabaseService database,
        SessionService session,
        int? projectId,
        Action cancel,
        Func<int, Task> saved)
    {
        _database = database;
        _session = session;
        _projectId = projectId;
        _cancel = cancel;
        _saved = saved;

        foreach (var (name, code) in Categories)
        {
            CategoryOptions.Add(new ProjectFormChipViewModel(name, code, SelectCategory));
        }

        foreach (var (name, code) in AppTypes)
        {
            AppTypeOptions.Add(new ProjectFormChipViewModel(name, code, SelectAppType));
        }

        // Коллекции меняются командами, поэтому видимость блоков в предпросмотре
        // нужно обновлять вручную.
        Tags.CollectionChanged += (_, _) => OnPropertyChanged(nameof(HasTags));
        Links.CollectionChanged += (_, _) => OnPropertyChanged(nameof(HasLinks));
    }

    public bool IsEdit => _projectId is > 0;

    public string HeaderTitle => IsEdit ? "Редактирование проекта" : "Новый проект";

    public string HeaderSubtitle => IsEdit
        ? "Правки вступят в силу после сохранения"
        : "Публикуется сразу после сохранения";

    public string SaveText => IsEdit ? "Сохранить" : "Опубликовать";

    public string StatusText => IsEdit ? "Опубликован" : "Черновик";

    public string StatusHint => "Изменения ещё не сохранены";

    public ObservableCollection<ProjectFormTagViewModel> Tags { get; } = new();

    public ObservableCollection<ProjectFormLinkViewModel> Links { get; } = new();

    public ObservableCollection<ProjectFormChipViewModel> CategoryOptions { get; } = new();

    public ObservableCollection<ProjectFormChipViewModel> AppTypeOptions { get; } = new();

    public bool IsEditorMode => !IsPreviewMode;

    public bool HasError => !string.IsNullOrWhiteSpace(Error);

    public bool CanSave => !IsSaving && !IsLoading;

    /// <summary>
    /// ProjectDetail не содержит Category и AppType, поэтому при редактировании
    /// их нужно выбрать заново. Подсказка исчезает, когда выбраны оба значения.
    /// </summary>
    public bool ShowMissingCategoryHint =>
        IsEdit && (string.IsNullOrEmpty(Category) || string.IsNullOrEmpty(AppType));

    public string TitleCountText => CountText(Title, TitleLimit);

    public string ShortCountText => CountText(ShortDescription, ShortLimit);

    public string FullCountText => CountText(FullDescription, FullLimit);

    public bool HasCover => CoverBitmap is not null;

    public bool HasTags => Tags.Count > 0;

    public bool HasLinks => Links.Count > 0;

    public bool HasFullDescription => !string.IsNullOrWhiteSpace(FullDescription);

    public string PreviewTitle =>
        string.IsNullOrWhiteSpace(Title) ? "Без названия" : Title.Trim();

    public string PreviewShortDescription => string.IsNullOrWhiteSpace(ShortDescription)
        ? "Краткое описание не заполнено."
        : ShortDescription.Trim();

    public string CoverLetter =>
        string.IsNullOrWhiteSpace(Title) ? "A" : Title.Trim()[..1].ToUpperInvariant();

    /// <summary>Заглушка обложки — тот же градиент, что в карточке проекта.</summary>
    public IBrush CoverBrush => new LinearGradientBrush
    {
        StartPoint = new Avalonia.RelativePoint(0, 0, Avalonia.RelativeUnit.Relative),
        EndPoint = new Avalonia.RelativePoint(1, 1, Avalonia.RelativeUnit.Relative),
        GradientStops =
        {
            new GradientStop(Color.Parse("#1F3A5F"), 0),
            new GradientStop(Color.Parse("#2F81F7"), 1)
        }
    };

    public Bitmap? CoverBitmap
    {
        get
        {
            if (!_coverBitmapLoaded)
            {
                _coverBitmapLoaded = true;
                _coverBitmap = ImageLoader.FromBytes(CoverImage);
            }

            return _coverBitmap;
        }
    }

    /// <summary>Загружает проект для редактирования или категорию последнего проекта.</summary>
    public async Task InitializeAsync()
    {
        if (_session.CurrentUser is not { } user)
        {
            Error = "Нужно войти в аккаунт.";
            return;
        }

        try
        {
            IsLoading = true;
            Error = null;

            await using var context = _database.CreateContext();
            var service = new ProjectService(context);

            if (IsEdit)
            {
                var project = await service.GetByIdAsync(_projectId!.Value);

                if (project is null)
                {
                    Error = "Проект не найден или был удалён.";
                    return;
                }

                ApplyProject(project);
            }
            else
            {
                var lastCategory = await service.GetLastCategoryAsync(user.Id);

                if (!string.IsNullOrWhiteSpace(lastCategory))
                {
                    Category = lastCategory;
                }
            }
        }
        catch
        {
            Error = "База данных недоступна — не удалось загрузить данные проекта.";
        }
        finally
        {
            IsLoading = false;
        }
    }

    /// <summary>Отмена: возвращает на экран, откуда открыли форму.</summary>
    [RelayCommand]
    private void Cancel() => _cancel();

    [RelayCommand]
    private void ShowEditor() => IsPreviewMode = false;

    [RelayCommand]
    private void ShowPreview() => IsPreviewMode = true;

    [RelayCommand]
    private void ClearCover() => CoverImage = null;

    [RelayCommand]
    private void AddLink()
    {
        Links.Add(new ProjectFormLinkViewModel("GitHub", string.Empty, RemoveLink));
    }

    /// <summary>Добавляет тег из поля ввода. Системные теги превращаются в чипсы.</summary>
    [RelayCommand]
    private void AddTag()
    {
        var name = TagInput.Trim();

        if (name.Length == 0)
        {
            return;
        }

        if (name.Length > 40)
        {
            Error = "Название тега — не длиннее 40 символов.";
            return;
        }

        if (Tags.Any(tag => string.Equals(tag.Text, name, StringComparison.OrdinalIgnoreCase)))
        {
            TagInput = string.Empty;
            return;
        }

        if (Tags.Count >= ValidationRules.ProjectTagsMax)
        {
            Error = $"Тегов — не больше {ValidationRules.ProjectTagsMax}.";
            return;
        }

        // Названия системных тегов уже заняты чипсами категории и типа приложения.
        var category = Categories.FirstOrDefault(item =>
            string.Equals(item.Name, name, StringComparison.OrdinalIgnoreCase));

        if (category.Code is not null)
        {
            Category = category.Code;
            TagInput = string.Empty;
            return;
        }

        var appType = AppTypes.FirstOrDefault(item =>
            string.Equals(item.Name, name, StringComparison.OrdinalIgnoreCase));

        if (appType.Code is not null)
        {
            AppType = appType.Code;
            TagInput = string.Empty;
            return;
        }

        Tags.Add(new ProjectFormTagViewModel(name, RemoveTag));
        TagInput = string.Empty;
        Error = null;
    }

    [RelayCommand]
    private void RemoveLastTag()
    {
        if (Tags.Count > 0)
        {
            Tags.RemoveAt(Tags.Count - 1);
        }
    }

    /// <summary>Сохранение: AddAsync для нового проекта, UpdateAsync для существующего.</summary>
    [RelayCommand]
    private async Task SaveAsync()
    {
        if (IsSaving || _session.CurrentUser is not { } user)
        {
            return;
        }

        Error = null;

        if (string.IsNullOrWhiteSpace(Category))
        {
            Error = "Выберите категорию проекта.";
            return;
        }

        // Ограничение CK_projects_app_type в базе требует одно из трёх значений:
        // пустой тип приложение сохранить не даст.
        if (string.IsNullOrWhiteSpace(AppType))
        {
            Error = "Выберите тип приложения.";
            return;
        }

        try
        {
            IsSaving = true;

            await using var context = _database.CreateContext();
            var service = new ProjectService(context);
            var input = BuildInput();

            if (IsEdit)
            {
                var result = await service.UpdateAsync(user.Id, _projectId!.Value, input);

                if (!result.Success)
                {
                    Error = result.Error ?? "Не удалось сохранить проект.";
                    return;
                }

                await _saved(_projectId.Value);
            }
            else
            {
                var result = await service.AddAsync(user.Id, input);

                if (!result.Success)
                {
                    Error = result.Error ?? "Не удалось сохранить проект.";
                    return;
                }

                await _saved(result.Value);
            }
        }
        catch
        {
            Error = "База данных недоступна — не удалось сохранить проект.";
        }
        finally
        {
            IsSaving = false;
        }
    }

    /// <summary>Готовит обложку 800×600 из выбранного файла или перетаскивания.</summary>
    public async Task SetCoverAsync(Stream stream)
    {
        try
        {
            Error = null;

            var bytes = await Task.Run(() => CoverImageProcessor.Resize(stream));

            if (bytes is null)
            {
                Error = "Не удалось прочитать изображение. Выберите PNG или JPG.";
                return;
            }

            CoverImage = bytes;
        }
        catch
        {
            Error = "Не удалось обработать изображение. Выберите PNG или JPG.";
        }
    }

    private void ApplyProject(ProjectDetail project)
    {
        Title = project.Title;
        ShortDescription = project.ShortDescription;
        FullDescription = project.FullDescription;
        CoverImage = project.CoverImage;

        Tags.Clear();

        foreach (var tag in project.Tags.Where(tag => !SystemTags.IsSystem(tag)))
        {
            Tags.Add(new ProjectFormTagViewModel(tag, RemoveTag));
        }

        Links.Clear();

        foreach (var link in project.Links)
        {
            Links.Add(new ProjectFormLinkViewModel(link.Title, link.Url, RemoveLink));
        }

        // В ProjectDetail нет Category и AppType — чипсы остаются пустыми.
        Category = string.Empty;
        AppType = string.Empty;
    }

    private ProjectInput BuildInput() => new()
    {
        Title = Title,
        ShortDescription = ShortDescription,
        FullDescription = FullDescription,
        Category = Category,
        AppType = AppType,
        CoverImage = CoverImage,
        Tags = Tags.Select(tag => tag.Text).ToList(),
        Links = Links
            .Where(link => !string.IsNullOrWhiteSpace(link.Title) ||
                           !string.IsNullOrWhiteSpace(link.Url))
            .Select(link => new ProjectLinkInput
            {
                Title = link.Title,
                Url = link.Url
            })
            .ToList()
    };

    private void SelectCategory(ProjectFormChipViewModel chip) => Category = chip.Value;

    private void SelectAppType(ProjectFormChipViewModel chip) =>
        AppType = string.Equals(AppType, chip.Value, StringComparison.OrdinalIgnoreCase)
            ? string.Empty
            : chip.Value;

    private void RemoveTag(string text)
    {
        var tag = Tags.FirstOrDefault(item =>
            string.Equals(item.Text, text, StringComparison.Ordinal));

        if (tag is not null)
        {
            Tags.Remove(tag);
        }
    }

    private void RemoveLink(ProjectFormLinkViewModel link) => Links.Remove(link);

    private static string CountText(string value, int limit) =>
        $"{FormatNumber(value.Length)} / {FormatNumber(limit)}";

    private static string FormatNumber(int value) =>
        value.ToString("N0", CultureInfo.GetCultureInfo("ru-RU"));

    partial void OnTitleChanged(string value)
    {
        OnPropertyChanged(nameof(TitleCountText));
        OnPropertyChanged(nameof(PreviewTitle));
        OnPropertyChanged(nameof(CoverLetter));
    }

    partial void OnShortDescriptionChanged(string value)
    {
        OnPropertyChanged(nameof(ShortCountText));
        OnPropertyChanged(nameof(PreviewShortDescription));
    }

    partial void OnFullDescriptionChanged(string value)
    {
        OnPropertyChanged(nameof(FullCountText));
        OnPropertyChanged(nameof(HasFullDescription));
    }

    partial void OnCategoryChanged(string value)
    {
        foreach (var chip in CategoryOptions)
        {
            chip.IsSelected = string.Equals(
                chip.Value,
                value,
                StringComparison.OrdinalIgnoreCase);
        }

        OnPropertyChanged(nameof(ShowMissingCategoryHint));
    }

    partial void OnAppTypeChanged(string value)
    {
        foreach (var chip in AppTypeOptions)
        {
            chip.IsSelected = string.Equals(
                chip.Value,
                value,
                StringComparison.OrdinalIgnoreCase);
        }

        OnPropertyChanged(nameof(ShowMissingCategoryHint));
    }

    partial void OnCoverImageChanged(byte[]? value)
    {
        _coverBitmapLoaded = false;
        _coverBitmap = null;
    }
}
