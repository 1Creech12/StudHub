using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Закладки пользователя — свои проекты в левой панели, не больше 8.
/// Пока только чтение: добавление и удаление появятся вместе с drag&amp;drop.
/// </summary>
public class BookmarkService
{
    private readonly AppDbContext _db;

    public BookmarkService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>
    /// Закладки пользователя в порядке добавления. Удалённые проекты не попадают.
    /// </summary>
    public async Task<IReadOnlyList<ProjectCard>> GetAsync(
        int userId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Bookmarks
            .AsNoTracking()
            .Where(b => b.UserId == userId && !b.Project.IsDeleted)
            .OrderBy(b => b.CreatedAt)
            .ThenBy(b => b.ProjectId)
            .Include(b => b.Project).ThenInclude(p => p.Author)
            .Include(b => b.Project).ThenInclude(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .ToListAsync(cancellationToken);

        return rows
            .Select(b => ProjectCardMapper.ToCard(b.Project))
            .ToList();
    }
}
