using StudHub.Domain.Enums;

namespace StudHub.Domain.Models;

/// <summary>
/// Опубликованный отзыв во вкладке «Отзывы» карточки проекта:
/// автор, дата, пять оценок по критериям, итог и текст.
/// </summary>
public sealed class ProjectReviewItem
{
    public int Id { get; init; }
    public int AuthorId { get; init; }
    public string AuthorName { get; init; } = "";
    public UserRole AuthorRole { get; init; }
    public DateTime CreatedAt { get; init; }
    public int TaskAndRelevanceScore { get; init; }
    public int TechnicalImplementationScore { get; init; }
    public int InterfaceAndUsabilityScore { get; init; }
    public int PerformanceAndDemoScore { get; init; }
    public int DocumentationAndPresentationScore { get; init; }
    public double OverallScore { get; init; }
    public string Text { get; init; } = "";
}
