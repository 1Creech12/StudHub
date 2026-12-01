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
/// Витрина: поиск, фильтр по тегу, четыре сортировки (ФТ-6 – ФТ-8)
/// и постраничная загрузка кнопкой «Показать ещё».
/// Данные берёт из <see cref="ProjectService"/>, а пока база недоступна
/// показывает демо-набор, чтобы экран не пустовал.
/// </summary>
public partial class ShowcaseViewModel : ViewModelBase
{
    private const int DemoPageSize = 6;
    private static readonly TimeSpan NewPeriod = TimeSpan.FromDays(14);

    private readonly DatabaseService? _database;
    private readonly ObservableCollection<ProjectCardViewModel> _favorites;
    private readonly IReadOnlyList<DemoProject> _demoProjects;
    private readonly List<ProjectCardViewModel> _demoFavorites = new();

    private int _page = 1;
    private int _totalCount;
    private int _demoVisibleCount = DemoPageSize;
    private bool _favoritesSeeded;

    [ObservableProperty]
    private string _searchText = string.Empty;

    [ObservableProperty]
    private string? _selectedTag;

    [ObservableProperty]
    private SortOption _selectedSort;

    [ObservableProperty]
    private bool _isLoading;

    [ObservableProperty]
    private bool _hasMore;

    [ObservableProperty]
    private bool _isDemo;

    [ObservableProperty]
    private string? _error;

    public ShowcaseViewModel()
        : this(null, null)
    {
    }

    public ShowcaseViewModel(
        DatabaseService? database,
        ObservableCollection<ProjectCardViewModel>? favorites)
    {
        _database = database;
        _favorites = favorites ?? new ObservableCollection<ProjectCardViewModel>();
        _demoProjects = DemoProjects.Create();
        _selectedSort = SortOptions[0];

        BuildTags(_demoProjects.SelectMany(p => p.Card.Tags));
        LoadDemo();
    }

    public ObservableCollection<ProjectCardViewModel> Projects { get; } = new();

    public ObservableCollection<TagChip> Tags { get; } = new();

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

    public string Subtitle => IsDemo
        ? "Демонстрационные данные — база недоступна"
        : $"{_totalCount} {ProjectWord(_totalCount)} от студентов и преподавателей";

