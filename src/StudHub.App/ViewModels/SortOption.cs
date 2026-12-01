using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>Один пункт выпадающего списка сортировки.</summary>
public sealed class SortOption
{
    public SortOption(string label, SortMode value)
    {
        Label = label;
        Value = value;
    }

    public string Label { get; }

    public SortMode Value { get; }
}
