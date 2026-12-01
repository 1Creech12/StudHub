using Avalonia.Media;
using Avalonia.Media.Imaging;
using StudHub.App.Services;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;

namespace StudHub.App.ViewModels;

/// <summary>
/// Профиль для сайдбара: имя, группа и аватар. Доменную сущность
/// <see cref="User"/> не трогаем — группа хранится в этом слое и
/// подставляется, когда появится в домене.
/// </summary>
public sealed class UserProfileViewModel : ViewModelBase
{
    public UserProfileViewModel(User user, string? groupName = null)
    {
        Id = user.Id;
        Login = user.Login;
        Name = user.Name;
        AvatarUrl = user.AvatarUrl;
        GroupName = groupName;
        Role = user.Role;
        MustChangePassword = user.MustChangePassword;
        AvatarBitmap = ImageLoader.FromUrl(user.AvatarUrl);
    }

    public int Id { get; }

    public string Login { get; }

    public string Name { get; }

    public string? AvatarUrl { get; }

    /// <summary>Например, «РПО 27/2». Пусто — строка в сайдбаре скрыта.</summary>
    public string? GroupName { get; }

    public UserRole Role { get; }

    public bool MustChangePassword { get; }

    public string Initial =>
        string.IsNullOrWhiteSpace(Name) ? "?" : Name.Trim()[..1].ToUpperInvariant();

    public IBrush AvatarBrush => AvatarPalette.For(Name);

    public Bitmap? AvatarBitmap { get; }

    public bool HasAvatar => AvatarBitmap is not null;

    public bool HasGroup => !string.IsNullOrWhiteSpace(GroupName);

    /// <summary>Профиль для показа интерфейса, пока нет подключения к базе.</summary>
    public static UserProfileViewModel CreateDemo() => new(
        new User
        {
            Id = 0,
            Login = "demo",
            Name = "Иван Иванов",
            Role = UserRole.Student
        },
        "РПО 27/2");
}
