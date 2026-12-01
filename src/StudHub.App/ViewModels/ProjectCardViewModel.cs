using System.Globalization;
using Avalonia;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>
/// Карточка проекта в сетке витрины (ФТ-6). Данные приходят из
/// <see cref="ProjectCard"/>, а вычисляемые свойства задают поведение
/// для пустых значений: градиент вместо обложки, буква вместо аватара,
/// «нет оценок» вместо нулевого рейтинга.
/// </summary>
public partial class ProjectCardViewModel : ViewModelBase
{
    private static readonly IBrush[] CoverBrushes =
    {
        Gradient("#1F3A5F", "#2F81F7"),
        Gradient("#2D1B4E", "#A371F7"),
        Gradient("#123B2B", "#2EA043"),
        Gradient("#4A2A12", "#D29922"),
        Gradient("#3B1F2A", "#DB61A2"),
        Gradient("#1C2F3A", "#39C5CF")
    };

    private readonly Action<ProjectCardViewModel>? _toggleFavorite;

    private Bitmap? _coverBitmap;
    private bool _coverBitmapLoaded;

    private Bitmap? _authorAvatarBitmap;
    private bool _authorAvatarBitmapLoaded;

    [ObservableProperty]
    private int _id;

    [ObservableProperty]
    private string _title = string.Empty;

    [ObservableProperty]
    private string _shortDescription = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CoverBitmap))]
    [NotifyPropertyChangedFor(nameof(HasCover))]
    [NotifyPropertyChangedFor(nameof(CoverBrush))]
    [NotifyPropertyChangedFor(nameof(CoverLetter))]
    private byte[]? _coverImage;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasTags))]
    private IReadOnlyList<string> _tags = Array.Empty<string>();

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasRating))]
    [NotifyPropertyChangedFor(nameof(RatingText))]
    [NotifyPropertyChangedFor(nameof(HasScore))]
    [NotifyPropertyChangedFor(nameof(ScoreText))]
    private double _rating;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasReviews))]
    [NotifyPropertyChangedFor(nameof(ReviewsText))]
    [NotifyPropertyChangedFor(nameof(HasScore))]
    [NotifyPropertyChangedFor(nameof(ScoreText))]
    private int _reviewsCount;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(AuthorAvatarBitmap))]
    [NotifyPropertyChangedFor(nameof(HasAuthorAvatar))]
    private string? _authorAvatarUrl;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(AuthorInitial))]
    [NotifyPropertyChangedFor(nameof(AvatarBrush))]
    private string _authorName = string.Empty;

    [ObservableProperty]
    private bool _isVerified;

    [ObservableProperty]
    private bool _isNew;

    [ObservableProperty]
    private bool _isFavorite;

    public ProjectCardViewModel()
    {
        ToggleFavoriteCommand = new RelayCommand(() => _toggleFavorite?.Invoke(this));
    }

    public ProjectCardViewModel(Action<ProjectCardViewModel>? toggleFavorite) : this()
    {
        _toggleFavorite = toggleFavorite;
    }

    public IRelayCommand ToggleFavoriteCommand { get; }

    /// <summary>Обложка как картинка. null — показываем градиент.</summary>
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

    /// <summary>Градиент-заглушка, если обложки нет. Свой у каждой карточки.</summary>
    public IBrush CoverBrush =>
        CoverBrushes[Math.Abs(Title.Length + Id) % CoverBrushes.Length];

    /// <summary>Большая буква на заглушке — как в макете.</summary>
    public string CoverLetter =>
        string.IsNullOrWhiteSpace(Title) ? "?" : Title.Trim()[..1].ToUpperInvariant();

    public bool HasTags => Tags.Count > 0;

    public bool HasRating => Rating > 0;

    /// <summary>Число 0–5 с одним знаком после точки: «4.8».</summary>
    public string RatingText => Rating.ToString("0.0", CultureInfo.InvariantCulture);

    public bool HasReviews => ReviewsCount > 0;

    public string ReviewsText => $"{ReviewsCount} отз.";

    /// <summary>Есть хоть что-то из оценки и отзывов.</summary>
    public bool HasScore => HasRating || HasReviews;

    /// <summary>Короткая подпись для избранного: рейтинг или «нет оценок».</summary>
    public string ScoreText => HasScore
        ? (HasRating ? RatingText : ReviewsText)
        : "нет оценок";

    /// <summary>Аватар автора, если ссылка ведёт на локальный файл или avares.</summary>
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

    /// <summary>Кружок с буквой, если аватара нет.</summary>
    public string AuthorInitial =>
        string.IsNullOrWhiteSpace(AuthorName) ? "?" : AuthorName.Trim()[..1].ToUpperInvariant();

    public IBrush AvatarBrush => AvatarPalette.For(AuthorName);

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

    /// <summary>Превращает доменную карточку в модель экрана.</summary>
    public static ProjectCardViewModel FromModel(
        ProjectCard card,
        bool isNew,
        Action<ProjectCardViewModel>? toggleFavorite = null)
    {
        return new ProjectCardViewModel(toggleFavorite)
        {
            Id = card.Id,
            Title = card.Title,
            ShortDescription = card.ShortDescription,
            CoverImage = card.CoverImage,
            Tags = card.Tags,
            Rating = card.Rating,
            ReviewsCount = card.ReviewsCount,
            AuthorAvatarUrl = card.AuthorAvatarUrl,
            AuthorName = card.AuthorName,
            IsVerified = card.IsVerified,
            IsNew = isNew
        };
    }

    private static IBrush Gradient(string from, string to) => new LinearGradientBrush
    {
        StartPoint = new RelativePoint(0, 0, RelativeUnit.Relative),
        EndPoint = new RelativePoint(1, 1, RelativeUnit.Relative),
        GradientStops =
        {
            new GradientStop(Color.Parse(from), 0),
            new GradientStop(Color.Parse(to), 1)
        }
    };
}
