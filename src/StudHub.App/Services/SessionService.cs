using StudHub.Domain.Entities;

namespace StudHub.App.Services;

/// <summary>Текущий вошедший пользователь. Хранится только в памяти процесса.</summary>
public class SessionService
{
    public User? CurrentUser { get; private set; }

    public bool IsAuthenticated => CurrentUser is not null;

    public void SignIn(User user) => CurrentUser = user;

    public void SignOut() => CurrentUser = null;
}
