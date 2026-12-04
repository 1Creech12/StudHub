using StudHub.Domain.Enums;

namespace StudHub.Data.Models;

/// <summary>
/// Комментарий к проекту для экрана карточки: текст, автор и дата.
/// Скрытые комментарии в список не попадают.
/// </summary>
public sealed class CommentItem
{
    public int Id { get; init; }
    public int ProjectId { get; init; }
    public int AuthorId { get; init; }
    public string AuthorName { get; init; } = "";
    public UserRole AuthorRole { get; init; }
    public string Text { get; init; } = "";
    public DateTime CreatedAt { get; init; }
}
