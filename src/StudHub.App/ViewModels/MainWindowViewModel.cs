using System.Collections.ObjectModel;
using System.Reflection;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Entities;

namespace StudHub.App.ViewModels;

/// <summary>
/// Корневая ViewModel окна: боковая навигация, избранное, статус-бар
/// и текущий экран (раздел 6.3 ТЗ).
/// </summary>
public partial class MainWindowViewModel : ViewModelBase
{
    private readonly DatabaseService _database;
    private readonly SessionService _session;

    /// <summary>Доменный пользователь — для ролей и признаков аккаунта.</summary>
    private User? _user;

    /// <summary>Экран, с которого открыли карточку проекта — для кнопки «Назад».</summary>
    private object? _previousPage;
    private bool _previousShowcaseActive;
    private bool _previousMyProjectsActive;

    /// <summary>Экран, с которого открыли форму проекта — для «Отмены» и возврата после сохранения.</summary>
    private object? _formReturnPage;
    private bool _formReturnShowcaseActive;
    private bool _formReturnMyProjectsActive;

    [ObservableProperty]
    private object? _currentPage;

    [ObservableProperty]
    private UserProfileViewModel? _currentUser;

    [ObservableProperty]
    private bool _isShowcaseActive;

    [ObservableProperty]
    private bool _isMyProjectsActive;

    public MainWindowViewModel(DatabaseService database, SessionService session)
    {
        _database = database;
        _session = session;

        Showcase = new ShowcaseViewModel(database);
        MyProjects = new MyProjectsViewModel(database, session);
        Login = new LoginViewModel(this);

        Showcase.ProjectOpenRequested += projectId => _ = OpenProjectAsync(projectId);
        MyProjects.ProjectOpenRequested += projectId => _ = OpenProjectAsync(projectId);
        MyProjects.ProjectCreateRequested += () => _ = OpenProjectFormAsync(null);
        MyProjects.ProjectEditRequested += projectId => _ = OpenProjectFormAsync(projectId);

        Bookmarks.CollectionChanged += (_, _) => OnPropertyChanged(nameof(HasBookmarks));

        AppVersion = ReadVersion();

        // При запуске всегда показываем вход.
        CurrentPage = Login;
    }

    public ShowcaseViewModel Showcase { get; }

    public MyProjectsViewModel MyProjects { get; }

    public LoginViewModel Login { get; }

    /// <summary>Список избранного в сайдбаре — те же карточки, что на витрине.</summary>
    public ObservableCollection<ProjectCardViewModel> Bookmarks { get; } = new();

    public bool HasBookmarks => Bookmarks.Count > 0;

