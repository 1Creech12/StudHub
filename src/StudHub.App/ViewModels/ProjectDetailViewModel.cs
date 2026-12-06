using System.Collections.ObjectModel;
using System.Globalization;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Enums;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>Вкладки карточки проекта.</summary>
public enum ProjectDetailSection
{
    Description,
    Reviews,
    Comments
}

/// <summary>
/// Экран карточки проекта: шапка, описание, отзывы, комментарии, рейтинг
/// и блок «О проекте». Данные берутся из <see cref="ProjectService"/>,
/// <see cref="ReviewService"/>, <see cref="CommentService"/> и
/// <see cref="FavoriteService"/>; App только раскладывает их по блокам.
/// </summary>
public partial class ProjectDetailViewModel : ViewModelBase
{
    private static readonly IBrush FavoriteOnBrush = new SolidColorBrush(Color.Parse("#E3B341"));
    private static readonly IBrush FavoriteOffBrush = new SolidColorBrush(Color.Parse("#8B949E"));

    private readonly DatabaseService _database;
    private readonly SessionService _session;
    private readonly int _projectId;
    private readonly Action _goBack;

    private IReadOnlyList<string> _tags = Array.Empty<string>();
    private IReadOnlyList<ProjectLinkViewModel> _links = Array.Empty<ProjectLinkViewModel>();
    private IReadOnlyList<RatingBarViewModel> _ratingBars = Array.Empty<RatingBarViewModel>();
    private IReadOnlyList<CriterionRowViewModel> _criteria = Array.Empty<CriterionRowViewModel>();

    private Bitmap? _coverBitmap;
    private bool _coverBitmapLoaded;

    private Bitmap? _authorAvatarBitmap;
    private bool _authorAvatarBitmapLoaded;

    [ObservableProperty]
    private bool _isLoading;

    [ObservableProperty]
    private string? _error;

