using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using StudHub.App.Services;
using StudHub.Data;
using StudHub.Data.Services;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>
/// Витрина: поле поиска (текст уходит в <see cref="ProjectService"/>),
/// фильтр по тегу, четыре сортировки (ФТ-6 – ФТ-8) и постраничная
/// загрузка кнопкой «Показать ещё». Все данные берутся из базы.
/// </summary>
public partial class ShowcaseViewModel : ViewModelBase
{
    private static readonly TimeSpan NewPeriod = TimeSpan.FromDays(14);

    /// <summary>
    /// Постоянный набор фильтров витрины. Показываются всегда, даже если
    /// проектов с таким тегом нет или база недоступна.
    /// </summary>
    private static readonly string[] FilterTags =
    {
        "РПО", "КГиД", "ЭпК", "Мобильное", "Веб", "Десктоп"
    };

    private readonly DatabaseService _database;

    private int _page = 1;
    private int _totalCount;

    private IReadOnlyList<string> _allTags = Array.Empty<string>();
    private bool _suppressSearchReload;

    [ObservableProperty]
    private string _searchText = string.Empty;

    [ObservableProperty]
    private IReadOnlyList<string> _selectedTags = Array.Empty<string>();

    [ObservableProperty]
    private SortOption _selectedSort;

    [ObservableProperty]
    private bool _isLoading;

    [ObservableProperty]
    private bool _hasMore;

    [ObservableProperty]
    private string? _error;

    [ObservableProperty]
    private bool _hasTagSuggestions;

    public ShowcaseViewModel(DatabaseService database)
    {
        _database = database;
        _selectedSort = SortOptions[0];

        BuildTags();
    }

    /// <summary>Экран просит открыть карточку проекта; подписывается MainWindow.</summary>
    public event Action<int>? ProjectOpenRequested;

    public ObservableCollection<ProjectCardViewModel> Projects { get; } = new();

    public ObservableCollection<TagChip> Tags { get; } = new();

    /// <summary>Подсказки тегов в поле поиска. Список меняется по мере ввода.</summary>
    public ObservableCollection<TagChip> TagSuggestions { get; } = new();

    public IReadOnlyList<SortOption> SortOptions { get; } = new[]
    {
        new SortOption("Сначала новые", SortMode.Newest),
        new SortOption("Самый высокий рейтинг", SortMode.RatingHigh),
        new SortOption("Самый низкий рейтинг", SortMode.RatingLow),
        new SortOption("Больше всего отзывов", SortMode.ReviewsHigh)
    };

    public bool HasProjects => Projects.Count > 0;

    public bool IsEmpty => !IsLoading && Projects.Count == 0;

    public string FoundText => $"Найдено {_totalCount}";

    public string Subtitle => $"{_totalCount} {ProjectWord(_totalCount)} от студентов и преподавателей";

    /// <summary>Загружает витрину после входа. Ошибка не роняет приложение.</summary>
    public async Task InitializeAsync()
    {
        try
        {
            IsLoading = true;
            Error = null;

            var result = await FetchPageAsync(1);
            _allTags = await FetchTagsAsync();

            _page = 1;
            _totalCount = result.Total;
            HasMore = result.HasMore;

            SelectedTags = Array.Empty<string>();
            BuildTags();
            HideTagSuggestions();
            ReplaceProjects(result.Items);
        }
        catch
        {
            ShowLoadError("База данных недоступна — не удалось загрузить проекты.");
        }
        finally
        {
            IsLoading = false;
            RefreshState();
        }
    }

    /// <summary>Первая страница после смены поиска, тега или сортировки.</summary>
    public async Task ReloadAsync()
    {
        try
        {
            IsLoading = true;
            Error = null;

            var result = await FetchPageAsync(1);

            _page = 1;
            _totalCount = result.Total;
            HasMore = result.HasMore;
            ReplaceProjects(result.Items);
        }
        catch
        {
            ShowLoadError("База данных недоступна — не удалось загрузить проекты.");
        }
        finally
        {
            IsLoading = false;
            RefreshState();
        }
    }

    /// <summary>Догружает следующую страницу и добавляет её к текущей сетке.</summary>
    [RelayCommand]
    private async Task LoadMoreAsync()
    {
        if (IsLoading || !HasMore)
        {
            return;
        }

        try
        {
            IsLoading = true;
            Error = null;

            var result = await FetchPageAsync(_page + 1);

            _page++;
            _totalCount = result.Total;
            HasMore = result.HasMore;
            AppendProjects(result.Items);
        }
        catch
        {
            HasMore = false;
            Error = "Не удалось загрузить следующую страницу.";
        }
        finally
        {
            IsLoading = false;
            RefreshState();
        }
    }

    private async Task<(IReadOnlyList<ProjectCardViewModel> Items, int Total, bool HasMore)>
        FetchPageAsync(int pageNumber)
    {
        await using var context = _database.CreateContext();
        var service = new ProjectService(context);

        var page = await service.GetPageAsync(new ProjectQuery
        {
            SearchText = SearchText,
            Sort = SelectedSort.Value,
            Page = pageNumber
        }, SelectedTags);

        var created = await LoadCreatedAtAsync(context, page.Items);
        var items = page.Items.Select(card => CreateCard(card, created)).ToList();

        return (items, page.TotalCount, page.HasMore);
    }