    /// <summary>Короткое сообщение под закладками: результат перетаскивания.</summary>
    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasBookmarkMessage))]
    [NotifyPropertyChangedFor(nameof(ShowBookmarkError))]
    [NotifyPropertyChangedFor(nameof(ShowBookmarkSuccess))]
    private string? _bookmarkMessage;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ShowBookmarkError))]
    [NotifyPropertyChangedFor(nameof(ShowBookmarkSuccess))]
    private bool _bookmarkMessageIsError;

    public bool HasBookmarkMessage => !string.IsNullOrWhiteSpace(BookmarkMessage);

    public bool ShowBookmarkError => HasBookmarkMessage && BookmarkMessageIsError;

    public bool ShowBookmarkSuccess => HasBookmarkMessage && !BookmarkMessageIsError;

    /// <summary>Статус-бар: связь есть. Пока всегда true.</summary>
    public bool IsOnline => true;

    /// <summary>Версия из .csproj (Version=2.0.1).</summary>
    public string AppVersion { get; }

    /// <summary>Подпись версии в статус-баре: «Alpha v0.0.1».</summary>
    public string AppVersionText => $"Alpha {AppVersion}";

    public string CurrentSectionName => CurrentPage switch
    {
        LoginViewModel => "Вход",
        ProjectDetailViewModel => "Карточка проекта",
        ProjectFormViewModel => "Проект",
        MyProjectsViewModel => "Мои проекты",
        _ => "Витрина"
    };

    /// <summary>На экране входа боковая панель скрыта — форма по центру окна.</summary>
    public bool IsSidebarVisible => CurrentPage is not LoginViewModel;

    /// <summary>Рабочая область с подсказками статус-бара (всё, кроме входа).</summary>
    public bool IsWorkspaceVisible => IsSidebarVisible;

    public bool IsAuthenticated => CurrentUser is not null;

    /// <summary>Раздел администрирования виден только администратору.</summary>
    public bool IsAdmin => _user?.Role == Domain.Enums.UserRole.Admin;

    public bool IsTeacherOrAdmin =>
        _user?.Role is Domain.Enums.UserRole.Teacher or Domain.Enums.UserRole.Admin;

    /// <summary>Администратор выдал временный пароль — просим сменить его.</summary>
    public bool MustChangePassword => _user?.MustChangePassword == true;

    partial void OnCurrentUserChanged(UserProfileViewModel? value)
    {
        OnPropertyChanged(nameof(IsAuthenticated));
        OnPropertyChanged(nameof(IsAdmin));
        OnPropertyChanged(nameof(IsTeacherOrAdmin));
        OnPropertyChanged(nameof(MustChangePassword));
    }

    partial void OnCurrentPageChanged(object? value)
    {
        OnPropertyChanged(nameof(IsSidebarVisible));
        OnPropertyChanged(nameof(IsWorkspaceVisible));
        OnPropertyChanged(nameof(CurrentSectionName));
    }

    partial void OnIsShowcaseActiveChanged(bool value) =>
        OnPropertyChanged(nameof(CurrentSectionName));

    partial void OnIsMyProjectsActiveChanged(bool value) =>
        OnPropertyChanged(nameof(CurrentSectionName));

    /// <summary>Вход: проверка логина и пароля, затем переход на витрину.</summary>
    public async Task<OperationResult<User>> SignInAsync(string login, string password)
    {
        await using var context = _database.CreateContext();
        var accounts = new AccountService(context);

        var result = await accounts.SignInAsync(login, password);

        if (result is { Success: true, Value: not null })
        {
            _session.SignIn(result.Value);
            _user = result.Value;
            CurrentUser = new UserProfileViewModel(result.Value);
            IsShowcaseActive = true;
            IsMyProjectsActive = false;
            CurrentPage = Showcase;

            await Showcase.InitializeAsync();
            await LoadBookmarksAsync();
        }

        return result;
    }

    [RelayCommand]
    private void ShowLogin() => CurrentPage = Login;

    [RelayCommand]
    private void ShowShowcase()
    {
        IsShowcaseActive = true;
        IsMyProjectsActive = false;
        CurrentPage = Showcase;
    }

    [RelayCommand]
    private async Task ShowMyProjectsAsync()
    {
        IsShowcaseActive = false;
        IsMyProjectsActive = true;
        CurrentPage = MyProjects;

        await MyProjects.InitializeAsync();
    }

    /// <summary>Открывает карточку проекта и запоминает, куда вернёт «Назад».</summary>
    public async Task OpenProjectAsync(int projectId)
    {
        if (_session.CurrentUser is null)
        {
            return;
        }

        _previousPage = CurrentPage;
        _previousShowcaseActive = IsShowcaseActive;
        _previousMyProjectsActive = IsMyProjectsActive;

        // Раздел, из которого открыли карточку, остаётся подсвеченным в меню.
        var detail = new ProjectDetailViewModel(
            _database,
            _session,
            projectId,
            IsMyProjectsActive ? "Мои проекты" : "Витрина",
            GoBackFromProject);

        detail.EditRequested += () => _ = OpenProjectFormAsync(projectId);

        CurrentPage = detail;

        await detail.InitializeAsync();
    }

    private void GoBackFromProject()
    {
        CurrentPage = _previousPage ?? Showcase;
        IsShowcaseActive = _previousShowcaseActive;
        IsMyProjectsActive = _previousMyProjectsActive;

        // После карточки могли изменить избранное — обновляем вкладки.
        if (CurrentPage is MyProjectsViewModel)
        {
            _ = MyProjects.InitializeAsync();
        }
    }

    /// <summary>
    /// Открывает форму создания (projectId = null) или редактирования.
    /// Запоминает экран, куда вернуться по «Отмене» и после сохранения.
    /// </summary>
    public async Task OpenProjectFormAsync(int? projectId)
    {
        if (_session.CurrentUser is null || CurrentPage is ProjectFormViewModel)
        {
            return;
        }

        _formReturnPage = CurrentPage;
        _formReturnShowcaseActive = IsShowcaseActive;
        _formReturnMyProjectsActive = IsMyProjectsActive;

        var form = new ProjectFormViewModel(
            _database,
            _session,
            projectId,
            GoBackFromForm,
            OnProjectSavedAsync);

        CurrentPage = form;

        await form.InitializeAsync();
    }

    private void GoBackFromForm()
    {
        CurrentPage = _formReturnPage ?? MyProjects;
        IsShowcaseActive = _formReturnShowcaseActive;
        IsMyProjectsActive = _formReturnMyProjectsActive;

        _ = RefreshPageAsync(CurrentPage);
    }

    private async Task OnProjectSavedAsync(int projectId)
    {
        CurrentPage = _formReturnPage ?? MyProjects;
        IsShowcaseActive = _formReturnShowcaseActive;
        IsMyProjectsActive = _formReturnMyProjectsActive;
        _formReturnPage = null;

        await RefreshPageAsync(CurrentPage);
    }

    /// <summary>После формы обновляет экран, на который вернулись.</summary>
    private async Task RefreshPageAsync(object? page)
    {
        switch (page)
        {
            case ProjectDetailViewModel detail:
                await detail.InitializeAsync();
                break;
            case MyProjectsViewModel:
                await MyProjects.InitializeAsync();
                break;
            case ShowcaseViewModel:
                await Showcase.InitializeAsync();
                break;
        }
    }

    [RelayCommand]
    private void SignOut()
    {
        _session.SignOut();
        _user = null;
        CurrentUser = null;
        IsShowcaseActive = false;
        IsMyProjectsActive = false;
        _previousPage = null;
        _previousShowcaseActive = false;
        _previousMyProjectsActive = false;
        _formReturnPage = null;
        _formReturnShowcaseActive = false;
        _formReturnMyProjectsActive = false;
        BookmarkMessage = null;
        Bookmarks.Clear();
        CurrentPage = Login;
    }

    /// <summary>
    /// Добавляет проект в закладки (drag-and-drop в сайдбар). Правила —
    /// в <see cref="BookmarkService"/>: только свои проекты и не больше 8.
    /// </summary>
    public async Task AddBookmarkAsync(int projectId)
    {
        if (_session.CurrentUser is not { } user)
        {
            return;
        }

        try
        {
            await using var context = _database.CreateContext();
            var result = await new BookmarkService(context).AddAsync(user.Id, projectId);

            if (!result.Success)
            {
                ShowBookmarkMessage(result.Error ?? "Не удалось добавить закладку.", isError: true);
                return;
            }

            await LoadBookmarksAsync();
            ShowBookmarkMessage("Проект добавлен в закладки.", isError: false);
        }
        catch
        {
            ShowBookmarkMessage("База данных недоступна — закладка не добавлена.", isError: true);
        }
    }

    /// <summary>Убирает проект из закладок по крестику в сайдбаре.</summary>
    private async Task RemoveBookmarkAsync(int projectId)
    {
        if (_session.CurrentUser is not { } user)
        {
            return;
        }

        try
        {
            await using var context = _database.CreateContext();
            var result = await new BookmarkService(context).RemoveAsync(user.Id, projectId);

            if (!result.Success)
            {
                ShowBookmarkMessage(result.Error ?? "Не удалось убрать закладку.", isError: true);
                return;
            }

            await LoadBookmarksAsync();
            ShowBookmarkMessage("Проект убран из закладок.", isError: false);
        }
        catch
        {
            ShowBookmarkMessage("База данных недоступна — закладка не убрана.", isError: true);
        }
    }

    private int _bookmarkMessageVersion;

    /// <summary>Показывает сообщение под закладками и убирает его через 4 секунды.</summary>
    private async void ShowBookmarkMessage(string text, bool isError)
    {
        BookmarkMessage = text;
        BookmarkMessageIsError = isError;

        var version = ++_bookmarkMessageVersion;
        await Task.Delay(TimeSpan.FromSeconds(4));

        if (version == _bookmarkMessageVersion)
        {
            BookmarkMessage = null;
        }
    }

    /// <summary>
    /// Закладки текущего пользователя для левой панели. Если база недоступна,
    /// панель просто остаётся пустой — приложение не падает.
    /// </summary>
    private async Task LoadBookmarksAsync()
    {
        Bookmarks.Clear();

        if (_session.CurrentUser is not { } user)
        {
            return;
        }

        try
        {
            await using var context = _database.CreateContext();
            var bookmarks = new BookmarkService(context);
            var cards = await bookmarks.GetAsync(user.Id);

            foreach (var card in cards)
            {
                Bookmarks.Add(ProjectCardViewModel.FromModel(
                    card,
                    isNew: false,
                    onOpen: projectId => _ = OpenProjectAsync(projectId),
                    onRemoveBookmark: projectId => _ = RemoveBookmarkAsync(projectId)));
            }
        }
        catch
        {
            Bookmarks.Clear();
        }
    }

    private static string ReadVersion()
    {
        var version = typeof(MainWindowViewModel).Assembly.GetName().Version;

        return version is null
            ? "v0.0.0"
            : $"v{version.Major}.{version.Minor}.{version.Build}";
    }
}
