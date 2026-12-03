namespace StudHub.Domain.Models;

/// <summary>Одна карточка на витрине.</summary>
public sealed class ProjectCard
{
    public int Id { get; init; }
    public string Title { get; init; } = "";
    public string ShortDescription { get; init; } = "";
    public byte[]? CoverImage { get; init; }
    public IReadOnlyList<string> Tags { get; init; } = [];
    public double Rating { get; init; }
    public int ReviewsCount { get; init; }
    public string AuthorName { get; init; } = "";
    public string? AuthorAvatarUrl { get; init; }
    public bool IsVerified { get; init; }
    public DateTime CreatedAt { get; init; }
}