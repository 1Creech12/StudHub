using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>Пользовательский тег в форме проекта с кнопкой удаления.</summary>
public partial class ProjectFormTagViewModel : ViewModelBase
{
    private readonly Action<string> _remove;

    public ProjectFormTagViewModel(string text, Action<string> remove)
    {
        Text = text;
        _remove = remove;
        RemoveCommand = new RelayCommand(() => _remove(Text));
    }

    public string Text { get; }

    public IRelayCommand RemoveCommand { get; }
}
