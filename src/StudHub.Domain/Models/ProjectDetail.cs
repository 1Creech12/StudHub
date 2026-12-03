using StudHub.Domain.Enums;

namespace StudHub.Domain.Models;

/// <summary>
/// Полная карточка проекта: шапка, описание, ссылки, автор и сводка оценок.
/// Одна и та же модель для автора и для гостя — кнопки различает экран.
/// </summary>
public sealed class ProjectDetail
{
    public int Id { get; init; }
    public string Slug { get; init; } = "";
    public string Title { get; init; } = "";
    public string ShortDescription { get; init; } = "";
    public string FullDescription { get; init; } = "";
    public byte[]? CoverImage { get; init; }
    public IReadOnlyList<string> Tags { get; init; } = [];
    public double Rating { get; init; }
    public int ReviewsCount { get; init; }
    public int AuthorId { get; init; }
    public string AuthorName { get; init; } = "";
    public string? AuthorAvatarUrl { get; init; }
    public UserRole AuthorRole { get; init; }
    public DateTime CreatedAt { get; init; }
    public bool IsVerified { get; init; }
    public IReadOnlyList<ProjectLinkItem> Links { get; init; } = [];
    public IReadOnlyDictionary<ReviewCriterion, double> CriterionAverages { get; init; } =
        new Dictionary<ReviewCriterion, double>();
    public IReadOnlyDictionary<int, int> RatingDistribution { get; init; } =
        new Dictionary<int, int>();
}