    [ObservableProperty]
    private ProjectDetailSection _activeSection = ProjectDetailSection.Description;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasOverlay))]
    [NotifyPropertyChangedFor(nameof(HasReviewEditor))]
    private ReviewEditorViewModel? _reviewEditor;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasOverlay))]
    [NotifyPropertyChangedFor(nameof(HasCommentEditor))]
    private CommentEditorViewModel? _commentEditor;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(Subtitle))]
    [NotifyPropertyChangedFor(nameof(CoverLetter))]
    private string _title = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasDescription))]
    private string _fullDescription = string.Empty;

    [ObservableProperty]
    private string _shortDescription = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CoverBitmap))]
    [NotifyPropertyChangedFor(nameof(HasCover))]
    private byte[]? _coverImage;

    [ObservableProperty]
    private bool _isVerified;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(AuthorInitials))]
    [NotifyPropertyChangedFor(nameof(AuthorAvatarBrush))]
    [NotifyPropertyChangedFor(nameof(ShowAuthorRole))]
    private string _authorName = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(AuthorAvatarBitmap))]
    [NotifyPropertyChangedFor(nameof(HasAuthorAvatar))]
    private string? _authorAvatarUrl;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ShowAuthorRole))]
    private string _authorRoleText = string.Empty;

    [ObservableProperty]
    private string _createdDateText = string.Empty;

    [ObservableProperty]
    private string _publishedDateText = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(RatingText))]
    [NotifyPropertyChangedFor(nameof(HasRating))]
    [NotifyPropertyChangedFor(nameof(FilledStarsText))]
    [NotifyPropertyChangedFor(nameof(EmptyStarsText))]
    private double _rating;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ReviewsCountText))]
    private int _reviewsCount;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(PrimaryActionText))]
    private bool _isOwner;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(FavoriteGlyph))]
    [NotifyPropertyChangedFor(nameof(FavoriteToolTip))]
    [NotifyPropertyChangedFor(nameof(FavoriteForeground))]
    private bool _isFavorite;

    [ObservableProperty]
    private bool _isFavoriteBusy;

    [ObservableProperty]
    private string _stackText = "—";

    public ProjectDetailViewModel(
        DatabaseService database,
        SessionService session,
        int projectId,
        string sourceName,
        Action goBack)
    {
        _database = database;
        _session = session;
        _projectId = projectId;
        SourceName = string.IsNullOrWhiteSpace(sourceName) ? "Витрина" : sourceName;
        _goBack = goBack;
    }

    /// <summary>Раздел, из которого открыли карточку — для хлебной крошки.</summary>
    public string SourceName { get; }

    /// <summary>Автор просит открыть форму редактирования; подписывается MainWindow.</summary>
    public event Action? EditRequested;

    public ObservableCollection<ProjectReviewViewModel> Reviews { get; } = new();

    public ObservableCollection<ProjectCommentViewModel> Comments { get; } = new();

    public IReadOnlyList<string> Tags => _tags;

    public IReadOnlyList<ProjectLinkViewModel> Links => _links;

    public IReadOnlyList<RatingBarViewModel> RatingBars => _ratingBars;

    public IReadOnlyList<CriterionRowViewModel> Criteria => _criteria;

    public bool HasError => !string.IsNullOrWhiteSpace(Error);

    /// <summary>Поверх карточки открыта форма отзыва или комментария.</summary>
    public bool HasOverlay => ReviewEditor is not null || CommentEditor is not null;

    public bool HasReviewEditor => ReviewEditor is not null;

    public bool HasCommentEditor => CommentEditor is not null;

    /// <summary>Данные загружены — можно показывать карточку.</summary>
    public bool IsLoaded => !IsLoading && !HasError;

    public string Subtitle => string.IsNullOrWhiteSpace(Title)
        ? SourceName
        : $"{SourceName} / {Title}";

    public bool HasDescription => !string.IsNullOrWhiteSpace(FullDescription);

    public bool HasTags => _tags.Count > 0;

    public bool HasLinks => _links.Count > 0;

    public bool IsDescriptionTab => ActiveSection == ProjectDetailSection.Description;

    public bool IsReviewsTab => ActiveSection == ProjectDetailSection.Reviews;

    public bool IsCommentsTab => ActiveSection == ProjectDetailSection.Comments;

    public bool HasReviews => Reviews.Count > 0;

    public bool HasComments => Comments.Count > 0;

    public int CommentsCount => Comments.Count;

    public bool ShowReviewsEmpty =>
        IsReviewsTab && !IsLoading && !HasError && Reviews.Count == 0;

    public bool ShowCommentsEmpty =>
        IsCommentsTab && !IsLoading && !HasError && Comments.Count == 0;

    /// <summary>Своя карточка — «Редактировать», чужая — «Оставить отзыв».</summary>
    public string PrimaryActionText => IsOwner ? "Редактировать" : "Оставить отзыв";

    public string RatingText => Rating.ToString("0.0", CultureInfo.InvariantCulture);

    public bool HasRating => Rating > 0;

    public string FilledStarsText => new('★', FilledStars);

    public string EmptyStarsText => new('★', 5 - FilledStars);

    public string ReviewsCountText => $"{ReviewsCount} {ReviewWord(ReviewsCount)}";

    public string FavoriteGlyph => IsFavorite ? "★" : "☆";

    public string FavoriteToolTip => IsFavorite
        ? "Убрать из избранного"
        : "Добавить в избранное";

    public IBrush FavoriteForeground => IsFavorite ? FavoriteOnBrush : FavoriteOffBrush;

    public string AuthorInitials => PersonText.Initials(AuthorName);

    /// <summary>Не дублируем роль, если имя совпадает с ней (например, «Администратор»).</summary>
    public bool ShowAuthorRole =>
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    public IBrush AuthorAvatarBrush => AvatarPalette.For(AuthorName);

    public Bitmap? AuthorAvatarBitmap
    {
        get
        {
            if (!_authorAvatarBitmapLoaded)
            {
                _authorAvatarBitmapLoaded = true;
                _authorAvatarBitmap = ImageLoader.FromUrl(AuthorAvatarUrl);
            }

            return _authorAvatarBitmap;
        }
    }

    public bool HasAuthorAvatar => AuthorAvatarBitmap is not null;

    /// <summary>Обложка из БД; null — рисуем градиент с буквой.</summary>
    public Bitmap? CoverBitmap
    {
        get
        {
            if (!_coverBitmapLoaded)
            {
                _coverBitmapLoaded = true;
                _coverBitmap = ImageLoader.FromBytes(CoverImage);
            }

            return _coverBitmap;
        }
    }

    public bool HasCover => CoverBitmap is not null;

    /// <summary>Заглушка обложки — синий градиент как в макете.</summary>
    public IBrush CoverBrush => new LinearGradientBrush
    {
        StartPoint = new Avalonia.RelativePoint(0, 0, Avalonia.RelativeUnit.Relative),
        EndPoint = new Avalonia.RelativePoint(1, 1, Avalonia.RelativeUnit.Relative),
        GradientStops =
        {
            new GradientStop(Color.Parse("#1F3A5F"), 0),
            new GradientStop(Color.Parse("#2F81F7"), 1)
        }
    };

    public string CoverLetter =>
        string.IsNullOrWhiteSpace(Title) ? "?" : Title.Trim()[..1].ToUpperInvariant();

    private int FilledStars => Math.Clamp((int)Math.Round(Rating), 0, 5);

    /// <summary>Загружает карточку, отзывы, комментарии и состояние звезды.</summary>
    public async Task InitializeAsync()
    {
        try
        {
            IsLoading = true;
            Error = null;

            await using var context = _database.CreateContext();

            var project = await new ProjectService(context).GetByIdAsync(_projectId);

            if (project is null)
            {
                Error = "Проект не найден или был удалён.";
                return;
            }

            ApplyProject(project);

            var reviews = await new ReviewService(context).GetForProjectAsync(_projectId);
            Replace(Reviews, reviews.Select(review => new ProjectReviewViewModel(review)));

            var comments = await new CommentService(context).GetForProjectAsync(_projectId);
            Replace(Comments, comments.Select(comment => new ProjectCommentViewModel(comment)));

            if (_session.CurrentUser is { } user)
            {
                IsFavorite = await new FavoriteService(context)
                    .IsFavoriteAsync(user.Id, _projectId);
            }

            // Своя карточка открывается на описании, чужая — на отзывах, как в макете.
            ActiveSection = IsOwner
                ? ProjectDetailSection.Description
                : ProjectDetailSection.Reviews;
        }
        catch
        {
            Error = "База данных недоступна — не удалось загрузить карточку проекта.";
        }
        finally
        {
            IsLoading = false;
            RefreshState();
        }
    }

    [RelayCommand]
    private void Back() => _goBack();

    /// <summary>Своя карточка — открыть форму редактирования; чужая — форму отзыва.</summary>
    [RelayCommand]
    private async Task PrimaryActionAsync()
    {
        if (IsOwner)
        {
            EditRequested?.Invoke();
            return;
        }

        await OpenReviewAsync();
    }

    /// <summary>Поверх карточки — форма отзыва; существующий отзыв открывается для правки.</summary>
    [RelayCommand]
    private async Task OpenReviewAsync()
    {
        if (IsOwner)
        {
            return;
        }

        if (_session.CurrentUser is null)
        {
            Error = "Нужно войти в аккаунт, чтобы оставить отзыв.";
            return;
        }

        var editor = new ReviewEditorViewModel(
            _database,
            _session,
            _projectId,
            CloseOverlay,
            OnReviewSavedAsync);

        ReviewEditor = editor;
        await editor.InitializeAsync();
    }

    /// <summary>Поверх карточки — форма нового комментария.</summary>
    [RelayCommand]
    private void OpenComment()
    {
        if (_session.CurrentUser is null)
        {
            Error = "Нужно войти в аккаунт, чтобы написать комментарий.";
            return;
        }

        CommentEditor = new CommentEditorViewModel(
            _database,
            _session,
            _projectId,
            Title,
            CloseOverlay,
            OnCommentSavedAsync);
    }

    private void CloseOverlay()
    {
        ReviewEditor = null;
        CommentEditor = null;
    }

    private async Task OnReviewSavedAsync()
    {
        CloseOverlay();
        await ReloadAsync();
    }

    private async Task OnCommentSavedAsync()
    {
        CloseOverlay();
        await ReloadAsync();
    }

    /// <summary>Перечитывает карточку после отзыва или комментария, не сбрасывая вкладку.</summary>
    private async Task ReloadAsync()
    {
        try
        {
            await using var context = _database.CreateContext();

            var project = await new ProjectService(context).GetByIdAsync(_projectId);

            if (project is null)
            {
                return;
            }

            ApplyProject(project);

            var reviews = await new ReviewService(context).GetForProjectAsync(_projectId);
            Replace(Reviews, reviews.Select(review => new ProjectReviewViewModel(review)));

            var comments = await new CommentService(context).GetForProjectAsync(_projectId);
            Replace(Comments, comments.Select(comment => new ProjectCommentViewModel(comment)));
        }
        catch
        {
            // Карточка уже показана — при сбое обновления оставляем прежние данные.
        }

        RefreshState();
    }

    [RelayCommand]
    private void ShowDescription() => ActiveSection = ProjectDetailSection.Description;

    [RelayCommand]
    private void ShowReviews() => ActiveSection = ProjectDetailSection.Reviews;

    [RelayCommand]
    private void ShowComments() => ActiveSection = ProjectDetailSection.Comments;

    /// <summary>Звезда в правом нижнем углу: добавить или убрать из избранного.</summary>
    [RelayCommand]
    private async Task ToggleFavoriteAsync()
    {
        if (IsFavoriteBusy || _session.CurrentUser is not { } user)
        {
            return;
        }

        try
        {
            IsFavoriteBusy = true;

            await using var context = _database.CreateContext();
            var result = await new FavoriteService(context).ToggleAsync(user.Id, _projectId);

            if (result.Success)
            {
                IsFavorite = result.Value;
            }
        }
        catch
        {
            // Ошибку избранного не показываем поверх карточки — просто не меняем звезду.
        }
        finally
        {
            IsFavoriteBusy = false;
        }
    }

    private void ApplyProject(ProjectDetail project)
    {
        Title = project.Title;
        FullDescription = project.FullDescription;
        ShortDescription = project.ShortDescription;
        CoverImage = project.CoverImage;
        IsVerified = project.IsVerified;
        AuthorName = project.AuthorName;
        AuthorAvatarUrl = project.AuthorAvatarUrl;
        AuthorRoleText = PersonText.Role(project.AuthorRole);
        CreatedDateText = DateText.Long(project.CreatedAt);
        PublishedDateText = DateText.Short(project.CreatedAt);
        Rating = project.Rating;
        ReviewsCount = project.ReviewsCount;
        IsOwner = _session.CurrentUser?.Id == project.AuthorId;

        // Системные теги (категория и тип приложения) идут первыми.
        var systemTags = project.Tags
            .Where(SystemTags.IsSystem)
            .ToList();

        var generalTags = project.Tags
            .Where(tag => !SystemTags.IsSystem(tag))
            .ToList();

        _tags = systemTags.Concat(generalTags).ToList();
        StackText = generalTags.Count == 0 ? "—" : string.Join(", ", generalTags);

        _links = project.Links
            .Select((link, index) => new ProjectLinkViewModel(link.Title, link.Url, index > 0))
            .ToList();

        _ratingBars = BuildRatingBars(project.RatingDistribution);
        _criteria = BuildCriteria(project.CriterionAverages);
    }

    private static IReadOnlyList<RatingBarViewModel> BuildRatingBars(
        IReadOnlyDictionary<int, int> distribution)
    {
        var max = distribution.Count == 0 ? 0 : distribution.Values.Max();

        return Enumerable.Range(1, 5)
            .Reverse()
            .Select(stars => new RatingBarViewModel(
                stars,
                distribution.GetValueOrDefault(stars),
                max))
            .ToList();
    }

    private static IReadOnlyList<CriterionRowViewModel> BuildCriteria(
        IReadOnlyDictionary<ReviewCriterion, double> averages)
    {
        return new[]
        {
            new CriterionRowViewModel(
                "Постановка задачи",
                averages.GetValueOrDefault(ReviewCriterion.TaskAndRelevance)),
            new CriterionRowViewModel(
                "Техническая реализация",
                averages.GetValueOrDefault(ReviewCriterion.TechnicalImplementation)),
            new CriterionRowViewModel(
                "Интерфейс и удобство",
                averages.GetValueOrDefault(ReviewCriterion.InterfaceAndUsability)),
            new CriterionRowViewModel(
                "Работоспособность",
                averages.GetValueOrDefault(ReviewCriterion.PerformanceAndDemo)),
            new CriterionRowViewModel(
                "Документация",
                averages.GetValueOrDefault(ReviewCriterion.DocumentationAndPresentation))
        };
    }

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
        OnPropertyChanged(nameof(HasError));
        OnPropertyChanged(nameof(IsLoaded));
        OnPropertyChanged(nameof(IsDescriptionTab));
        OnPropertyChanged(nameof(IsReviewsTab));
        OnPropertyChanged(nameof(IsCommentsTab));
        OnPropertyChanged(nameof(HasReviews));
        OnPropertyChanged(nameof(HasComments));
        OnPropertyChanged(nameof(CommentsCount));
        OnPropertyChanged(nameof(ShowReviewsEmpty));
        OnPropertyChanged(nameof(ShowCommentsEmpty));
        OnPropertyChanged(nameof(HasTags));
        OnPropertyChanged(nameof(HasLinks));
        OnPropertyChanged(nameof(Tags));
        OnPropertyChanged(nameof(Links));
        OnPropertyChanged(nameof(RatingBars));
        OnPropertyChanged(nameof(Criteria));
    }

    partial void OnIsLoadingChanged(bool value) => RefreshState();

    partial void OnErrorChanged(string? value) => RefreshState();

    partial void OnActiveSectionChanged(ProjectDetailSection value) => RefreshState();

    partial void OnCoverImageChanged(byte[]? value)
    {
        _coverBitmapLoaded = false;
        _coverBitmap = null;
    }

    partial void OnAuthorAvatarUrlChanged(string? value)
    {
        _authorAvatarBitmapLoaded = false;
        _authorAvatarBitmap = null;
    }

    /// <summary>«1 отзыв», «2 отзыва», «24 отзыва».</summary>
    private static string ReviewWord(int count)
    {
        var mod100 = count % 100;
        var mod10 = count % 10;

        if (mod100 is >= 11 and <= 14)
        {
            return "отзывов";
        }

        return mod10 switch
        {
            1 => "отзыв",
            2 or 3 or 4 => "отзыва",
            _ => "отзывов"
        };
    }
}
