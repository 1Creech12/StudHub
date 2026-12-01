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

    [ObservableProperty]
    private object? _currentPage;

    [ObservableProperty]
    private UserProfileViewModel? _currentUser;

    [ObservableProperty]
    private bool _isShowcaseActive = true;

    [ObservableProperty]
    private bool _isMyProjectsActive;

    public MainWindowViewModel(DatabaseService database, SessionService session)
    {
        _database = database;
        _session = session;

        Showcase = new ShowcaseViewModel(database, Favorites);
        MyProjects = new MyProjectsViewModel(ShowShowcase);
        Login = new LoginViewModel(this);
        CurrentPage = Showcase;

        Favorites.CollectionChanged += (_, _) => OnPropertyChanged(nameof(HasFavorites));

        AppVersion = ReadVersion();

        // Пока база не подключена, сайдбар показывает демо-профиль,
        // чтобы интерфейс был собран целиком. Вход заменит его настоящим.
        CurrentUser = UserProfileViewModel.CreateDemo();

        _ = Showcase.InitializeAsync();
    }

    public ShowcaseViewModel Showcase { get; }

    public MyProjectsViewModel MyProjects { get; }

    public LoginViewModel Login { get; }

    /// <summary>Список избранного в сайдбаре — те же карточки, что на витрине.</summary>
    public ObservableCollection<ProjectCardViewModel> Favorites { get; } = new();

    public bool HasFavorites => Favorites.Count > 0;

    /// <summary>Статус-бар: связь есть. Пока всегда true.</summary>
    public bool IsOnline => true;

    /// <summary>Версия из .csproj (Version=2.0.1).</summary>
    public string AppVersion { get; }

    public string CurrentSectionName => CurrentPage is LoginViewModel
        ? "Вход"
        : IsMyProjectsActive ? "Мои проекты" : "Витрина";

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
            CurrentPage = Showcase;
            IsShowcaseActive = true;
            IsMyProjectsActive = false;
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
    private void ShowMyProjects()
    {
        IsShowcaseActive = false;
        IsMyProjectsActive = true;
        CurrentPage = MyProjects;
    }

    [RelayCommand]
    private void SignOut()
    {
        _session.SignOut();
        _user = null;
        CurrentUser = null;
        IsShowcaseActive = true;
        IsMyProjectsActive = false;
        CurrentPage = Showcase;
    }

    private static string ReadVersion()
    {
        var version = typeof(MainWindowViewModel).Assembly.GetName().Version;

        return version is null
            ? "v0.0.0"
            : $"v{version.Major}.{version.Minor}.{version.Build}";
    }
}
