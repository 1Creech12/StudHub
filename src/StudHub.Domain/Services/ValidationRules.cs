namespace StudHub.Domain.Services;

/// <summary>Правила валидации из ТЗ. Держим рядом с доменом, чтобы не дублировать в UI.</summary>
public static class ValidationRules
{
    public const int PasswordMinLength = 8;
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
}
