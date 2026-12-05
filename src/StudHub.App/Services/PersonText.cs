using StudHub.Domain.Enums;

namespace StudHub.App.Services;

/// <summary>Подписи людей: инициалы для кружка и название роли.</summary>
public static class PersonText
{
    /// <summary>«Аня Ковалёва» → «АК», «Максим» → «М».</summary>
    public static string Initials(string? name)
    {
        if (string.IsNullOrWhiteSpace(name))
        {
            return "?";
        }

        var parts = name.Split(' ', StringSplitOptions.RemoveEmptyEntries);

        if (parts.Length == 0)
        {
            return "?";
        }

        if (parts.Length == 1)
        {
            return parts[0][..1].ToUpperInvariant();
        }

        return string.Concat(parts[0][..1], parts[1][..1]).ToUpperInvariant();
    }

    public static string Role(UserRole role) => role switch
    {
        UserRole.Teacher => "Преподаватель",
        UserRole.Admin => "Администратор",
        _ => "Студент"
    };
}
