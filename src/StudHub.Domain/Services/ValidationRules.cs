namespace StudHub.Domain.Services;

/// <summary>
/// Правила валидации из ТЗ. Держим рядом с доменом, чтобы не дублировать в UI.
/// </summary>
public static class ValidationRules
{
    public const int LoginMinLength = 3;
    public const int LoginMaxLength = 32;

    public const int PasswordMinLength = 8;
    public const int PasswordMaxLength = 128;

    public const int UserNameMinLength = 2;
    public const int UserNameMaxLength = 60;

    public const int ProjectTitleMinLength = 3;
    public const int ProjectTitleMaxLength = 80;
    public const int ProjectShortDescriptionMinLength = 20;
    public const int ProjectShortDescriptionMaxLength = 160;
    public const int ProjectFullDescriptionMaxLength = 20_000;
    public const int ProjectTagsMin = 1;
    public const int ProjectTagsMax = 5;
    public const int ReviewTextMinLength = 20;
    public const int ReviewTextMaxLength = 4_000;
    public const int CommentTextMinLength = 1;
    public const int CommentTextMaxLength = 10_000;
    public const int CoverWidth = 800;
    public const int CoverHeight = 600;

    public static bool IsValidScore(int score) => score is >= 1 and <= 5;

    /// <summary>
    /// Логин: 3–32 символа, латиница, цифры, «.», «_», «-».
    /// Начинается с буквы или цифры (ФТ-5).
    /// </summary>
    public static bool IsValidLogin(string? login)
    {
        if (string.IsNullOrWhiteSpace(login))
        {
            return false;
        }

        var value = login.Trim();

        if (value.Length is < LoginMinLength or > LoginMaxLength)
        {
            return false;
        }

        if (!char.IsAsciiLetterOrDigit(value[0]))
        {
            return false;
        }

        return value.All(c => char.IsAsciiLetterOrDigit(c) || c is '.' or '_' or '-');
    }

    public static bool IsValidPassword(string? password) =>
        !string.IsNullOrEmpty(password) && password.Length >= PasswordMinLength;

    public static bool IsValidUserName(string? name) =>
        !string.IsNullOrWhiteSpace(name) &&
        name.Trim().Length is >= UserNameMinLength and <= UserNameMaxLength;
}
