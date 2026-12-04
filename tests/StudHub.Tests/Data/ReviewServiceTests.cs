using Microsoft.EntityFrameworkCore;
using StudHub.Data;
using StudHub.Data.Services;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;

namespace StudHub.Tests.Data;

public class ReviewServiceTests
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
    public async Task GetByUser_ReturnsOnlyReviewsOnOtherProjects()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var other = User("teacher", "Преподаватель", UserRole.Teacher);
        var foreignProject = Project(other, "Чужой проект", DateTime.UtcNow);
        var ownProject = Project(user, "Свой проект", DateTime.UtcNow);
        var thirdProject = Project(other, "Третий проект", DateTime.UtcNow);

        var ownReview = Review(foreignProject, user, 5, DateTime.UtcNow.AddHours(-3));
        var reviewOnOwnProject = Review(ownProject, user, 4, DateTime.UtcNow.AddHours(-2));
        var foreignReview = Review(thirdProject, other, 3, DateTime.UtcNow.AddHours(-1));

        db.AddRange(user, other, foreignProject, ownProject, thirdProject);
        db.Reviews.AddRange(ownReview, reviewOnOwnProject, foreignReview);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetByUserAsync(user.Id);

        var item = Assert.Single(result);
        Assert.Equal(ownReview.Id, item.Id);
        Assert.Equal(foreignProject.Id, item.ProjectId);
        Assert.Equal("Чужой проект", item.ProjectTitle);
    }

    [Fact]
    public async Task GetByUser_ExcludesHiddenReviewsAndDeletedProjects()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var other = User("teacher", "Преподаватель", UserRole.Teacher);
        var active = Project(other, "Активный", DateTime.UtcNow);
        var deleted = Project(other, "Удалённый", DateTime.UtcNow, isDeleted: true);

        var published = Review(active, user, 5, DateTime.UtcNow.AddHours(-3));
        var hidden = Review(active, user, 4, DateTime.UtcNow.AddHours(-2), isHidden: true);
        var onDeleted = Review(deleted, user, 3, DateTime.UtcNow.AddHours(-1));

        db.AddRange(user, other, active, deleted);
        db.Reviews.AddRange(published, hidden, onDeleted);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetByUserAsync(user.Id);

        Assert.Equal(new[] { published.Id }, result.Select(r => r.Id));
    }

    [Fact]
    public async Task GetByUser_OrdersNewestFirst()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        var other = User("teacher", "Преподаватель", UserRole.Teacher);
        var firstProject = Project(other, "Первый", DateTime.UtcNow);
        var secondProject = Project(other, "Второй", DateTime.UtcNow);
        var thirdProject = Project(other, "Третий", DateTime.UtcNow);

        var old = Review(firstProject, user, 5, DateTime.UtcNow.AddDays(-3));
        var middle = Review(secondProject, user, 4, DateTime.UtcNow.AddDays(-2));
        var newest = Review(thirdProject, user, 3, DateTime.UtcNow.AddDays(-1));

        db.AddRange(user, other, firstProject, secondProject, thirdProject);
        db.Reviews.AddRange(old, middle, newest);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetByUserAsync(user.Id);

        Assert.Equal(new[] { newest.Id, middle.Id, old.Id }, result.Select(r => r.Id));
    }

    [Fact]
    public async Task GetByUser_WithoutReviews_ReturnsEmpty()
    {
        await using var db = CreateContext();
        var user = User("student", "Студент");
        db.Users.Add(user);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetByUserAsync(user.Id);

        Assert.Empty(result);
    }

    [Fact]
    public async Task GetForProject_ReturnsOnlyPublishedNewestFirst()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var project = Project(author, "Проект", DateTime.UtcNow);
        var first = User("first", "Первый");
        var second = User("second", "Второй");
        var hiddenAuthor = User("hidden", "Скрытый");

        var old = Review(project, first, 5, DateTime.UtcNow.AddDays(-3));
        var middle = Review(project, second, 4, DateTime.UtcNow.AddDays(-2));
        var hidden = Review(project, hiddenAuthor, 1, DateTime.UtcNow.AddDays(-1), isHidden: true);

        db.AddRange(author, first, second, hiddenAuthor, project);
        db.Reviews.AddRange(old, middle, hidden);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetForProjectAsync(project.Id);

        Assert.Equal(new[] { middle.Id, old.Id }, result.Select(r => r.Id));
    }

    [Fact]
    public async Task GetForProject_UsesAuthorNameFallbackAndRole()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var project = Project(author, "Проект", DateTime.UtcNow);
        var named = User("ivan", "Иван Петров", UserRole.Teacher);
        var unnamed = User("student_x", "", UserRole.Student);

        var namedReview = Review(project, named, 5, DateTime.UtcNow.AddHours(-2));
        var unnamedReview = Review(project, unnamed, 4, DateTime.UtcNow.AddHours(-1));

        db.AddRange(author, named, unnamed, project);
        db.Reviews.AddRange(namedReview, unnamedReview);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetForProjectAsync(project.Id);

        var fallback = Assert.Single(result, r => r.AuthorId == unnamed.Id);
        Assert.Equal("student_x", fallback.AuthorName);
        Assert.Equal(UserRole.Student, fallback.AuthorRole);

        var withName = Assert.Single(result, r => r.AuthorId == named.Id);
        Assert.Equal("Иван Петров", withName.AuthorName);
        Assert.Equal(UserRole.Teacher, withName.AuthorRole);
    }

    [Fact]
    public async Task GetForProject_PassesScoresAndOverall()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var reviewer = User("reviewer", "Рецензент");
        var project = Project(author, "Проект", DateTime.UtcNow);
        var review = Review(project, reviewer, 5, 4, 3, 2, 1, DateTime.UtcNow);

        db.AddRange(author, reviewer, project);
        db.Reviews.Add(review);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var item = Assert.Single(await service.GetForProjectAsync(project.Id));

        Assert.Equal(5, item.TaskAndRelevanceScore);
        Assert.Equal(4, item.TechnicalImplementationScore);
        Assert.Equal(3, item.InterfaceAndUsabilityScore);
        Assert.Equal(2, item.PerformanceAndDemoScore);
        Assert.Equal(1, item.DocumentationAndPresentationScore);
        Assert.Equal(3.0, item.OverallScore);
        Assert.Equal(review.Text, item.Text);
    }

    [Fact]
    public async Task GetForProject_WithoutReviews_ReturnsEmpty()
    {
        await using var db = CreateContext();
        var author = User("author", "Автор");
        var project = Project(author, "Проект", DateTime.UtcNow);
        db.AddRange(author, project);
        await db.SaveChangesAsync();

        var service = new ReviewService(db);

        var result = await service.GetForProjectAsync(project.Id);

        Assert.Empty(result);
    }
}
