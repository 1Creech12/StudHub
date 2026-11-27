using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;

namespace StudHub.App.ViewModels;

/// <summary>
/// Витрина: поиск по названию и описанию, фильтр по тегу, сортировка
/// «новые» / «по рейтингу» (ФТ-6 – ФТ-8).
/// </summary>
public partial class ShowcaseViewModel : ViewModelBase
{
    [ObservableProperty]
    private string _searchText = string.Empty;

    [ObservableProperty]
    private string? _selectedTag;

    [ObservableProperty]
    private string _sortMode = "Новые";

    public ObservableCollection<string> Tags { get; } = new();

    public ObservableCollection<ProjectCardViewModel> Projects { get; } = new();

    public ObservableCollection<string> SortModes { get; } = new() { "Новые", "По рейтингу" };
}
