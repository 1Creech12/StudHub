using Microsoft.EntityFrameworkCore;
using StudHub.Data;
using StudHub.Data.Services;
using StudHub.Domain.Entities;

namespace StudHub.Tests.Data;

public class FavoriteServiceTests
{
    private static AppDbContext CreateContext() =>
        new(new DbContextOptionsBuilder<AppDbContext>()
            .UseInMemoryDatabase($"studhub-{Guid.NewGuid()}")
            .Options);

    private static User User(string login, string name = "") => new()
    {
        Login = login,
        PasswordHash = "hash",
        Name = name
    };

    private static Project Project(
        User author,
        string title,
        DateTime createdAt,
        bool isDeleted = false) => new()
    {
        Title = title,
        Slug = $"project-{Guid.NewGuid():N}",
        ShortDescription = "Краткое описание проекта для теста.",
        FullDescription = "Полное описание проекта для теста.",
        Author = author,
        Category = "rpo",
        AppType = "web",
        CreatedAt = createdAt,
        UpdatedAt = createdAt,
        IsDeleted = isDeleted
    };

    [Fact]
    public async Task Get_ReturnsOnlyFavoritesOfCurrentUserOrderedByAddedAt()
    {
        await using var db = CreateContext();
        var owner = User("owner", "Владелец");
        var other = User("other", "Другой");
        var first = Project(owner, "Первый", DateTime.UtcNow.AddHours(-3));
        var second = Project(owner, "Второй", DateTime.UtcNow.AddHours(-2));
        var foreign = Project(owner, "Чужой", DateTime.UtcNow.AddHours(-1));

        db.AddRange(owner, other, first, second, foreign);
        db.Favorites.AddRange(
            new Favorite { User = owner, Project = second, CreatedAt = DateTime.UtcNow.AddMinutes(-2) },
            new Favorite { User = owner, Project = first, CreatedAt = DateTime.UtcNow.AddMinutes(-3) },
            new Favorite { User = other, Project = foreign, CreatedAt = DateTime.UtcNow.AddMinutes(-1) });
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        var result = await service.GetAsync(owner.Id);

        Assert.Equal(new[] { first.Id, second.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task Get_ExcludesDeletedProjects()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var active = Project(user, "Активный", DateTime.UtcNow.AddHours(-2));
        var deleted = Project(user, "Удалённый", DateTime.UtcNow.AddHours(-1), isDeleted: true);

        db.AddRange(user, active, deleted);
        db.Favorites.AddRange(
            new Favorite { User = user, Project = active, CreatedAt = DateTime.UtcNow.AddMinutes(-2) },
            new Favorite { User = user, Project = deleted, CreatedAt = DateTime.UtcNow.AddMinutes(-1) });
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Equal(new[] { active.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task Get_SameAddedAt_OrdersByProjectId()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var first = Project(user, "Первый", DateTime.UtcNow.AddHours(-2));
        var second = Project(user, "Второй", DateTime.UtcNow.AddHours(-1));

        db.AddRange(user, first, second);
        await db.SaveChangesAsync();

        var addedAt = DateTime.UtcNow.AddHours(-1);
        db.Favorites.AddRange(
            new Favorite { UserId = user.Id, ProjectId = second.Id, CreatedAt = addedAt },
            new Favorite { UserId = user.Id, ProjectId = first.Id, CreatedAt = addedAt });
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Equal(new[] { first.Id, second.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task Get_WithoutFavorites_ReturnsEmpty()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        db.Users.Add(user);
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Empty(result);
    }

    [Fact]
    public async Task IsFavorite_MarkedProject_ReturnsTrue()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var project = Project(user, "Проект", DateTime.UtcNow);

        db.AddRange(user, project);
        db.Favorites.Add(new Favorite
        {
            User = user,
            Project = project,
            CreatedAt = DateTime.UtcNow
        });
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        Assert.True(await service.IsFavoriteAsync(user.Id, project.Id));
    }

    [Fact]
    public async Task IsFavorite_UnmarkedOrOtherUsersProject_ReturnsFalse()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var other = User("other", "Другой");
        var markedByOther = Project(user, "Отмечен другим", DateTime.UtcNow.AddHours(-2));
        var notMarked = Project(user, "Не отмечен", DateTime.UtcNow.AddHours(-1));

        db.AddRange(user, other, markedByOther, notMarked);
        db.Favorites.Add(new Favorite
        {
            User = other,
            Project = markedByOther,
            CreatedAt = DateTime.UtcNow
        });
        await db.SaveChangesAsync();

        var service = new FavoriteService(db);

        Assert.False(await service.IsFavoriteAsync(user.Id, notMarked.Id));
        Assert.False(await service.IsFavoriteAsync(user.Id, markedByOther.Id));
    }
}
