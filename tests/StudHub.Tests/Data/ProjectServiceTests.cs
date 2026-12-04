using Microsoft.EntityFrameworkCore;
using StudHub.Data;
using StudHub.Data.Services;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
using StudHub.Domain.Models;

namespace StudHub.Tests.Data;

public class ProjectServiceTests
{
    private static AppDbContext CreateContext() =>
        new(new DbContextOptionsBuilder<AppDbContext>()
            .UseInMemoryDatabase($"studhub-{Guid.NewGuid()}")
            .Options);

    private static User User(string login, string name = "", UserRole role = UserRole.Student) => new()
    {
        Login = login,
        PasswordHash = "hash",
        Name = name,
        Role = role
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

    private static Review Review(
        Project project,
        User author,
        int score,
        DateTime createdAt,
        bool isHidden = false) =>
        Review(project, author, score, score, score, score, score, createdAt, isHidden);

    private static Review Review(
        Project project,
        User author,
        int task,
        int technical,
        int ui,
        int performance,
        int documentation,
        DateTime createdAt,
        bool isHidden = false) => new()
    {
        Project = project,
        Author = author,
        TaskAndRelevanceScore = task,
        TechnicalImplementationScore = technical,
        InterfaceAndUsabilityScore = ui,
        PerformanceAndDemoScore = performance,
        DocumentationAndPresentationScore = documentation,
        Text = "Текст отзыва достаточной длины для проверки.",
        IsHidden = isHidden,
        CreatedAt = createdAt,
        UpdatedAt = createdAt
    };

    [Fact]
    public async Task GetByAuthor_ReturnsOnlyOwnActiveProjects_NewestFirst()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var other = User("other", "Другой");
        var old = Project(author, "Старый", DateTime.UtcNow.AddDays(-3));
        var middle = Project(author, "Средний", DateTime.UtcNow.AddDays(-2));
        var newest = Project(author, "Новый", DateTime.UtcNow.AddDays(-1));
        var deleted = Project(author, "Удалённый", DateTime.UtcNow, isDeleted: true);
        var foreign = Project(other, "Чужой", DateTime.UtcNow.AddDays(-1));

        db.AddRange(author, other, old, middle, newest, deleted, foreign);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var result = await service.GetByAuthorAsync(author.Id);

        Assert.Equal(new[] { newest.Id, middle.Id, old.Id }, result.Select(c => c.Id));
    }

