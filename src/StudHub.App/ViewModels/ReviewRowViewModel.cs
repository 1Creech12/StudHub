using System.Globalization;
using Avalonia.Media;
using StudHub.App.Services;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>
/// Строка вкладки «Отзывы» на экране «Мои проекты».
/// Данные приходят из <see cref="ReviewListItem"/> без изменений.
/// </summary>
public sealed class ReviewRowViewModel
{
    private static readonly string[] MonthNames =
    {
        "янв", "фев", "мар", "апр", "мая", "июн",
        "июл", "авг", "сен", "окт", "ноя", "дек"
    };

    public ReviewRowViewModel(ReviewListItem review)
    {
        Id = review.Id;
        ProjectId = review.ProjectId;
        ProjectTitle = review.ProjectTitle;
        AuthorName = review.AuthorName;
        Text = review.Text;
        OverallScore = review.OverallScore;
        CreatedAt = review.CreatedAt;
    }

    public int Id { get; }

    public int ProjectId { get; }

    public string ProjectTitle { get; }

    public string AuthorName { get; }

    public string Text { get; }

    public double OverallScore { get; }

    public DateTime CreatedAt { get; }

    /// <summary>Оценка с одним знаком после точки: «4.5».</summary>
    public string ScoreText => OverallScore.ToString("0.0", CultureInfo.InvariantCulture);

    /// <summary>«12 ноя 2026».</summary>
    public string CreatedDateText
    {
        get
        {
            var at = CreatedAt.Kind switch
            {
                DateTimeKind.Utc => CreatedAt.ToLocalTime(),
                DateTimeKind.Unspecified => DateTime.SpecifyKind(CreatedAt, DateTimeKind.Utc).ToLocalTime(),
                _ => CreatedAt
            };

            return $"{at.Day} {MonthNames[at.Month - 1]} {at.Year}";
        }
    }

    /// <summary>Подпись под названием проекта: автор и дата.</summary>
    public string AuthorLine => $"{AuthorName} · {CreatedDateText}";

    /// <summary>Кружок с буквой автора отзыва.</summary>
    public string AuthorInitial =>
        string.IsNullOrWhiteSpace(AuthorName) ? "?" : AuthorName.Trim()[..1].ToUpperInvariant();

    public IBrush AvatarBrush => AvatarPalette.For(AuthorName);
}
