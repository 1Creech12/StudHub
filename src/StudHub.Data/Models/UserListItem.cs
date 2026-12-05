using StudHub.Domain.Enums;

namespace StudHub.Data.Models;

/// <summary>
/// Строка списка пользователей для экрана администрирования:
/// имя, логин, роль и дата регистрации.
/// </summary>
public sealed class UserListItem
{
    public int Id { get; init; }
    public string Login { get; init; } = "";
    public string Name { get; init; } = "";
    public UserRole Role { get; init; }
    public DateTime CreatedAt { get; init; }
    public string? AvatarUrl { get; init; }
}
