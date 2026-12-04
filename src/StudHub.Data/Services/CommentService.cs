using Microsoft.EntityFrameworkCore;
using StudHub.Data.Models;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
using StudHub.Domain.Services;

namespace StudHub.Data.Services;

/// <summary>
/// Комментарии к проекту: плоский список по времени, добавление, удаление
/// своего комментария и скрытие чужого администратором (ФТ-12, ФТ-23–25).
/// </summary>
public class CommentService
{
    private readonly AppDbContext _db;

    public CommentService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>
    /// Комментарии проекта в порядке добавления. Скрытые не попадают.
    /// </summary>
    public async Task<IReadOnlyList<CommentItem>> GetForProjectAsync(
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Comments
            .AsNoTracking()
            .Where(c => c.ProjectId == projectId &&
                        !c.IsHidden &&
                        !c.Project.IsDeleted)
            .OrderBy(c => c.CreatedAt)
            .ThenBy(c => c.Id)
            .Include(c => c.Author)
            .ToListAsync(cancellationToken);

        return rows
            .Select(c => new CommentItem
            {
                Id = c.Id,
                ProjectId = c.ProjectId,
                AuthorId = c.AuthorId,
                AuthorName = string.IsNullOrWhiteSpace(c.Author.Name)
                    ? c.Author.Login
                    : c.Author.Name,
                AuthorRole = c.Author.Role,
                Text = c.Text,
                CreatedAt = c.CreatedAt
            })
            .ToList();
    }

    /// <summary>Добавляет комментарий к неудалённому проекту.</summary>
    public async Task<OperationResult> AddAsync(
        int userId,
        int projectId,
        string text,
        CancellationToken cancellationToken = default)
    {
        var value = text?.Trim() ?? string.Empty;

        if (value.Length < ValidationRules.CommentTextMinLength)
        {
            return OperationResult.Fail("Комментарий не может быть пустым.");
        }

        if (value.Length > ValidationRules.CommentTextMaxLength)
        {
            return OperationResult.Fail(
                $"Комментарий — не длиннее {ValidationRules.CommentTextMaxLength} символов.");
        }

        var projectExists = await _db.Projects
            .AsNoTracking()
            .AnyAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (!projectExists)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        var userExists = await _db.Users
            .AsNoTracking()
            .AnyAsync(u => u.Id == userId, cancellationToken);

        if (!userExists)
        {
            return OperationResult.Fail("Пользователь не найден.");
        }

        _db.Comments.Add(new Comment
        {
            ProjectId = projectId,
            AuthorId = userId,
            Text = value,
            CreatedAt = DateTime.UtcNow
        });

        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException)
        {
            return OperationResult.Fail("Не удалось сохранить комментарий.");
        }

        return OperationResult.Ok();
    }

    /// <summary>Удаляет свой комментарий. Чужой удалить нельзя.</summary>
    public async Task<OperationResult> DeleteAsync(
        int userId,
        int commentId,
        CancellationToken cancellationToken = default)
    {
        var comment = await _db.Comments
            .FirstOrDefaultAsync(c => c.Id == commentId, cancellationToken);

        if (comment is null)
        {
            return OperationResult.Fail("Комментарий не найден.");
        }

        if (comment.AuthorId != userId)
        {
            return OperationResult.Fail("Можно удалять только свой комментарий.");
        }

        _db.Comments.Remove(comment);
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    /// <summary>Скрывает или возвращает чужой комментарий. Только администратор.</summary>
    public async Task<OperationResult> SetHiddenAsync(
        int adminUserId,
        int commentId,
        bool hidden,
        CancellationToken cancellationToken = default)
    {
        var admin = await _db.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == adminUserId, cancellationToken);

        if (admin is null || admin.Role != UserRole.Admin)
        {
            return OperationResult.Fail("Скрывать комментарии может только администратор.");
        }

        var comment = await _db.Comments
            .FirstOrDefaultAsync(c => c.Id == commentId, cancellationToken);

        if (comment is null)
        {
            return OperationResult.Fail("Комментарий не найден.");
        }

        comment.IsHidden = hidden;
        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }
}
