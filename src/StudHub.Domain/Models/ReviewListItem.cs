namespace StudHub.Domain.Models;

/// <summary>
/// Строка вкладки «Отзывы» на экране «Мои проекты»: отзыв, который
/// пользователь написал другому автору, с названием проекта.
/// </summary>
public sealed class ReviewListItem
{
    public int Id { get; init; }
    public int ProjectId { get; init; }
    public string ProjectTitle { get; init; } = "";
    public double OverallScore { get; init; }
    public string Text { get; init; } = "";
    public DateTime CreatedAt { get; init; }
}