    /// <summary>Первый экран витрины. Ошибка не роняет приложение.</summary>
    public async Task InitializeAsync()
    {
        if (_database is null)
        {
            return;
        }

        try
        {
            IsLoading = true;

            var result = await FetchPageAsync(1);
            var tags = await FetchTagsAsync();

            IsDemo = false;
            _page = 1;
            _totalCount = result.Total;
            HasMore = result.HasMore;

            // Демо-избранное не должно переезжать в настоящую витрину.
            RemoveDemoFavorites();

            SelectedTag = null;
            BuildTags(tags);
            ReplaceProjects(result.Items);
        }
        catch
        {
            IsDemo = true;
            LoadDemo();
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
        if (IsDemo || _database is null)
        {
            ApplyDemoFilter(resetPaging: true);
            return;
        }

        try
        {
            IsLoading = true;

            var result = await FetchPageAsync(1);

            _page = 1;
            _totalCount = result.Total;
            HasMore = result.HasMore;
            ReplaceProjects(result.Items);
        }
        catch
        {
            Error = "База данных недоступна — показаны демонстрационные данные.";
            IsDemo = true;
            LoadDemo();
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

        if (IsDemo)
        {
            _demoVisibleCount += DemoPageSize;
            ApplyDemoFilter();
            return;
        }

        try
        {
            IsLoading = true;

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
        await using var context = _database!.CreateContext();
        var service = new ProjectService(context);

        var page = await service.GetPageAsync(new ProjectQuery
        {
            SearchText = SearchText,
            SelectedTag = SelectedTag,
            Sort = SelectedSort.Value,
            Page = pageNumber
        });

        var created = await LoadCreatedAtAsync(context, page.Items);
        var items = page.Items.Select(card => CreateCard(card, created)).ToList();

        return (items, page.TotalCount, page.HasMore);
    }

    private async Task<IReadOnlyList<string>> FetchTagsAsync()
    {
        await using var context = _database!.CreateContext();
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

        var viewModel = ProjectCardViewModel.FromModel(card, isNew, ToggleFavorite);
        viewModel.IsFavorite = _favorites.Any(favorite => favorite.Id == viewModel.Id);

        return viewModel;
    }

    private void LoadDemo()
    {
        IsDemo = true;
        ApplyDemoFilter(resetPaging: true);
        SeedFavorites();
    }

    private void ApplyDemoFilter(bool resetPaging = false)
    {
        if (resetPaging)
        {
            _demoVisibleCount = DemoPageSize;
        }

        IEnumerable<DemoProject> query = _demoProjects;

        if (!string.IsNullOrWhiteSpace(SearchText))
        {
            var text = SearchText.Trim();
            query = query.Where(project =>
                project.Card.Title.Contains(text, StringComparison.OrdinalIgnoreCase) ||
                project.Card.ShortDescription.Contains(text, StringComparison.OrdinalIgnoreCase));
        }

        if (!string.IsNullOrWhiteSpace(SelectedTag))
        {
            query = query.Where(project =>
                project.Card.Tags.Contains(SelectedTag, StringComparer.OrdinalIgnoreCase));
        }

        query = SelectedSort.Value switch
        {
            SortMode.RatingHigh => query
                .OrderByDescending(project => project.Card.Rating)
                .ThenByDescending(project => project.Card.Id),

            SortMode.RatingLow => query
                .OrderBy(project => project.Card.Rating)
                .ThenByDescending(project => project.Card.Id),

            SortMode.ReviewsHigh => query
                .OrderByDescending(project => project.Card.ReviewsCount)
                .ThenByDescending(project => project.Card.Id),

            _ => query
                .OrderByDescending(project => project.Card.Id)
        };

        var filtered = query.ToList();

        Projects.Clear();

        foreach (var demo in filtered.Take(_demoVisibleCount))
        {
            var viewModel = ProjectCardViewModel.FromModel(demo.Card, demo.IsNew, ToggleFavorite);
            viewModel.IsFavorite = _favorites.Any(favorite => favorite.Id == viewModel.Id);
            Projects.Add(viewModel);
        }

        _totalCount = filtered.Count;
        HasMore = _demoVisibleCount < filtered.Count;
        RefreshState();
    }

    /// <summary>Первый запуск без базы: два избранных, чтобы сайдбар был собран.</summary>
    private void SeedFavorites()
    {
        if (_favoritesSeeded)
        {
            return;
        }

        _favoritesSeeded = true;

        foreach (var demo in _demoProjects.Take(2))
        {
            var card = ProjectCardViewModel.FromModel(demo.Card, demo.IsNew, ToggleFavorite);
            card.IsFavorite = true;
            _favorites.Add(card);
            _demoFavorites.Add(card);
        }
    }

    private void RemoveDemoFavorites()
    {
        foreach (var favorite in _demoFavorites)
        {
            _favorites.Remove(favorite);
        }

        _demoFavorites.Clear();
        _favoritesSeeded = false;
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

    private void BuildTags(IEnumerable<string> names)
    {
        Tags.Clear();
        Tags.Add(new TagChip("Все", SelectTag) { IsSelected = true });

        foreach (var name in names
                     .Distinct(StringComparer.OrdinalIgnoreCase)
                     .OrderBy(value => value))
        {
            Tags.Add(new TagChip(name, SelectTag));
        }
    }

    private void SelectTag(TagChip chip)
    {
        foreach (var tag in Tags)
        {
            tag.IsSelected = ReferenceEquals(tag, chip);
        }

        SelectedTag = chip.Name == "Все" ? null : chip.Name;
        _ = ReloadAsync();
    }

    private void ToggleFavorite(ProjectCardViewModel card)
    {
        card.IsFavorite = !card.IsFavorite;

        var existing = _favorites.FirstOrDefault(favorite => favorite.Id == card.Id);

        if (card.IsFavorite)
        {
            if (existing is null)
            {
                _favorites.Add(card);
            }
        }
        else if (existing is not null)
        {
            _favorites.Remove(existing);
        }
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

    partial void OnSearchTextChanged(string value) => _ = ReloadAsync();

    partial void OnSelectedSortChanged(SortOption value) => _ = ReloadAsync();
}
