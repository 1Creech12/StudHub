namespace StudHub.Domain.Entities;

/// <summary>
/// Проект, добавленный пользователем в избранное.
/// Пара «пользователь — проект» уникальна: один проект нельзя добавить дважды.
/// </summary>
public class Favorite
{
    public int UserId { get; set; }
    public User User { get; set; } = null!;

    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
