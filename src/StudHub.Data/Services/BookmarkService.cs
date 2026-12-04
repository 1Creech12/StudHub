using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Entities;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Закладки пользователя — свои проекты в левой панели, не больше 8.
/// Добавлять и удалять может только автор проекта.
/// </summary>
public class BookmarkService
{
    private const int MaxBookmarks = 8;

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

    /// <summary>
    /// Добавляет свой проект в закладки. Больше 8 закладок и повторное
    /// добавление запрещены.
    /// </summary>
    public async Task<OperationResult> AddAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var project = await _db.Projects
            .AsNoTracking()
            .FirstOrDefaultAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (project is null)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        if (project.AuthorId != userId)
        {
            return OperationResult.Fail("В закладки можно добавлять только свои проекты.");
        }

        var exists = await _db.Bookmarks
            .AnyAsync(
                b => b.UserId == userId && b.ProjectId == projectId,
                cancellationToken);

        if (exists)
        {
            return OperationResult.Fail("Проект уже в закладках.");
        }

        var count = await CountAsync(userId, cancellationToken);

        if (count >= MaxBookmarks)
        {
            return OperationResult.Fail($"Можно не больше {MaxBookmarks} закладок.");
        }

        _db.Bookmarks.Add(new Bookmark
        {
            UserId = userId,
            ProjectId = projectId,
            CreatedAt = DateTime.UtcNow
        });

        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException)
        {
            // Триггер MySQL тоже проверяет лимит — на случай одновременных запросов.
            return OperationResult.Fail("Не удалось добавить закладку. Возможно, достигнут лимит 8.");
        }

        return OperationResult.Ok();
    }

    /// <summary>Удаляет закладку пользователя.</summary>
    public async Task<OperationResult> RemoveAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var bookmark = await _db.Bookmarks
            .FirstOrDefaultAsync(
                b => b.UserId == userId && b.ProjectId == projectId,
                cancellationToken);

        if (bookmark is null)
        {
            return OperationResult.Fail("Закладка не найдена.");
        }

        _db.Bookmarks.Remove(bookmark);
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>Сколько закладок у пользователя.</summary>
    public Task<int> CountAsync(
        int userId,
        CancellationToken cancellationToken = default) =>
        _db.Bookmarks.CountAsync(b => b.UserId == userId, cancellationToken);

    /// <summary>Есть ли проект в закладках пользователя.</summary>
    public Task<bool> IsBookmarkedAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default) =>
        _db.Bookmarks.AnyAsync(
            b => b.UserId == userId && b.ProjectId == projectId,
            cancellationToken);
}