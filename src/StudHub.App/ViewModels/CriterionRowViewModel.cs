using System.Globalization;

namespace StudHub.App.ViewModels;

/// <summary>Средний балл по одному критерию в правом блоке рейтинга.</summary>
public sealed class CriterionRowViewModel
{
    public CriterionRowViewModel(string label, double value)
    {
        Label = label;
        ValueText = value.ToString("0.0", CultureInfo.InvariantCulture);
    }

    public string Label { get; }

    public string ValueText { get; }
}
