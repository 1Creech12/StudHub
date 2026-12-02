using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.Data.Services;

namespace StudHub.App.ViewModels;

/// <summary>
/// Вход по логину и паролю. Формы регистрации нет: аккаунт создаёт
/// администратор и передаёт логин и пароль лично.
/// </summary>
public partial class LoginViewModel : ViewModelBase
{
    private readonly MainWindowViewModel _shell;

    [ObservableProperty]
    private string _login = string.Empty;

    [ObservableProperty]
    private string _password = string.Empty;

    [ObservableProperty]
    private string? _error;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(PasswordChar))]
    private bool _isPasswordVisible;

    [ObservableProperty]
    private bool _isBusy;

    /// <summary>Символ маски; пустой символ показывает пароль открытым.</summary>
    public char PasswordChar => IsPasswordVisible ? '\0' : '●';

    public LoginViewModel(MainWindowViewModel shell)
    {
        _shell = shell;
    }

    [RelayCommand]
    private void TogglePasswordVisibility()
    {
        IsPasswordVisible = !IsPasswordVisible;
    }

    [RelayCommand]
    private async Task SignInAsync()
    {
        if (IsBusy)
        {
            return;
        }

        Error = null;
        IsBusy = true;

        try
        {
            var result = await _shell.SignInAsync(Login, Password);

            if (!result.Success)
            {
                Error = result.Error;
                return;
            }

            Password = string.Empty;
        }
        catch (Exception)
        {
            // Недоступная БД не должна ронять приложение (раздел 7 ТЗ).
            Error = "База данных недоступна. Проверьте подключение и нажмите «Войти» ещё раз.";
        }
        finally
        {
            IsBusy = false;
        }
    }
}
