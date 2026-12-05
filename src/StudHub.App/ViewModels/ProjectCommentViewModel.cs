using Avalonia.Media;
using StudHub.App.Services;
using StudHub.Data.Models;
using StudHub.Domain.Enums;

namespace StudHub.App.ViewModels;

/// <summary>Комментарий под карточкой проекта: автор, роль, дата и текст.</summary>
public sealed class ProjectCommentViewModel
{
    public ProjectCommentViewModel(CommentItem comment)
    {
        AuthorName = comment.AuthorName;
        AuthorRoleText = PersonText.Role(comment.AuthorRole);
        IsTeacher = comment.AuthorRole is UserRole.Teacher or UserRole.Admin;
        CreatedDateText = DateText.Long(comment.CreatedAt);
        Text = comment.Text;
        AvatarBrush = AvatarPalette.For(comment.AuthorName);
    }

    public string AuthorName { get; }

    public string AuthorInitials => PersonText.Initials(AuthorName);

    public string AuthorRoleText { get; }

    public bool IsTeacher { get; }

    /// <summary>Подпись бейджа: роль проверяющего.</summary>
    public string BadgeText => AuthorRoleText;

    /// <summary>Бейдж не нужен, если имя пользователя совпадает с названием роли.</summary>
    public bool ShowBadge =>
        IsTeacher &&
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    /// <summary>Роль не дублирует имя и не заменяется бейджем преподавателя.</summary>
    public bool ShowRole =>
        !IsTeacher &&
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    public string CreatedDateText { get; }

    public string Text { get; }

    public IBrush AvatarBrush { get; }
}