    [Fact]
    public async Task GetByAuthor_MapsCardWithAuthorFallbackAndTags()
    {
        await using var db = CreateContext();
        var author = User("student", "");
        var project = Project(author, "Проект", DateTime.UtcNow);
        var sql = new Tag { Name = "SQL", Slug = "sql" };
        var csharp = new Tag { Name = "C#", Slug = "csharp" };

        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = sql });
        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = csharp });

        db.AddRange(author, project, sql, csharp);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var card = Assert.Single(await service.GetByAuthorAsync(author.Id));

        Assert.Equal(project.Title, card.Title);
        Assert.Equal("student", card.AuthorName);
        Assert.Equal(new[] { "C#", "SQL" }, card.Tags);
        Assert.Equal(4.5, card.Rating);
        Assert.Equal(2, card.ReviewsCount);
    }

    [Fact]
    public async Task GetByAuthor_WithoutProjects_ReturnsEmpty()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        db.Users.Add(author);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var result = await service.GetByAuthorAsync(author.Id);

        Assert.Empty(result);
    }

    [Fact]
    public async Task GetById_ReturnsFullCardWithAuthorTagsAndLinks()
    {
        await using var db = CreateContext();
        var author = User("maria", "Мария Смирнова", UserRole.Teacher);
        var project = Project(author, "Полная карточка", DateTime.UtcNow.AddDays(-1));
        project.IsVerified = true;
        var sql = new Tag { Name = "SQL", Slug = "sql" };
        var csharp = new Tag { Name = "C#", Slug = "csharp" };

        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = sql });
        project.ProjectTags.Add(new ProjectTag { Project = project, Tag = csharp });
        project.Links.Add(new ProjectLink
        {
            Project = project,
            Title = "Репозиторий",
            Url = "https://github.com/studhub/project"
        });
        project.Links.Add(new ProjectLink
        {
            Project = project,
            Title = "Демо",
            Url = "https://demo.studhub.local/project"
        });

        db.AddRange(author, project, sql, csharp);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var detail = await service.GetByIdAsync(project.Id);

        Assert.NotNull(detail);
        Assert.Equal(project.Id, detail!.Id);
        Assert.Equal(project.Slug, detail.Slug);
        Assert.Equal(project.Title, detail.Title);
        Assert.Equal(project.ShortDescription, detail.ShortDescription);
        Assert.Equal(project.FullDescription, detail.FullDescription);
        Assert.Equal(author.Id, detail.AuthorId);
        Assert.Equal("Мария Смирнова", detail.AuthorName);
        Assert.Equal(UserRole.Teacher, detail.AuthorRole);
        Assert.True(detail.IsVerified);
        Assert.Equal(new[] { "C#", "SQL" }, detail.Tags);
        Assert.Equal(
            new[] { "Репозиторий", "Демо" },
            detail.Links.Select(link => link.Title));
        Assert.Equal(
            new[] { "https://github.com/studhub/project", "https://demo.studhub.local/project" },
            detail.Links.Select(link => link.Url));
    }

    [Fact]
    public async Task GetById_DeletedOrMissingProject_ReturnsNull()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var deleted = Project(author, "Удалённый", DateTime.UtcNow, isDeleted: true);
        db.AddRange(author, deleted);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        Assert.Null(await service.GetByIdAsync(deleted.Id));
        Assert.Null(await service.GetByIdAsync(int.MaxValue));
    }

    [Fact]
    public async Task GetById_AveragesAndDistributionIgnoreHiddenReviews()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var project = Project(author, "С отзывами", DateTime.UtcNow);
        var publishedOne = User("one", "Первый");
        var publishedTwo = User("two", "Второй");
        var hiddenAuthor = User("hidden", "Скрытый");

        var first = Review(project, publishedOne, 5, 4, 3, 2, 1, DateTime.UtcNow.AddDays(-3));
        var second = Review(project, publishedTwo, 1, 2, 3, 4, 5, DateTime.UtcNow.AddDays(-2));
        var hidden = Review(project, hiddenAuthor, 1, 1, 1, 1, 1, DateTime.UtcNow.AddDays(-1), isHidden: true);

        db.AddRange(author, publishedOne, publishedTwo, hiddenAuthor, project, first, second, hidden);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var detail = await service.GetByIdAsync(project.Id);

        Assert.NotNull(detail);
        Assert.All(
            detail!.CriterionAverages.Values,
            average => Assert.Equal(3.0, average));
        Assert.Equal(0, detail.RatingDistribution[1]);
        Assert.Equal(0, detail.RatingDistribution[2]);
        Assert.Equal(2, detail.RatingDistribution[3]);
        Assert.Equal(0, detail.RatingDistribution[4]);
        Assert.Equal(0, detail.RatingDistribution[5]);
    }

    [Fact]
    public async Task GetById_WithoutReviews_ReturnsZeroAveragesAndDistribution()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var project = Project(author, "Без отзывов", DateTime.UtcNow);
        project.Rating = 0;
        project.ReviewsCount = 0;
        db.AddRange(author, project);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var detail = await service.GetByIdAsync(project.Id);

        Assert.NotNull(detail);
        Assert.All(
            detail!.CriterionAverages.Values,
            average => Assert.Equal(0.0, average));
        Assert.Equal(5, detail.RatingDistribution.Count);
        Assert.All(detail.RatingDistribution.Values, count => Assert.Equal(0, count));
        Assert.Equal(0.0, detail.Rating);
        Assert.Equal(0, detail.ReviewsCount);
    }

