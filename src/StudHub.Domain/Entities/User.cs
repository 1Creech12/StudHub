namespace StudHub.Domain.Entities;

public class User
{
    public int Id { get; set; }

    /// <summary>Уникальный логин (ФТ-5).</summary>
    public string Login { get; set; } = string.Empty;

    /// <summary>BCrypt-хеш пароля, сам пароль не хранится (ФТ-3).</summary>
    public string PasswordHash { get; set; } = string.Empty;

    /// <summary>Имя от 2 до 60 символов (ФТ-1).</summary>
    public string Name { get; set; } = string.Empty;

    public Enums.UserRole Role { get; set; } = Enums.UserRole.Student;

    public string? AvatarUrl { get; set; }

    public string? Bio { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public bool IsBlocked { get; set; }

    /// <summary>
    /// true — пароль выдал администратор, при первом входе пользователь обязан его сменить.
    /// Самостоятельной регистрации нет: аккаунт создаёт только администратор.
    /// </summary>
    public bool MustChangePassword { get; set; }

    public ICollection<Project> Projects { get; set; } = new List<Project>();

    public ICollection<Review> Reviews { get; set; } = new List<Review>();

    public ICollection<Comment> Comments { get; set; } = new List<Comment>();

    public ICollection<Favorite> Favorites { get; set; } = new List<Favorite>();

    public ICollection<Bookmark> Bookmarks { get; set; } = new List<Bookmark>();
}
