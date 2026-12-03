namespace StudHub.Domain.Entities;

/// <summary>
/// Закладка: проект, который пользователь отложил для себя.
/// Не больше 8 закладок на пользователя — ограничение контролируется триггером в БД.
/// </summary>
public class Bookmark
{
    public int UserId { get; set; }
    public User User { get; set; } = null!;

    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
