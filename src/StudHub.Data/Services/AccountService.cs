using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using StudHub.Data.Models;
using StudHub.Data.Security;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
using StudHub.Domain.Services;

namespace StudHub.Data.Services;

/// <summary>
/// Аккаунты StudHub. Самостоятельной регистрации нет: аккаунт создаёт
/// администратор и передаёт пользователю логин и пароль.
/// Роль меняет только администратор.
/// </summary>
public class AccountService
{
    private readonly AppDbContext _db;

    public AccountService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>Вход по логину и паролю (ФТ-2).</summary>
    public async Task<OperationResult<User>> SignInAsync(
        string login,
        string password,
        CancellationToken cancellationToken = default)
    {
        var normalized = (login ?? string.Empty).Trim().ToLowerInvariant();

        if (normalized.Length == 0 || string.IsNullOrEmpty(password))
        {
            return OperationResult<User>.Fail("Введите логин и пароль.");
        }

        var user = await _db.Users
            .FirstOrDefaultAsync(u => u.Login.ToLower() == normalized, cancellationToken);

        if (user is null || !PasswordHasher.Verify(password, user.PasswordHash))
        {
            // Одинаковый текст, чтобы нельзя было подобрать существующие логины.
            return OperationResult<User>.Fail("Неверный логин или пароль.");
        }

        if (user.IsBlocked)
        {
            return OperationResult<User>.Fail("Аккаунт заблокирован. Обратитесь к администратору.");
        }

        return OperationResult<User>.Ok(user);
    }

    /// <summary>
    /// Все пользователи для админского экрана, при необходимости — поиск
    /// по логину или имени без учёта регистра.
    /// </summary>
    public async Task<IReadOnlyList<UserListItem>> GetUsersAsync(
        string? search = null,
        CancellationToken cancellationToken = default)
    {
        var query = _db.Users.AsNoTracking();

        var term = search?.Trim();

        if (!string.IsNullOrEmpty(term))
        {
            query = query.Where(u =>
                u.Login.Contains(term) ||
                u.Name.Contains(term));
        }

        var rows = await query
            .OrderBy(u => u.Name)
            .ThenBy(u => u.Login)
            .ToListAsync(cancellationToken);

        return rows
            .Select(u => new UserListItem
            {
                Id = u.Id,
                Login = u.Login,
                Name = u.Name,
                Role = u.Role,
                CreatedAt = u.CreatedAt,
                AvatarUrl = u.AvatarUrl
            })
            .ToList();
    }

    /// <summary>Создание аккаунта администратором.</summary>
    public async Task<OperationResult<User>> CreateAccountAsync(
        int actorId,
        string login,
        string password,
        string name,
        UserRole role,
        CancellationToken cancellationToken = default)
    {
        var actorError = await CheckAdminAsync(actorId, cancellationToken);
        if (actorError is not null)
        {
            return OperationResult<User>.Fail(actorError);
        }

        if (!ValidationRules.IsValidLogin(login))
        {
            return OperationResult<User>.Fail(
                $"Логин: от {ValidationRules.LoginMinLength} до {ValidationRules.LoginMaxLength} символов, " +
                "латиница, цифры, «.», «_», «-».");
        }

        if (!ValidationRules.IsValidPassword(password))
        {
            return OperationResult<User>.Fail(
                $"Пароль должен быть не короче {ValidationRules.PasswordMinLength} символов.");
        }

        if (!ValidationRules.IsValidUserName(name))
        {
            return OperationResult<User>.Fail(
                $"Имя: от {ValidationRules.UserNameMinLength} до {ValidationRules.UserNameMaxLength} символов.");
        }

        var normalized = login.Trim().ToLowerInvariant();
        var exists = await _db.Users.AnyAsync(u => u.Login.ToLower() == normalized, cancellationToken);
        if (exists)
        {
            return OperationResult<User>.Fail("Такой логин уже занят.");
        }

        var user = new User
        {
            Login = login.Trim(),
            PasswordHash = PasswordHasher.Hash(password),
            Name = name.Trim(),
            Role = role,
            MustChangePassword = true,
            CreatedAt = DateTime.UtcNow
        };

        _db.Users.Add(user);
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult<User>.Ok(user);
    }

    /// <summary>
    /// Свободный логин для нового пользователя: «Иван Петров» → ivan.petrov,
    /// при занятости — ivan.petrov2, ivan.petrov3 и т.д.
    /// </summary>
    public async Task<string> SuggestLoginAsync(string name, CancellationToken cancellationToken = default)
    {
        var baseLogin = CredentialsGenerator.LoginFromName(name);

        if (!await _db.Users.AnyAsync(u => u.Login.ToLower() == baseLogin, cancellationToken))
        {
            return baseLogin;
        }

        for (var suffix = 2; suffix < 1000; suffix++)
        {
            var candidate = CredentialsGenerator.WithSuffix(baseLogin, suffix);
            if (!await _db.Users.AnyAsync(u => u.Login.ToLower() == candidate, cancellationToken))
            {
                return candidate;
            }
        }

        throw new InvalidOperationException("Не удалось подобрать свободный логин.");
    }

    /// <summary>Сброс пароля администратором: выдаётся новый временный пароль.</summary>
    public async Task<OperationResult> ResetPasswordAsync(
        int actorId,
        int userId,
        string newPassword,
        CancellationToken cancellationToken = default)
    {
        var actorError = await CheckAdminAsync(actorId, cancellationToken);
        if (actorError is not null)
        {
            return OperationResult.Fail(actorError);
        }

        if (!ValidationRules.IsValidPassword(newPassword))
        {
            return OperationResult.Fail(
                $"Пароль должен быть не короче {ValidationRules.PasswordMinLength} символов.");
        }

        var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);
        if (user is null)
        {
            return OperationResult.Fail("Пользователь не найден.");
        }

