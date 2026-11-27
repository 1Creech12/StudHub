namespace StudHub.Data.Security;

/// <summary>Хеширование паролей BCrypt (ФТ-3, раздел 7 ТЗ).</summary>
public static class PasswordHasher
{
    public static string Hash(string password) => BCrypt.Net.BCrypt.HashPassword(password);

    public static bool Verify(string password, string passwordHash) =>
        BCrypt.Net.BCrypt.Verify(password, passwordHash);
}
