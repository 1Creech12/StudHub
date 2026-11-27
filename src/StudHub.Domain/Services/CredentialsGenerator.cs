using System.Security.Cryptography;
using System.Text;

namespace StudHub.Domain.Services;

/// <summary>
/// Генерация логина и временного пароля, которые администратор выдаёт пользователю.
/// </summary>
public static class CredentialsGenerator
{
    private const string Digits = "0123456789";
    private const string Lower = "abcdefghijkmnopqrstuvwxyz";
    private const string Upper = "ABCDEFGHJKLMNPQRSTUVWXYZ";
    private const string Symbols = "!@#$%^&*";

    /// <summary>Логин из имени: «Иван Петров» → ivan.petrov.</summary>
    public static string LoginFromName(string name)
    {
        var slug = SlugGenerator.FromTitle(name).Replace('-', '.');
        var login = slug.Trim('.');

        if (login.Length == 0)
        {
            login = "user";
        }

        if (login.Length > ValidationRules.LoginMaxLength - 3)
        {
            login = login[..(ValidationRules.LoginMaxLength - 3)].TrimEnd('.');
        }

        return login;
    }

    /// <summary>Случайный пароль из 10 символов: строчные, заглавные, цифры, символы.</summary>
    public static string GeneratePassword(int length = 10)
    {
        const string alphabet = Lower + Upper + Digits + Symbols;
        var builder = new StringBuilder(length);

        for (var i = 0; i < length; i++)
        {
            builder.Append(alphabet[RandomNumberGenerator.GetInt32(alphabet.Length)]);
        }

        return builder.ToString();
    }

    /// <summary>Суффикс, если логин уже занят: ivan.petrov → ivan.petrov2.</summary>
    public static string WithSuffix(string login, int suffix) => $"{login}{suffix}";
}
