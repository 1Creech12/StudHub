using System.Text.RegularExpressions;
using StudHub.Data.Security;

namespace StudHub.Tests.Data;

/// <summary>
/// Страховка: хеш в db/seed/01_admin.sql должен соответствовать паролю,
/// который указан в README. Иначе первый вход в приложение не сработает.
/// </summary>
public class SeedDataTests
{
    private const string DocumentedPassword = "admin12345";

    [Fact]
    public void AdminSeed_HashMatchesDocumentedPassword()
    {
        var sql = File.ReadAllText(FindSeedFile());

        var match = Regex.Match(sql, @"'\$2[aby]\$\d{2}\$[^']+'");

        Assert.True(match.Success, "В db/seed/01_admin.sql не найден BCrypt-хеш.");

        var hash = match.Value.Trim('\'');

        Assert.True(
            PasswordHasher.Verify(DocumentedPassword, hash),
            "Хеш в сиде не соответствует паролю admin12345.");
    }

    [Fact]
    public void AdminSeed_IsIdempotent()
    {
        var sql = File.ReadAllText(FindSeedFile());

        Assert.Contains("WHERE NOT EXISTS", sql, StringComparison.OrdinalIgnoreCase);
    }

    private static string FindSeedFile()
    {
        var directory = new DirectoryInfo(AppContext.BaseDirectory);

        while (directory is not null)
        {
            var candidate = Path.Combine(directory.FullName, "db", "seed", "01_admin.sql");

            if (File.Exists(candidate))
            {
                return candidate;
            }

            directory = directory.Parent;
        }

        throw new FileNotFoundException("Не найден db/seed/01_admin.sql — тест запускается из репозитория.");
    }
}
