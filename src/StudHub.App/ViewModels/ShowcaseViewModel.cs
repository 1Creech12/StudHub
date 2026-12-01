using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using StudHub.App.Services;
using StudHub.Data;
using StudHub.Domain.Entities;

namespace StudHub.App.ViewModels;

/// <summary>
/// Витрина: поиск, фильтр по тегу и четыре сортировки (ФТ-6 – ФТ-8).
/// Сначала показываем демо-набор, затем пытаемся заменить его данными из БД.
/// </summary>
public partial class ShowcaseViewModel : ViewModelBase
{
    private const int PageSize = 24;
    private static readonly TimeSpan NewPeriod = TimeSpan.FromDays(14);

    private readonly DatabaseService? _database;
    private readonly ObservableCollection<ProjectCardViewModel> _favorites;
    private readonly IReadOnlyList<DemoProject> _demoProjects;
    private readonly List<ProjectCardViewModel> _demoFavorites = new();

    private int _totalCount;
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

    public string FoundText => $"Найдено {Projects.Count}";

    public string Subtitle => IsDemo
        ? "Демонстрационные данные — база недоступна"
        : $"{_totalCount} {ProjectWord(_totalCount)} от студентов и преподавателей";

    /// <summary>Пробует загрузить настоящую витрину. Ошибка не роняет экран.</summary>
    public async Task InitializeAsync()
    {
        if (_database is null)
        {
            return;
        }

        try
        {
            IsLoading = true;

            await using var context = _database.CreateContext();

            var page = await LoadPageAsync(context);
            var tags = await context.Tags
                .AsNoTracking()
                .Select(tag => tag.Name)
                .OrderBy(name => name)
                .ToListAsync();

            IsDemo = false;
            _totalCount = page.Total;

            // Демо-избранное не должно переезжать в настоящую витрину.
            RemoveDemoFavorites();

            SelectedTag = null;
            BuildTags(tags);
            ReplaceProjects(page.Items);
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

    /// <summary>Перечитывает страницу после смены поиска, тега или сортировки.</summary>
    public async Task ReloadAsync()
    {
        if (IsDemo || _database is null)
        {
            ApplyDemoFilter();
            return;
        }

        try
        {
            IsLoading = true;

            await using var context = _database.CreateContext();

            var page = await LoadPageAsync(context);

            _totalCount = page.Total;
            ReplaceProjects(page.Items);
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

    [RelayCommand]
    private Task RefreshAsync() => InitializeAsync();

    /// <summary>Одна страница витрины с учётом поиска, тега и сортировки.</summary>
    private async Task<(IReadOnlyList<ProjectCardViewModel> Items, int Total)> LoadPageAsync(
        AppDbContext context)
    {
        IQueryable<Project> query = context.Projects
            .AsNoTracking()
            .Where(project => !project.IsDeleted);

        if (!string.IsNullOrWhiteSpace(SearchText))
        {
            var text = SearchText.Trim();
            query = query.Where(project =>
                project.Title.Contains(text) ||
                project.ShortDescription.Contains(text));
        }

        if (!string.IsNullOrWhiteSpace(SelectedTag))
        {
            var tag = SelectedTag;
            query = query.Where(project =>
                project.ProjectTags.Any(link => link.Tag.Name == tag));
        }

        query = SelectedSort.Value switch
        {
            SortMode.RatingHigh => query
                .OrderByDescending(project => project.Rating)
                .ThenByDescending(project => project.CreatedAt),

            SortMode.RatingLow => query
                .OrderBy(project => project.Rating)
                .ThenByDescending(project => project.CreatedAt),

            SortMode.ReviewsHigh => query
                .OrderByDescending(project => project.ReviewsCount)
                .ThenByDescending(project => project.CreatedAt),

            _ => query
                .OrderByDescending(project => project.CreatedAt)
        };

        var total = await query.CountAsync();

        var rows = await query
            .Take(PageSize)
            .Select(project => new ProjectSummary
            {
                Id = project.Id,
                Title = project.Title,
                ShortDescription = project.ShortDescription,
                CoverImage = project.CoverImage,
                Tags = project.ProjectTags.Select(link => link.Tag.Name).ToList(),
                Rating = project.Rating,
                ReviewsCount = project.ReviewsCount,
                AuthorAvatarUrl = project.Author.AvatarUrl,
                AuthorName = project.Author.Name,
                IsVerified = project.IsVerified,
                CreatedAt = project.CreatedAt
            })
            .ToListAsync();

        var cards = rows
            .Select(summary => CreateCard(summary))
            .ToList();

        return (cards, total);
    }

    private ProjectCardViewModel CreateCard(ProjectSummary summary)
    {
        var isNew = summary.CreatedAt != default &&
                    DateTime.UtcNow - summary.CreatedAt <= NewPeriod;

        var viewModel = ProjectCardViewModel.FromModel(summary, isNew, ToggleFavorite);
        viewModel.IsFavorite = _favorites.Any(favorite => favorite.Id == viewModel.Id);

        return viewModel;
    }

    private void LoadDemo()
    {
        IsDemo = true;
        ApplyDemoFilter();
        SeedFavorites();
    }

    private void ApplyDemoFilter()
    {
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

        Projects.Clear();

        foreach (var demo in query)
        {
            var viewModel = ProjectCardViewModel.FromModel(demo.Card, demo.IsNew, ToggleFavorite);
            viewModel.IsFavorite = _favorites.Any(favorite => favorite.Id == viewModel.Id);
            Projects.Add(viewModel);
        }

        _totalCount = _demoProjects.Count;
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
