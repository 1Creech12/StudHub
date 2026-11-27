namespace StudHub.Domain.Entities;

public class Comment
{
    public int Id { get; set; }

    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public int AuthorId { get; set; }
    public User Author { get; set; } = null!;

    /// <summary>Текст 1–10 000 символов (ФТ-23).</summary>
    public string Text { get; set; } = string.Empty;

    /// <summary>Чужой комментарий скрывает только админ (ФТ-25).</summary>
    public bool IsHidden { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
