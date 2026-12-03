using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Избранное пользователя: проекты любых авторов, отмеченные звёздочкой.
/// Пока только чтение — добавление и снятие появятся вместе со звёздочкой на карточке.
/// </summary>
public class FavoriteService
{
    private readonly AppDbContext _db;

    public FavoriteService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>
    /// Избранные проекты в порядке добавления. Удалённые проекты не попадают.
    /// </summary>
    public async Task<IReadOnlyList<ProjectCard>> GetAsync(
        int userId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Favorites
            .AsNoTracking()
            .Where(f => f.UserId == userId && !f.Project.IsDeleted)
            .OrderBy(f => f.CreatedAt)
            .ThenBy(f => f.ProjectId)
            .Include(f => f.Project).ThenInclude(p => p.Author)
            .Include(f => f.Project).ThenInclude(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .ToListAsync(cancellationToken);

        return rows
            .Select(f => ProjectCardMapper.ToCard(f.Project))
            .ToList();
    }

    /// <summary>Помечен ли проект пользователем — для закрашенной звёздочки.</summary>
    public async Task<bool> IsFavoriteAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        return await _db.Favorites
            .AsNoTracking()
            .AnyAsync(
                f => f.UserId == userId && f.ProjectId == projectId,
                cancellationToken);
    }
}
