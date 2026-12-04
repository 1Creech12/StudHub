using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Entities;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Избранное пользователя: проекты любых авторов, отмеченные звёздочкой.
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

    /// <summary>Есть ли проект в избранном — для закрашенной звёздочки.</summary>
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

    /// <summary>
    /// Добавляет опубликованный проект в избранное. Автор проекта может быть любым.
    /// </summary>
    public async Task<OperationResult> AddAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var projectExists = await _db.Projects
            .AsNoTracking()
            .AnyAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (!projectExists)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        var exists = await _db.Favorites
            .AnyAsync(
                f => f.UserId == userId && f.ProjectId == projectId,
                cancellationToken);

        if (exists)
        {
            return OperationResult.Fail("Проект уже в избранном.");
        }

        _db.Favorites.Add(new Favorite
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
            return OperationResult.Fail("Не удалось добавить проект в избранное.");
        }

        return OperationResult.Ok();
    }

    /// <summary>Убирает проект из избранного пользователя.</summary>
    public async Task<OperationResult> RemoveAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var favorite = await _db.Favorites
            .FirstOrDefaultAsync(
                f => f.UserId == userId && f.ProjectId == projectId,
                cancellationToken);

        if (favorite is null)
        {
            return OperationResult.Fail("Проект не в избранном.");
        }

        _db.Favorites.Remove(favorite);
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>
    /// Переключает звезду. Value = true, если проект теперь в избранном,
    /// false — если убран.
    /// </summary>
    public async Task<OperationResult<bool>> ToggleAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        if (await IsFavoriteAsync(userId, projectId, cancellationToken))
        {
            var remove = await RemoveAsync(userId, projectId, cancellationToken);

            return remove.Success
                ? OperationResult<bool>.Ok(false)
                : OperationResult<bool>.Fail(remove.Error ?? "Не удалось убрать из избранного.");
        }

        var add = await AddAsync(userId, projectId, cancellationToken);

        return add.Success
            ? OperationResult<bool>.Ok(true)
            : OperationResult<bool>.Fail(add.Error ?? "Не удалось добавить в избранное.");
    }
}
