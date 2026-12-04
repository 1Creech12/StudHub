using Microsoft.EntityFrameworkCore;
using StudHub.Data;
using StudHub.Data.Services;
using StudHub.Domain.Entities;

namespace StudHub.Tests.Data;

public class BookmarkServiceTests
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
        Rating = 4.5,
        ReviewsCount = 2,
        CreatedAt = createdAt,
        UpdatedAt = createdAt,
        IsDeleted = isDeleted
    };

    [Fact]
    public async Task Get_ReturnsOnlyBookmarksOfCurrentUser()
    {
        await using var db = CreateContext();
        var owner = User("owner", "Владелец");
        var other = User("other", "Другой");
        var first = Project(owner, "Первый проект", DateTime.UtcNow.AddHours(-3));
        var second = Project(owner, "Второй проект", DateTime.UtcNow.AddHours(-2));
        var foreign = Project(other, "Чужой проект", DateTime.UtcNow.AddHours(-1));

        db.AddRange(owner, other, first, second, foreign);
        db.Bookmarks.AddRange(
            new Bookmark { User = owner, Project = first, CreatedAt = DateTime.UtcNow.AddMinutes(-3) },
            new Bookmark { User = owner, Project = second, CreatedAt = DateTime.UtcNow.AddMinutes(-2) },
            new Bookmark { User = other, Project = foreign, CreatedAt = DateTime.UtcNow.AddMinutes(-1) });
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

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
        db.Bookmarks.AddRange(
            new Bookmark { User = user, Project = active, CreatedAt = DateTime.UtcNow.AddMinutes(-2) },
            new Bookmark { User = user, Project = deleted, CreatedAt = DateTime.UtcNow.AddMinutes(-1) });
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Equal(new[] { active.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task Get_OrdersByAddedAtThenProjectId()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var first = Project(user, "Первый", DateTime.UtcNow.AddHours(-3));
        var second = Project(user, "Второй", DateTime.UtcNow.AddHours(-2));
        var third = Project(user, "Третий", DateTime.UtcNow.AddHours(-1));

        db.AddRange(user, first, second, third);
        await db.SaveChangesAsync();

        var baseTime = DateTime.UtcNow.AddHours(-1);
        db.Bookmarks.AddRange(
            new Bookmark { UserId = user.Id, ProjectId = second.Id, CreatedAt = baseTime.AddMinutes(2) },
            new Bookmark { UserId = user.Id, ProjectId = first.Id, CreatedAt = baseTime },
            new Bookmark { UserId = user.Id, ProjectId = third.Id, CreatedAt = baseTime.AddMinutes(1) });
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Equal(new[] { first.Id, third.Id, second.Id }, result.Select(c => c.Id));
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
        db.Bookmarks.AddRange(
            new Bookmark { UserId = user.Id, ProjectId = second.Id, CreatedAt = addedAt },
            new Bookmark { UserId = user.Id, ProjectId = first.Id, CreatedAt = addedAt });
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Equal(new[] { first.Id, second.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task Get_WithoutBookmarks_ReturnsEmptyList()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        db.Users.Add(user);
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

        var result = await service.GetAsync(user.Id);

        Assert.Empty(result);
    }

    [Fact]
    public async Task Get_MapsCardWithAuthorFallbackAndSortedTags()
    {
        await using var db = CreateContext();
        var user = User("student");
        var project = Project(user, "Проект с тегами", DateTime.UtcNow);
        var sql = new Tag { Name = "SQL", Slug = "sql", GroupName = "general" };
        var csharp = new Tag { Name = "C#", Slug = "csharp", GroupName = "general" };

        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = sql });
        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = csharp });

        db.AddRange(user, project, sql, csharp);
        db.Bookmarks.Add(new Bookmark
        {
            User = user,
            Project = project,
            CreatedAt = DateTime.UtcNow
        });
        await db.SaveChangesAsync();

        var service = new BookmarkService(db);

        var card = Assert.Single(await service.GetAsync(user.Id));

        Assert.Equal(project.Title, card.Title);
        Assert.Equal("student", card.AuthorName);
        Assert.Equal(new[] { "C#", "SQL" }, card.Tags);
        Assert.Equal(4.5, card.Rating);
        Assert.Equal(2, card.ReviewsCount);
    }
}
