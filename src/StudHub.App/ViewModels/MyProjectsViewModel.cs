using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>
/// Заглушка раздела «Мои проекты»: данных пока нет, поэтому показываем
/// пустое состояние и возврат на витрину.
/// </summary>
public partial class MyProjectsViewModel : ViewModelBase
{
    private readonly Action _goToShowcase;

    public MyProjectsViewModel(Action goToShowcase)
    {
        _goToShowcase = goToShowcase;
    }

    [RelayCommand]
    private void GoToShowcase() => _goToShowcase();
}
