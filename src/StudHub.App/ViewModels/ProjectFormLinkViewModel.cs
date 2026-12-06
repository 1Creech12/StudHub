using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>Ссылка проекта в форме: подпись, адрес и удаление строки.</summary>
public partial class ProjectFormLinkViewModel : ViewModelBase
{
    private static readonly IReadOnlyList<string> Titles = new[]
    {
        "GitHub", "GitLab", "Сайт", "Документация", "Демо"
    };

    private readonly Action<ProjectFormLinkViewModel> _remove;

    public ProjectFormLinkViewModel(
        string title,
        string url,
        Action<ProjectFormLinkViewModel> remove)
    {
        _title = title;
        _url = url;
        _remove = remove;
        RemoveCommand = new RelayCommand(() => _remove(this));
    }

    [ObservableProperty]
    private string _title;

    [ObservableProperty]
    private string _url;

    public IReadOnlyList<string> TitleOptions => Titles;

    public IRelayCommand RemoveCommand { get; }
}
