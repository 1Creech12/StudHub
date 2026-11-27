using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Entities;

namespace StudHub.App.ViewModels;

/// <summary>
/// Корневая ViewModel окна: боковая навигация и текущий экран (раздел 6.3 ТЗ).
/// </summary>
public partial class MainWindowViewModel : ViewModelBase
{
    private readonly DatabaseService _database;
    private readonly SessionService _session;

    [ObservableProperty]
    private object? _currentPage;

    [ObservableProperty]
    private User? _currentUser;

    public ShowcaseViewModel Showcase { get; }

    public LoginViewModel Login { get; }

    public MainWindowViewModel(DatabaseService database, SessionService session)
    {
        _database = database;
        _session = session;

        Showcase = new ShowcaseViewModel();
        Login = new LoginViewModel(this);
        CurrentPage = Showcase;
    }

    public bool IsAuthenticated => CurrentUser is not null;

    /// <summary>Раздел администрирования виден только администратору.</summary>
    public bool IsAdmin => CurrentUser?.Role == Domain.Enums.UserRole.Admin;

    public bool IsTeacherOrAdmin =>
        CurrentUser?.Role is Domain.Enums.UserRole.Teacher or Domain.Enums.UserRole.Admin;

    /// <summary>Администратор выдал временный пароль — просим сменить его.</summary>
    public bool MustChangePassword => CurrentUser?.MustChangePassword == true;

    partial void OnCurrentUserChanged(User? value)
    {
        OnPropertyChanged(nameof(IsAuthenticated));
        OnPropertyChanged(nameof(IsAdmin));
        OnPropertyChanged(nameof(IsTeacherOrAdmin));
        OnPropertyChanged(nameof(MustChangePassword));
    }

    /// <summary>Вход: проверка логина и пароля, затем переход на витрину.</summary>
    public async Task<OperationResult<User>> SignInAsync(string login, string password)
    {
        await using var context = _database.CreateContext();
        var accounts = new AccountService(context);

        var result = await accounts.SignInAsync(login, password);

        if (result is { Success: true, Value: not null })
        {
            _session.SignIn(result.Value);
            CurrentUser = result.Value;
            CurrentPage = Showcase;
        }

        return result;
    }

    [RelayCommand]
    private void ShowLogin() => CurrentPage = Login;

    [RelayCommand]
    private void ShowShowcase() => CurrentPage = Showcase;

    [RelayCommand]
    private void SignOut()
    {
        _session.SignOut();
        CurrentUser = null;
        CurrentPage = Showcase;
    }
}
