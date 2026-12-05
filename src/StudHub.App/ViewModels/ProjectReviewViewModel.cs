using System.Globalization;
using Avalonia.Media;
using StudHub.App.Services;
using StudHub.Domain.Enums;
using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>
/// Отзыв на карточке проекта: автор, роль, дата, итог, оценки по критериям
/// и текст. Данные приходят из <see cref="ProjectReviewItem"/>.
/// </summary>
public sealed class ProjectReviewViewModel
{
    public ProjectReviewViewModel(ProjectReviewItem review)
    {
        AuthorName = review.AuthorName;
        AuthorRoleText = PersonText.Role(review.AuthorRole);
        IsTeacher = review.AuthorRole is UserRole.Teacher or UserRole.Admin;
        CreatedDateText = DateText.Long(review.CreatedAt);
        OverallScoreText = review.OverallScore.ToString("0.0", CultureInfo.InvariantCulture);
        Text = review.Text;
        AvatarBrush = AvatarPalette.For(review.AuthorName);

        Criteria = new[]
        {
            new CriterionChipViewModel("Постановка", review.TaskAndRelevanceScore),
            new CriterionChipViewModel("Техника", review.TechnicalImplementationScore),
            new CriterionChipViewModel("Интерфейс", review.InterfaceAndUsabilityScore),
            new CriterionChipViewModel("Демо", review.PerformanceAndDemoScore),
            new CriterionChipViewModel("Документация", review.DocumentationAndPresentationScore)
        };
    }

    public string AuthorName { get; }

    public string AuthorInitials => PersonText.Initials(AuthorName);

    public string AuthorRoleText { get; }

    /// <summary>Преподаватель или администратор — показываем бейдж.</summary>
    public bool IsTeacher { get; }

    /// <summary>Подпись бейджа: роль проверяющего.</summary>
    public string BadgeText => AuthorRoleText;

    /// <summary>Бейдж не нужен, если имя пользователя совпадает с названием роли.</summary>
    public bool ShowBadge =>
        IsTeacher &&
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    /// <summary>Роль не дублирует имя и не заменяется бейджем преподавателя.</summary>
    public bool ShowRole =>
        !IsTeacher &&
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    public string CreatedDateText { get; }

    public string OverallScoreText { get; }

    public string Text { get; }

    public IBrush AvatarBrush { get; }

    public IReadOnlyList<CriterionChipViewModel> Criteria { get; }
}
