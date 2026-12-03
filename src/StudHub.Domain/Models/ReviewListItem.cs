namespace StudHub.Domain.Models;

/// <summary>
/// Строка вкладки «Отзывы» на экране «Мои проекты»: отзыв на проект
/// пользователя с названием проекта и автором отзыва.
/// </summary>
public sealed class ReviewListItem
{
    public int Id { get; init; }
    public int ProjectId { get; init; }
    public string ProjectTitle { get; init; } = "";
    public string AuthorName { get; init; } = "";
    public double OverallScore { get; init; }
    public string Text { get; init; } = "";
    public DateTime CreatedAt { get; init; }
}
