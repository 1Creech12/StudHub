using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>Чипс выбора категории или типа приложения в форме проекта.</summary>
public partial class ProjectFormChipViewModel : ViewModelBase
{
    private readonly Action<ProjectFormChipViewModel> _select;

    public ProjectFormChipViewModel(
        string name,
        string value,
        Action<ProjectFormChipViewModel> select)
    {
        Name = name;
        Value = value;
        _select = select;
        SelectCommand = new RelayCommand(() => _select(this));
    }

    public string Name { get; }

    /// <summary>Значение для <c>ProjectInput.Category</c> или <c>AppType</c>.</summary>
    public string Value { get; }

    public IRelayCommand SelectCommand { get; }

    [ObservableProperty]
    private bool _isSelected;
}
