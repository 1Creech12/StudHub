using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>Вкладки экрана «Мои проекты».</summary>
public enum MyProjectsSection
{
    Projects,
    Reviews,
    Favorites
}

/// <summary>
/// «Мои проекты»: собственные работы автора, отзывы, которые он оставил
/// другим проектам, и избранное. Данные берутся из <see cref="ProjectService"/>,
/// <see cref="ReviewService"/> и <see cref="FavoriteService"/>; App только
/// раскладывает их по вкладкам.
/// </summary>
public partial class MyProjectsViewModel : ViewModelBase
{
    private readonly DatabaseService _database;
    private readonly SessionService _session;

    [ObservableProperty]
    private MyProjectsSection _activeSection = MyProjectsSection.Projects;

    [ObservableProperty]
    private bool _isLoading;

    [ObservableProperty]
    private string? _error;

    public MyProjectsViewModel(DatabaseService database, SessionService session)
    {
        _database = database;
        _session = session;
    }

    /// <summary>Экран просит открыть карточку проекта; подписывается MainWindow.</summary>
    public event Action<int>? ProjectOpenRequested;

    /// <summary>Автор просит создать новый проект.</summary>
    public event Action? ProjectCreateRequested;

    /// <summary>Автор просит изменить свой проект.</summary>
    public event Action<int>? ProjectEditRequested;

    public ObservableCollection<ProjectCardViewModel> Projects { get; } = new();

    public ObservableCollection<ReviewRowViewModel> Reviews { get; } = new();

    public ObservableCollection<ProjectCardViewModel> Favorites { get; } = new();

    public int ProjectsCount => Projects.Count;

    public int ReviewsCount => Reviews.Count;

    public int FavoritesCount => Favorites.Count;

    public bool IsProjectsSection => ActiveSection == MyProjectsSection.Projects;

    public bool IsReviewsSection => ActiveSection == MyProjectsSection.Reviews;

    public bool IsFavoritesSection => ActiveSection == MyProjectsSection.Favorites;

    public bool HasError => !string.IsNullOrWhiteSpace(Error);

    /// <summary>Пустое состояние показывается только на открытой вкладке.</summary>
    public bool ShowProjectsEmpty =>
        IsProjectsSection && !IsLoading && !HasError && Projects.Count == 0;

    public bool ShowReviewsEmpty =>
        IsReviewsSection && !IsLoading && !HasError && Reviews.Count == 0;

    public bool ShowFavoritesEmpty =>
        IsFavoritesSection && !IsLoading && !HasError && Favorites.Count == 0;

    /// <summary>Загружает проекты, отзывы и избранное текущего пользователя.</summary>
    public async Task InitializeAsync()
    {
        if (_session.CurrentUser is not { } user)
        {
            return;
        }

        try
        {
            IsLoading = true;
            Error = null;

            await using var context = _database.CreateContext();

            var projects = await new ProjectService(context).GetByAuthorAsync(user.Id);
            var reviews = await new ReviewService(context).GetByUserAsync(user.Id);
            var favorites = await new FavoriteService(context).GetAsync(user.Id);

            Replace(
                Projects,
                projects.Select(card => ProjectCardViewModel.FromModel(
                    card,
                    isNew: false,
                    isOwner: true,
                    onOpen: OpenProject,
                    onEdit: projectId => ProjectEditRequested?.Invoke(projectId))));

            Replace(Reviews, reviews.Select(review => new ReviewRowViewModel(review)));

            Replace(
                Favorites,
                favorites.Select(card => ProjectCardViewModel.FromModel(
                    card,
                    isNew: false,
                    onOpen: OpenProject)));
        }
        catch
        {
            Projects.Clear();
            Reviews.Clear();
            Favorites.Clear();
            Error = "База данных недоступна — не удалось загрузить проекты и отзывы.";
        }
        finally
        {
            IsLoading = false;
            RefreshState();
        }
    }

    private void OpenProject(int projectId) => ProjectOpenRequested?.Invoke(projectId);

    [RelayCommand]
    private void CreateProject() => ProjectCreateRequested?.Invoke();

    [RelayCommand]
    private void ShowProjects() => ActiveSection = MyProjectsSection.Projects;

    [RelayCommand]
    private void ShowReviews() => ActiveSection = MyProjectsSection.Reviews;

    [RelayCommand]
    private void ShowFavorites() => ActiveSection = MyProjectsSection.Favorites;

    partial void OnActiveSectionChanged(MyProjectsSection value) => RefreshState();

    partial void OnErrorChanged(string? value) => RefreshState();

    private static void Replace<T>(ObservableCollection<T> target, IEnumerable<T> items)
    {
        target.Clear();

        foreach (var item in items)
        {
            target.Add(item);
        }
    }

    private void RefreshState()
    {
        OnPropertyChanged(nameof(ProjectsCount));
        OnPropertyChanged(nameof(ReviewsCount));
        OnPropertyChanged(nameof(FavoritesCount));
        OnPropertyChanged(nameof(IsProjectsSection));
        OnPropertyChanged(nameof(IsReviewsSection));
        OnPropertyChanged(nameof(IsFavoritesSection));
        OnPropertyChanged(nameof(HasError));
        OnPropertyChanged(nameof(ShowProjectsEmpty));
        OnPropertyChanged(nameof(ShowReviewsEmpty));
        OnPropertyChanged(nameof(ShowFavoritesEmpty));
    }
}