    private async Task<IReadOnlyList<string>> FetchTagsAsync()
    {
        await using var context = _database.CreateContext();
        var service = new ProjectService(context);

        return await service.GetTagsAsync();
    }

    /// <summary>
    /// Даты создания для бейджа «Новое». <see cref="ProjectCard"/> их не
    /// содержит, поэтому берём только id и дату — без полной загрузки проекта.
    /// </summary>
    private static async Task<IReadOnlyDictionary<int, DateTime>> LoadCreatedAtAsync(
        AppDbContext context,
        IReadOnlyList<ProjectCard> cards)
    {
        var ids = cards.Select(card => card.Id).ToList();

        if (ids.Count == 0)
        {
            return new Dictionary<int, DateTime>();
        }

        return await context.Projects
            .AsNoTracking()
            .Where(project => ids.Contains(project.Id))
            .Select(project => new { project.Id, project.CreatedAt })
            .ToDictionaryAsync(row => row.Id, row => row.CreatedAt);
    }

    private ProjectCardViewModel CreateCard(
        ProjectCard card,
        IReadOnlyDictionary<int, DateTime> created)
    {
        var isNew = created.TryGetValue(card.Id, out var at) &&
                    DateTime.UtcNow - at <= NewPeriod;

        return ProjectCardViewModel.FromModel(card, isNew, onOpen: OpenProject);
    }

    private void OpenProject(int projectId) => ProjectOpenRequested?.Invoke(projectId);

    /// <summary>Очищает сетку и показывает сообщение, если база недоступна.</summary>
    private void ShowLoadError(string message)
    {
        Error = message;
        Projects.Clear();
        _totalCount = 0;
        HasMore = false;
        RefreshState();
    }

    private void ReplaceProjects(IEnumerable<ProjectCardViewModel> cards)
    {
        Projects.Clear();

        foreach (var card in cards)
        {
            Projects.Add(card);
        }

        RefreshState();
    }

    private void AppendProjects(IEnumerable<ProjectCardViewModel> cards)
    {
        foreach (var card in cards)
        {
            Projects.Add(card);
        }

        RefreshState();
    }

    private void BuildTags()
    {
        Tags.Clear();
        Tags.Add(new TagChip("Все", SelectTag) { IsSelected = true });

        foreach (var name in FilterTags)
        {
            Tags.Add(new TagChip(name, SelectTag));
        }
    }

    private void SelectTag(TagChip chip)
    {
        if (chip.Name == "Все")
        {
            foreach (var tag in Tags)
            {
                tag.IsSelected = tag.Name == "Все";
            }
        }
        else
        {
            // Несколько тегов складываются по «ИЛИ», «Все» снимается.
            chip.IsSelected = !chip.IsSelected;
            Tags[0].IsSelected = !Tags.Any(tag => tag.Name != "Все" && tag.IsSelected);
        }

        SelectedTags = Tags
            .Where(tag => tag.Name != "Все" && tag.IsSelected)
            .Select(tag => tag.Name)
            .ToList();

        HideTagSuggestions();
        _ = ReloadAsync();
    }

    private void UpdateTagSuggestions(string value)
    {
        TagSuggestions.Clear();

        var query = value.Trim();
        if (query.Length == 0)
        {
            HasTagSuggestions = false;
            return;
        }

        foreach (var name in _allTags
                     .Where(tag => tag.Contains(query, StringComparison.OrdinalIgnoreCase))
                     .OrderBy(tag => tag.StartsWith(query, StringComparison.OrdinalIgnoreCase) ? 0 : 1)
                     .ThenBy(tag => tag)
                     .Take(6))
        {
            TagSuggestions.Add(new TagChip(name, ApplySuggestion));
        }

        HasTagSuggestions = TagSuggestions.Count > 0;
    }

    private void ApplySuggestion(TagChip chip)
    {
        // Подсказка заменяет фильтр по чипу: в поле остаётся один тег.
        foreach (var tag in Tags)
        {
            tag.IsSelected = tag.Name == "Все";
        }

        SelectedTags = Array.Empty<string>();

        _suppressSearchReload = true;
        SearchText = chip.Name;
        _suppressSearchReload = false;

        HideTagSuggestions();
        _ = ReloadAsync();
    }

    private void HideTagSuggestions()
    {
        TagSuggestions.Clear();
        HasTagSuggestions = false;
    }

    private void RefreshState()
    {
        OnPropertyChanged(nameof(HasProjects));
        OnPropertyChanged(nameof(IsEmpty));
        OnPropertyChanged(nameof(FoundText));
        OnPropertyChanged(nameof(Subtitle));
    }

    /// <summary>«1 проект», «2 проекта», «5 проектов».</summary>
    private static string ProjectWord(int count)
    {
        var mod100 = count % 100;
        var mod10 = count % 10;

        if (mod100 is >= 11 and <= 14)
        {
            return "проектов";
        }

        return mod10 switch
        {
            1 => "проект",
            2 or 3 or 4 => "проекта",
            _ => "проектов"
        };
    }

    partial void OnSearchTextChanged(string value)
    {
        if (_suppressSearchReload)
        {
            return;
        }

        UpdateTagSuggestions(value);
        _ = ReloadAsync();
    }

    partial void OnSelectedSortChanged(SortOption value) => _ = ReloadAsync();
}
