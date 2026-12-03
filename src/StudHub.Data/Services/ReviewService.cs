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
}
