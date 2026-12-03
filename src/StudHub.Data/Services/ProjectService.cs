using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Витрина: поиск по названию и описанию, фильтр по тегу,
/// сортировка и постраничная выдача (ФТ-6 – ФТ-8).
/// </summary>
public class ProjectService
{
    private const int PageSize = 12;

    private readonly AppDbContext _db;

    public ProjectService(AppDbContext db)
    {
        _db = db;
    }

    /// <summary>Одна страница проектов по фильтру из шапки.</summary>
    public async Task<PagedResult<ProjectCard>> GetPageAsync(
        ProjectQuery query,
        CancellationToken cancellationToken = default)
    {
        var page = Math.Max(1, query.Page);

        // 1. Берём только неудалённые проекты.
        var projects = _db.Projects
            .AsNoTracking()
            .Where(p => !p.IsDeleted);

        // 2. Поиск по названию, краткому описанию и тегам.
        if (!string.IsNullOrWhiteSpace(query.SearchText))
        {
            var text = query.SearchText.Trim();
            projects = projects.Where(p =>
                p.Title.Contains(text) ||
                p.ShortDescription.Contains(text) ||
                p.ProjectTags.Any(pt => pt.Tag.Name.Contains(text)));
        }

        // 3. Фильтр по тегу. Пусто или null — значит «Все».
        if (!string.IsNullOrWhiteSpace(query.SelectedTag))
        {
            var tag = query.SelectedTag.Trim();
            projects = projects.Where(p =>
                p.ProjectTags.Any(pt => pt.Tag.Name == tag));
        }

        // 4. Сколько всего подходит под фильтр — для «Найдено N».
        var total = await projects.CountAsync(cancellationToken);

        // 5. Сортировка. Четыре варианта — вот они.
        projects = query.Sort switch
        {
            SortMode.RatingHigh => projects
                .OrderByDescending(p => p.Rating).ThenByDescending(p => p.Id),

            SortMode.RatingLow => projects
                .OrderBy(p => p.ReviewsCount == 0)   // сначала те, у кого есть отзывы
                .ThenBy(p => p.Rating)
                .ThenByDescending(p => p.Id),

            SortMode.ReviewsHigh => projects
                .OrderByDescending(p => p.ReviewsCount).ThenByDescending(p => p.Id),

            // Сначала новые — вариант по умолчанию.
            _ => projects
                .OrderByDescending(p => p.CreatedAt).ThenByDescending(p => p.Id)
        };

        // 6. Берём только одну страницу.
        var rows = await projects
            .Skip((page - 1) * PageSize)
            .Take(PageSize)
            .Include(p => p.Author)
            .Include(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .ToListAsync(cancellationToken);

        // 7. Превращаем в карточки для экрана.
        var items = rows
            .Select(ProjectCardMapper.ToCard)
            .ToList();

        return new PagedResult<ProjectCard>
        {
            Items = items,
            TotalCount = total,
            Page = page,
            PageSize = PageSize,
            HasMore = page * PageSize < total
        };
    }

    /// <summary>
    /// Проекты автора для экрана «Мои проекты»: только свои, без удалённых,
    /// сначала новые.
    /// </summary>
    public async Task<IReadOnlyList<ProjectCard>> GetByAuthorAsync(
        int authorId,
        CancellationToken cancellationToken = default)
    {
        var rows = await _db.Projects
            .AsNoTracking()
            .Where(p => p.AuthorId == authorId && !p.IsDeleted)
            .OrderByDescending(p => p.CreatedAt)
            .ThenByDescending(p => p.Id)
            .Include(p => p.Author)
            .Include(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .ToListAsync(cancellationToken);

        return rows
            .Select(ProjectCardMapper.ToCard)
            .ToList();
    }

    /// <summary>Все теги для чипсов на витрине.</summary>
    public async Task<IReadOnlyList<string>> GetTagsAsync(
        CancellationToken cancellationToken = default)
    {
        return await _db.Tags
            .AsNoTracking()
            .OrderBy(t => t.Name)
            .Select(t => t.Name)
            .ToListAsync(cancellationToken);
    }
}