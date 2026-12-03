using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Отзывы, полученные на проекты пользователя — вкладка «Отзывы»
/// на экране «Мои проекты».
/// </summary>
public class ReviewService
{
    private readonly AppDbContext _db;

    public ReviewService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>
    /// Отзывы на проекты автора: только опубликованные и только по неудалённым
    /// проектам, сначала новые.
    /// </summary>
    public async Task<IReadOnlyList<ReviewListItem>> GetForAuthorProjectsAsync(
        int authorId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Reviews
            .AsNoTracking()
            .Where(r => r.Project.AuthorId == authorId &&
                        !r.Project.IsDeleted &&
                        !r.IsHidden)
            .OrderByDescending(r => r.CreatedAt)
            .ThenByDescending(r => r.Id)
            .Include(r => r.Project)
            .Include(r => r.Author)
            .ToListAsync(cancellationToken);

        return rows
            .Select(r => new ReviewListItem
            {
                Id = r.Id,
                ProjectId = r.ProjectId,
                ProjectTitle = r.Project.Title,
                AuthorName = string.IsNullOrWhiteSpace(r.Author.Name)
                    ? r.Author.Login
                    : r.Author.Name,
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
}
