using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>Чипс фильтра по тегу. «Все» сбрасывает фильтр.</summary>
public partial class TagChip : ViewModelBase
{
    private readonly Action<TagChip>? _select;

    public TagChip(string name, Action<TagChip>? select = null)
    {
        Name = name;
        _select = select;
        SelectCommand = new RelayCommand(() => _select?.Invoke(this));
    }

    public string Name { get; }

    public IRelayCommand SelectCommand { get; }

    [ObservableProperty]
    private bool _isSelected;
}
