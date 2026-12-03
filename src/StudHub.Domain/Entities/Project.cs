namespace StudHub.Domain.Entities;

public class Project
{
    public int Id { get; set; }

    /// <summary>Название 3–80 символов (ФТ-13).</summary>
    public string Title { get; set; } = string.Empty;

    /// <summary>Уникальная ссылка проекта из названия (ФТ-14).</summary>
    public string Slug { get; set; } = string.Empty;

    /// <summary>Краткое описание 20–160 символов (ФТ-13).</summary>
    public string ShortDescription { get; set; } = string.Empty;

    /// <summary>Полное описание в Markdown, до 20 000 символов (ФТ-13, ФТ-16).</summary>
    public string FullDescription { get; set; } = string.Empty;

    /// <summary>Обложка, масштабируется до 800×600 и хранится в БД (ФТ-17).</summary>
    public byte[]? CoverImage { get; set; }

    public int AuthorId { get; set; }
    public User Author { get; set; } = null!;

    /// <summary>Обязательная категория: rpo, kgid или epk.</summary>
    public string Category { get; set; } = string.Empty;

    /// <summary>Обязательный тип приложения: mobile, web или desktop.</summary>
    public string AppType { get; set; } = string.Empty;

    /// <summary>Бейдж «проверено», ставит только преподаватель.</summary>
    public bool IsVerified { get; set; }

    public bool IsDeleted { get; set; }

    /// <summary>Кэш рейтинга: среднее итоговых оценок опубликованных отзывов (ФТ-21).</summary>
    public double Rating { get; set; }

    public int ReviewsCount { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    public ICollection<ProjectTag> ProjectTags { get; set; } = new List<ProjectTag>();

    public ICollection<ProjectLink> Links { get; set; } = new List<ProjectLink>();

    public ICollection<Review> Reviews { get; set; } = new List<Review>();

    public ICollection<Comment> Comments { get; set; } = new List<Comment>();

    public ICollection<Favorite> FavoritedBy { get; set; } = new List<Favorite>();

    public ICollection<Bookmark> BookmarkedBy { get; set; } = new List<Bookmark>();
}