[Fact]
    public async Task GetPage_SearchText_FindsByTitleShortDescriptionAndTag()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var byTitle = Project(author, "Поиск в названии", DateTime.UtcNow.AddDays(-4));
        var byDescription = Project(author, "Описание", DateTime.UtcNow.AddDays(-3));
        byDescription.ShortDescription = "Проект про Поиск данных";
        var searchTag = new Tag { Name = "Поиск", Slug = "search" };
        var byTag = Project(author, "Тег", DateTime.UtcNow.AddDays(-2));
        byTag.ProjectTags.Add(new ProjectTag { Project = byTag, Tag = searchTag });
        var noMatch = Project(author, "Другое", DateTime.UtcNow.AddDays(-1));
        var deleted = Project(author, "Поиск удалённый", DateTime.UtcNow, isDeleted: true);

        db.AddRange(author, byTitle, byDescription, byTag, noMatch, deleted, searchTag);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var result = await service.GetPageAsync(new ProjectQuery { SearchText = "Поиск" });

        var ids = result.Items.Select(c => c.Id).ToHashSet();
        Assert.Equal(3, result.TotalCount);
        Assert.Equal(3, ids.Count);
        Assert.Contains(byTitle.Id, ids);
        Assert.Contains(byDescription.Id, ids);
        Assert.Contains(byTag.Id, ids);
        Assert.DoesNotContain(noMatch.Id, ids);
        Assert.DoesNotContain(deleted.Id, ids);
    }

    [Fact]
    public async Task GetPage_SelectedTag_FiltersByExactTag()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var sql = new Tag { Name = "SQL", Slug = "sql" };
        var sqlite = new Tag { Name = "SQLite", Slug = "sqlite" };
        var csharp = new Tag { Name = "C#", Slug = "csharp" };
        var sqlProject = Project(author, "Только SQL", DateTime.UtcNow.AddDays(-5));
        var bothProject = Project(author, "SQL и C#", DateTime.UtcNow.AddDays(-4));
        var sqliteProject = Project(author, "Похожий тег", DateTime.UtcNow.AddDays(-3));
        var csharpProject = Project(author, "Только C#", DateTime.UtcNow.AddDays(-2));
        var noTagProject = Project(author, "Без тегов", DateTime.UtcNow.AddDays(-1));

        sqlProject.ProjectTags.Add(new ProjectTag { Project = sqlProject, Tag = sql });
        bothProject.ProjectTags.Add(new ProjectTag { Project = bothProject, Tag = sql });
        bothProject.ProjectTags.Add(new ProjectTag { Project = bothProject, Tag = csharp });
        sqliteProject.ProjectTags.Add(new ProjectTag { Project = sqliteProject, Tag = sqlite });
        csharpProject.ProjectTags.Add(new ProjectTag { Project = csharpProject, Tag = csharp });

        db.AddRange(
            author,
            sql, sqlite, csharp,
            sqlProject, bothProject, sqliteProject, csharpProject, noTagProject);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var result = await service.GetPageAsync(new ProjectQuery { SelectedTag = "SQL" });

        var ids = result.Items.Select(c => c.Id).ToHashSet();
        Assert.Equal(2, result.TotalCount);
        Assert.Equal(2, ids.Count);
        Assert.Contains(sqlProject.Id, ids);
        Assert.Contains(bothProject.Id, ids);
        Assert.DoesNotContain(sqliteProject.Id, ids);
        Assert.DoesNotContain(csharpProject.Id, ids);
        Assert.DoesNotContain(noTagProject.Id, ids);
    }

    [Fact]
    public async Task GetPage_DefaultSort_ReturnsActiveProjectsNewestFirst()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var old = Project(author, "Старый", DateTime.UtcNow.AddDays(-3));
        var middle = Project(author, "Средний", DateTime.UtcNow.AddDays(-2));
        var newest = Project(author, "Новый", DateTime.UtcNow.AddDays(-1));
        var deleted = Project(author, "Удалённый новый", DateTime.UtcNow, isDeleted: true);

        db.AddRange(author, old, middle, newest, deleted);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);

        var result = await service.GetPageAsync(new ProjectQuery());

        Assert.Equal(3, result.TotalCount);
        Assert.Equal(
            new[] { newest.Id, middle.Id, old.Id },
            result.Items.Select(c => c.Id));
    }

    [Fact]
    public async Task GetPage_EmptyQuery_ReturnsAllActiveProjects()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var old = Project(author, "Первый", DateTime.UtcNow.AddDays(-2));
        var newest = Project(author, "Второй", DateTime.UtcNow.AddDays(-1));
        var deleted = Project(author, "Удалённый", DateTime.UtcNow, isDeleted: true);

        db.AddRange(author, old, newest, deleted);
        await db.SaveChangesAsync();

        var service = new ProjectService(db);
        var queries = new[]
        {
            new ProjectQuery(),
            new ProjectQuery { SearchText = "" },
            new ProjectQuery { SearchText = "   " },
            new ProjectQuery { SelectedTag = "" },
            new ProjectQuery { SelectedTag = "   " }
        };

        foreach (var query in queries)
        {
            var result = await service.GetPageAsync(query);

            Assert.Equal(2, result.TotalCount);
            Assert.Equal(
                new[] { newest.Id, old.Id },
                result.Items.Select(c => c.Id));
        }
    }
}
