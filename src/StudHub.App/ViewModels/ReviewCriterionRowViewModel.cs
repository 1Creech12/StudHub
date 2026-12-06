using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;

namespace StudHub.App.ViewModels;

/// <summary>
/// Строка критерия в форме отзыва: название, подсказка, пять звёзд и
/// подпись выбранной оценки. Соответствует одному полю <c>ReviewInput</c>.
/// </summary>
public partial class ReviewCriterionRowViewModel : ViewModelBase
{
    private static readonly string[] ScoreLabels =
    {
        "—",
        "1 — плохо",
        "2 — слабо",
        "3 — нормально",
        "4 — хорошо",
        "5 — отлично"
    };

    private readonly Action _changed;

    public ReviewCriterionRowViewModel(string name, string hint, Action changed)
    {
        Name = name;
        Hint = hint;
        _changed = changed;

        for (var value = 1; value <= 5; value++)
        {
            Stars.Add(new ReviewStarViewModel(value, SetScore));
        }
    }

    public string Name { get; }

    public string Hint { get; }

    public ObservableCollection<ReviewStarViewModel> Stars { get; } = new();

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ScoreText))]
    [NotifyPropertyChangedFor(nameof(HasScore))]
    private int _score;

    public string ScoreText => ScoreLabels[Math.Clamp(Score, 0, 5)];

    public bool HasScore => Score > 0;

    /// <summary>Значение для <c>ReviewInput</c>; 0 — критерий ещё не оценён.</summary>
    public void SetScore(int value)
    {
        if (value is < 1 or > 5)
        {
            return;
        }

        Score = value;
    }

    partial void OnScoreChanged(int value)
    {
        foreach (var star in Stars)
        {
            star.IsFilled = star.Value <= value;
        }

        _changed();
    }
}
