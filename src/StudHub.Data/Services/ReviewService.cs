using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
using StudHub.Domain.Models;
using StudHub.Domain.Services;

namespace StudHub.Data.Services;

/// <summary>
/// Отзывы: чтение для экранов и запись автором отзыва.
/// После добавления, изменения и удаления пересчитывается рейтинг проекта.
/// </summary>
public class ReviewService
{
    private readonly AppDbContext _db;

    public ReviewService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>
    /// Отзывы пользователя на другие проекты: только опубликованные и только
    /// по неудалённым проектам, сначала новые.
    /// </summary>
    public async Task<IReadOnlyList<ReviewListItem>> GetByUserAsync(
        int userId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Reviews
            .AsNoTracking()
            .Where(r => r.AuthorId == userId &&
                        r.Project.AuthorId != userId &&
                        !r.Project.IsDeleted &&
                        !r.IsHidden)
            .OrderByDescending(r => r.CreatedAt)
            .ThenByDescending(r => r.Id)
            .Include(r => r.Project)
            .ToListAsync(cancellationToken);

        return rows
            .Select(r => new ReviewListItem
            {
                Id = r.Id,
                ProjectId = r.ProjectId,
                ProjectTitle = r.Project.Title,
                OverallScore = r.OverallScore,
                Text = r.Text,
                CreatedAt = r.CreatedAt
            })
            .ToList();
    }

    /// <summary>
    /// Опубликованные отзывы проекта для вкладки «Отзывы»: скрытые не попадают,
    /// сначала новые. В строке есть роль автора — по ней экран решает,
    /// показывать ли бейдж преподавателя.
    /// </summary>
    public async Task<IReadOnlyList<ProjectReviewItem>> GetForProjectAsync(
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Reviews
            .AsNoTracking()
            .Where(r => r.ProjectId == projectId && !r.IsHidden)
            .OrderByDescending(r => r.CreatedAt)
            .ThenByDescending(r => r.Id)
            .Include(r => r.Author)
            .ToListAsync(cancellationToken);

        return rows
            .Select(r => new ProjectReviewItem
            {
                Id = r.Id,
                AuthorId = r.AuthorId,
                AuthorName = string.IsNullOrWhiteSpace(r.Author.Name)
                    ? r.Author.Login
                    : r.Author.Name,
                AuthorRole = r.Author.Role,
                CreatedAt = r.CreatedAt,
                TaskAndRelevanceScore = r.TaskAndRelevanceScore,
                TechnicalImplementationScore = r.TechnicalImplementationScore,
                InterfaceAndUsabilityScore = r.InterfaceAndUsabilityScore,
                PerformanceAndDemoScore = r.PerformanceAndDemoScore,
                DocumentationAndPresentationScore = r.DocumentationAndPresentationScore,
                OverallScore = r.OverallScore,
                Text = r.Text
            })
            .ToList();
    }

    /// <summary>
    /// Добавляет отзыв пользователя на чужой проект и пересчитывает рейтинг.
    /// Один пользователь — один отзыв на проект.
    /// </summary>
    public async Task<OperationResult> AddAsync(
        int userId,
        int projectId,
        ReviewInput input,
        CancellationToken cancellationToken = default)
    {
        if (!TryValidate(input, out var error))
        {
            return OperationResult.Fail(error);
        }

        var project = await _db.Projects
            .FirstOrDefaultAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (project is null)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        if (project.AuthorId == userId)
        {
            return OperationResult.Fail("Нельзя оценивать свой проект.");
        }

        var alreadyReviewed = await _db.Reviews
            .AnyAsync(
                r => r.ProjectId == projectId && r.AuthorId == userId,
                cancellationToken);

        if (alreadyReviewed)
        {
            return OperationResult.Fail("Вы уже оставляли отзыв на этот проект.");
        }

        var review = new Review
        {
            ProjectId = projectId,
            AuthorId = userId,
            TaskAndRelevanceScore = input.TaskAndRelevanceScore,
            TechnicalImplementationScore = input.TechnicalImplementationScore,
            InterfaceAndUsabilityScore = input.InterfaceAndUsabilityScore,
            PerformanceAndDemoScore = input.PerformanceAndDemoScore,
            DocumentationAndPresentationScore = input.DocumentationAndPresentationScore,
            Text = input.Text.Trim(),
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow
        };

        var reviews = await _db.Reviews
            .Where(r => r.ProjectId == projectId)
            .ToListAsync(cancellationToken);

        reviews.Add(review);
        _db.Reviews.Add(review);
        ApplyRating(project, reviews);

        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException)
        {
            return OperationResult.Fail("Вы уже оставляли отзыв на этот проект.");
        }

