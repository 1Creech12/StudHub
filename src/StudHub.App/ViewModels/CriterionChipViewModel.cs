namespace StudHub.App.ViewModels;

/// <summary>Чипс оценки по критерию в строке отзыва: «Постановка 5».</summary>
public sealed class CriterionChipViewModel
{
    public CriterionChipViewModel(string label, int score)
    {
        Label = label;
        Score = score;
    }

    public string Label { get; }

    public int Score { get; }

    public string Text => $"{Label} {Score}";
}
