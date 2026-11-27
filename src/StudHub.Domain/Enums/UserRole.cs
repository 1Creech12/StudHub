namespace StudHub.Domain.Enums;

/// <summary>Роль пользователя. Назначается при регистрации, меняет только администратор (ФТ-4).</summary>
public enum UserRole
{
    Student = 0,
    Teacher = 1,
    Admin = 2
}
