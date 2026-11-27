using CommunityToolkit.Mvvm.ComponentModel;
using StudHub.Domain.Entities;

namespace StudHub.App.ViewModels;

/// <summary>
/// Корневая ViewModel окна: боковая навигация и текущий экран (раздел 6.3 ТЗ).
/// </summary>
public partial class MainWindowViewModel : ViewModelBase
{
    [ObservableProperty]
    private object? _currentPage;

    [ObservableProperty]
    private User? _currentUser;

    public ShowcaseViewModel Showcase { get; }

    public MainWindowViewModel()
    {
        Showcase = new ShowcaseViewModel();
        CurrentPage = Showcase;
    }

    public bool IsAuthenticated => CurrentUser is not null;

    /// <summary>Раздел администрирования виден только администратору.</summary>
    public bool IsAdmin => CurrentUser?.Role == Domain.Enums.UserRole.Admin;

    public bool IsTeacherOrAdmin =>
        CurrentUser?.Role is Domain.Enums.UserRole.Teacher or Domain.Enums.UserRole.Admin;
}
