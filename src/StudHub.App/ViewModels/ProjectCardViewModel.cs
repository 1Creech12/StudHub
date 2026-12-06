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
    [NotifyPropertyChangedFor(nameof(FilledStarsText))]
    [NotifyPropertyChangedFor(nameof(EmptyStarsText))]
    private double _rating;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasReviews))]
    [NotifyPropertyChangedFor(nameof(ReviewsText))]
    [NotifyPropertyChangedFor(nameof(HasScore))]
    [NotifyPropertyChangedFor(nameof(ScoreText))]
    [NotifyPropertyChangedFor(nameof(PublishedText))]
    private int _reviewsCount;

    /// <summary>Дата публикации — для строки «Опубликован 12 ноя».</summary>
    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(PublishedText))]
    [NotifyPropertyChangedFor(nameof(CreatedDateText))]
    private DateTime _createdAt;

    /// <summary>Карточка открыта в «Моих проектах» — доступна кнопка «Изменить».</summary>
    public bool IsOwner { get; init; }

    /// <summary>Открыть карточку проекта. Команду задаёт экран, который показывает карточки.</summary>
    public IRelayCommand? OpenCommand { get; init; }

    /// <summary>Открыть форму редактирования. Задаётся только для своих проектов.</summary>
    public IRelayCommand? EditCommand { get; init; }

    /// <summary>Убрать проект из закладок. Задаётся только для списка в сайдбаре.</summary>
    public IRelayCommand? RemoveBookmarkCommand { get; init; }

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

    /// <summary>«12 ноя 2026» — дата справа в строке проекта.</summary>
    public string CreatedDateText =>
        $"{DisplayCreatedAt.Day} {MonthNames[DisplayCreatedAt.Month - 1]} {DisplayCreatedAt.Year}";

    /// <summary>«Опубликован 12 ноя · 24 отзыва».</summary>
    public string PublishedText =>
        $"Опубликован {DisplayCreatedAt.Day} {MonthNames[DisplayCreatedAt.Month - 1]} · " +
        $"{ReviewsCount} {ReviewWord(ReviewsCount)}";

    /// <summary>Закрашенные звёзды рейтинга: 4.8 → ★★★★★.</summary>
    public string FilledStarsText => new('★', FilledStars);

    /// <summary>Пустые звёзды до пяти: 3.9 → одна серая.</summary>
    public string EmptyStarsText => new('★', 5 - FilledStars);

    private int FilledStars => Math.Clamp((int)Math.Round(Rating), 0, 5);

    private DateTime DisplayCreatedAt => CreatedAt.Kind switch
    {
        DateTimeKind.Utc => CreatedAt.ToLocalTime(),
        DateTimeKind.Unspecified => DateTime.SpecifyKind(CreatedAt, DateTimeKind.Utc).ToLocalTime(),
        _ => CreatedAt
    };

    private static readonly string[] MonthNames =
    {
        "янв", "фев", "мар", "апр", "мая", "июн",
        "июл", "авг", "сен", "окт", "ноя", "дек"
    };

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
        bool isOwner = false,
        Action<int>? onOpen = null,
        Action<int>? onRemoveBookmark = null,
        Action<int>? onEdit = null)
    {
        return new ProjectCardViewModel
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
            IsNew = isNew,
            CreatedAt = card.CreatedAt,
            IsOwner = isOwner,
            OpenCommand = onOpen is null
                ? null
                : new RelayCommand(() => onOpen(card.Id)),
            EditCommand = onEdit is null
                ? null
                : new RelayCommand(() => onEdit(card.Id)),
            RemoveBookmarkCommand = onRemoveBookmark is null
                ? null
                : new RelayCommand(() => onRemoveBookmark(card.Id))
        };
    }

    /// <summary>«1 отзыв», «2 отзыва», «5 отзывов».</summary>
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