        return OperationResult.Ok();
    }

    /// <summary>Изменяет свой отзыв и пересчитывает рейтинг проекта.</summary>
    public async Task<OperationResult> UpdateAsync(
        int userId,
        int reviewId,
        ReviewInput input,
        CancellationToken cancellationToken = default)
    {
        if (!TryValidate(input, out var error))
        {
            return OperationResult.Fail(error);
        }

        var review = await _db.Reviews
            .FirstOrDefaultAsync(r => r.Id == reviewId, cancellationToken);

        if (review is null)
        {
            return OperationResult.Fail("Отзыв не найден.");
        }

        if (review.AuthorId != userId)
        {
            return OperationResult.Fail("Можно изменять только свой отзыв.");
        }

        var project = await _db.Projects
            .FirstOrDefaultAsync(
                p => p.Id == review.ProjectId && !p.IsDeleted,
                cancellationToken);

        if (project is null)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        var reviews = await _db.Reviews
            .Where(r => r.ProjectId == review.ProjectId)
            .ToListAsync(cancellationToken);

        review.TaskAndRelevanceScore = input.TaskAndRelevanceScore;
        review.TechnicalImplementationScore = input.TechnicalImplementationScore;
        review.InterfaceAndUsabilityScore = input.InterfaceAndUsabilityScore;
        review.PerformanceAndDemoScore = input.PerformanceAndDemoScore;
        review.DocumentationAndPresentationScore = input.DocumentationAndPresentationScore;
        review.Text = input.Text.Trim();
        review.UpdatedAt = DateTime.UtcNow;

        ApplyRating(project, reviews);

        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>Удаляет свой отзыв и пересчитывает рейтинг проекта.</summary>
    public async Task<OperationResult> DeleteAsync(
        int userId,
        int reviewId,
        CancellationToken cancellationToken = default)
    {
        var review = await _db.Reviews
            .FirstOrDefaultAsync(r => r.Id == reviewId, cancellationToken);

        if (review is null)
        {
            return OperationResult.Fail("Отзыв не найден.");
        }

        if (review.AuthorId != userId)
        {
            return OperationResult.Fail("Можно удалять только свой отзыв.");
        }

        var project = await _db.Projects
            .FirstOrDefaultAsync(
                p => p.Id == review.ProjectId && !p.IsDeleted,
                cancellationToken);

        var reviews = await _db.Reviews
            .Where(r => r.ProjectId == review.ProjectId)
            .ToListAsync(cancellationToken);

        reviews.Remove(review);
        _db.Reviews.Remove(review);

        if (project is not null)
        {
            ApplyRating(project, reviews);
        }

        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>
    /// Скрывает или возвращает отзыв. Доступно только администратору,
    /// рейтинг проекта пересчитывается (ФТ-21).
    /// </summary>
    public async Task<OperationResult> SetHiddenAsync(
        int adminUserId,
        int reviewId,
        bool hidden,
        CancellationToken cancellationToken = default)
    {
        var admin = await _db.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == adminUserId, cancellationToken);

        if (admin is null || admin.Role != UserRole.Admin)
        {
            return OperationResult.Fail("Скрывать отзывы может только администратор.");
        }

        var review = await _db.Reviews
            .FirstOrDefaultAsync(r => r.Id == reviewId, cancellationToken);

        if (review is null)
        {
            return OperationResult.Fail("Отзыв не найден.");
        }

        var project = await _db.Projects
            .FirstOrDefaultAsync(
                p => p.Id == review.ProjectId && !p.IsDeleted,
                cancellationToken);

        var reviews = await _db.Reviews
            .Where(r => r.ProjectId == review.ProjectId)
            .ToListAsync(cancellationToken);

        review.IsHidden = hidden;

        if (project is not null)
        {
            ApplyRating(project, reviews);
        }

        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    private static bool TryValidate(ReviewInput input, out string error)
    {
        if (!ValidationRules.IsValidScore(input.TaskAndRelevanceScore) ||
            !ValidationRules.IsValidScore(input.TechnicalImplementationScore) ||
            !ValidationRules.IsValidScore(input.InterfaceAndUsabilityScore) ||
            !ValidationRules.IsValidScore(input.PerformanceAndDemoScore) ||
            !ValidationRules.IsValidScore(input.DocumentationAndPresentationScore))
        {
            error = "Оценки должны быть от 1 до 5.";
            return false;
        }

        var text = input.Text?.Trim() ?? string.Empty;

        if (text.Length < ValidationRules.ReviewTextMinLength)
        {
            error = $"Текст отзыва — не короче {ValidationRules.ReviewTextMinLength} символов.";
            return false;
        }

        if (text.Length > ValidationRules.ReviewTextMaxLength)
        {
            error = $"Текст отзыва — не длиннее {ValidationRules.ReviewTextMaxLength} символов.";
            return false;
        }

        error = string.Empty;
        return true;
    }

    private static void ApplyRating(Project project, IReadOnlyCollection<Review> reviews)
    {
        var published = reviews.Where(r => !r.IsHidden).ToList();

        project.Rating = RatingCalculator.ProjectRating(published);
        project.ReviewsCount = published.Count;
        project.UpdatedAt = DateTime.UtcNow;
    }
}
