namespace StudHub.App.ViewModels;

/// <summary>
/// Данные карточки для экрана: то, что нужно витрине, в одном месте.
/// Доменную сущность <see cref="StudHub.Domain.Entities.Project"/> не
/// используем напрямую — так экран не зависит от её служебных полей.
/// </summary>
public sealed class ProjectSummary
{
    public int Id { get; set; }

    public string Title { get; set; } = string.Empty;

    public string ShortDescription { get; set; } = string.Empty;

    public byte[]? CoverImage { get; set; }

    public IReadOnlyList<string> Tags { get; set; } = Array.Empty<string>();

    public double Rating { get; set; }

    public int ReviewsCount { get; set; }

    public string? AuthorAvatarUrl { get; set; }

    public string AuthorName { get; set; } = string.Empty;

    public bool IsVerified { get; set; }

    public DateTime CreatedAt { get; set; }
}