        user.PasswordHash = PasswordHasher.Hash(newPassword);
        user.MustChangePassword = true;
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>Смена роли. Только администратор и только другому пользователю (ФТ-4).</summary>
    public async Task<OperationResult> ChangeRoleAsync(
        int actorId,
        int userId,
        UserRole role,
        CancellationToken cancellationToken = default)
    {
        var actorError = await CheckAdminAsync(actorId, cancellationToken);
        if (actorError is not null)
        {
            return OperationResult.Fail(actorError);
        }

        if (actorId == userId)
        {
            return OperationResult.Fail("Нельзя изменить собственную роль.");
        }

        var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);
        if (user is null)
        {
            return OperationResult.Fail("Пользователь не найден.");
        }

        user.Role = role;
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>Блокировка и разблокировка аккаунта администратором.</summary>
    public async Task<OperationResult> SetBlockedAsync(
        int actorId,
        int userId,
        bool isBlocked,
        CancellationToken cancellationToken = default)
    {
        var actorError = await CheckAdminAsync(actorId, cancellationToken);
        if (actorError is not null)
        {
            return OperationResult.Fail(actorError);
        }

        if (actorId == userId)
        {
            return OperationResult.Fail("Нельзя заблокировать собственный аккаунт.");
        }

        var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);
        if (user is null)
        {
            return OperationResult.Fail("Пользователь не найден.");
        }

        user.IsBlocked = isBlocked;
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>
    /// Удаляет аккаунт вместе с его проектами. Отзывы, комментарии,
    /// избранное и закладки уходят каскадом, а рейтинги чужих проектов,
    /// где пользователь оставлял отзывы, пересчитываются.
    /// </summary>
    public async Task<OperationResult> DeleteUserAsync(
        int actorId,
        int userId,
        CancellationToken cancellationToken = default)
    {
        var actorError = await CheckAdminAsync(actorId, cancellationToken);
        if (actorError is not null)
        {
            return OperationResult.Fail(actorError);
        }

        if (actorId == userId)
        {
            return OperationResult.Fail("Нельзя удалить собственный аккаунт.");
        }

        var user = await _db.Users
            .FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);

        if (user is null)
        {
            return OperationResult.Fail("Пользователь не найден.");
        }

        if (user.Role == UserRole.Admin)
        {
            var admins = await _db.Users
                .CountAsync(u => u.Role == UserRole.Admin, cancellationToken);

            if (admins <= 1)
            {
                return OperationResult.Fail("Нельзя удалить последнего администратора.");
            }
        }

        var projects = await _db.Projects
            .Where(p => p.AuthorId == userId)
            .ToListAsync(cancellationToken);

        var projectIds = projects.Select(p => p.Id).ToList();

        // Чужие проекты, рейтинг которых изменится после удаления отзывов.
        var impactedProjectIds = await _db.Reviews
            .Where(r => r.AuthorId == userId && !projectIds.Contains(r.ProjectId))
            .Select(r => r.ProjectId)
            .Distinct()
            .ToListAsync(cancellationToken);

        var ownTransaction = _db.Database.CurrentTransaction is null;
        IDbContextTransaction? transaction = null;

        if (ownTransaction)
        {
            transaction = await _db.Database.BeginTransactionAsync(cancellationToken);
        }

        try
        {
            if (projects.Count > 0)
            {
                _db.Projects.RemoveRange(projects);
            }

            _db.Users.Remove(user);
            await _db.SaveChangesAsync(cancellationToken);

            if (impactedProjectIds.Count > 0)
            {
                var impacted = await _db.Projects
                    .Where(p => impactedProjectIds.Contains(p.Id) && !p.IsDeleted)
                    .ToListAsync(cancellationToken);

                foreach (var project in impacted)
                {
                    var reviews = await _db.Reviews
                        .Where(r => r.ProjectId == project.Id)
                        .ToListAsync(cancellationToken);

                    var published = reviews.Where(r => !r.IsHidden).ToList();

                    project.Rating = RatingCalculator.ProjectRating(published);
                    project.ReviewsCount = published.Count;
                    project.UpdatedAt = DateTime.UtcNow;
                }

                await _db.SaveChangesAsync(cancellationToken);
            }

            if (transaction is not null)
            {
                await transaction.CommitAsync(cancellationToken);
            }

            return OperationResult.Ok();
        }
        catch (DbUpdateException)
        {
            if (transaction is not null)
            {
                await transaction.RollbackAsync(cancellationToken);
            }

            return OperationResult.Fail(
                "Не удалось удалить пользователя: у него остались связанные данные.");
        }
        finally
        {
            if (transaction is not null)
            {
                await transaction.DisposeAsync();
            }
        }
    }

    private async Task<string?> CheckAdminAsync(int actorId, CancellationToken cancellationToken)
    {
        var actor = await _db.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == actorId, cancellationToken);

        if (actor is null)
        {
            return "Пользователь не найден.";
        }

        if (actor.Role != UserRole.Admin)
        {
            return "Действие доступно только администратору.";
        }

        if (actor.IsBlocked)
        {
            return "Аккаунт администратора заблокирован.";
        }

        return null;
    }
}
