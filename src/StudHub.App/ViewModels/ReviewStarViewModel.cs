using Avalonia.Media;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>
/// Одна звезда в строке критерия отзыва. Оценка хранится в строке критерия,
/// а звезда только показывает, закрашена ли она, и передаёт своё значение.
/// </summary>
public partial class ReviewStarViewModel : ViewModelBase
{
    private static readonly IBrush FilledBrush = new SolidColorBrush(Color.Parse("#E3B341"));
    private static readonly IBrush EmptyBrush = new SolidColorBrush(Color.Parse("#6E7681"));

    private readonly Action<int> _select;

    public ReviewStarViewModel(int value, Action<int> select)
    {
        Value = value;
        _select = select;
        SelectCommand = new RelayCommand(() => _select(Value));
    }

    public int Value { get; }

    public IRelayCommand SelectCommand { get; }

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(Foreground))]
    private bool _isFilled;

    public IBrush Foreground => IsFilled ? FilledBrush : EmptyBrush;
}
