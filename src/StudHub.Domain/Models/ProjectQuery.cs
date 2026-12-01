namespace StudHub.Domain.Models;

/// <summary>Что пользователь выбрал в шапке витрины.</summary>
public sealed class ProjectQuery
{
    public string? SearchText { get; init; }
    public string? SelectedTag { get; init; }
    public SortMode Sort { get; init; } = SortMode.Newest;
    public int Page { get; init; } = 1;
}