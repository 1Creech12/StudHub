using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Models;
using StudHub.Domain.Services;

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

    /// <summary>Одна страница проектов по фильтру из шапки (один тег).</summary>
    public Task<PagedResult<ProjectCard>> GetPageAsync(
        ProjectQuery query,
        CancellationToken cancellationToken = default)
    {
        IReadOnlyList<string> tags = string.IsNullOrWhiteSpace(query.SelectedTag)
            ? Array.Empty<string>()
            : new[] { query.SelectedTag! };

        return GetPageAsync(query, tags, cancellationToken);
    }

    /// <summary>
    /// Одна страница проектов с фильтром по нескольким тегам: проект попадает,
    /// если у него есть хотя бы один из выбранных (ИЛИ). Пустой список — «Все».
    /// </summary>
    public async Task<PagedResult<ProjectCard>> GetPageAsync(
        ProjectQuery query,
        IReadOnlyList<string> tags,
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

        // 3. Фильтр по тегам. Пусто — значит «Все», иначе хотя бы один из выбранных.
        var selectedTags = tags
            .Where(tag => !string.IsNullOrWhiteSpace(tag))
            .Select(tag => tag.Trim())
            .Distinct()
            .ToList();

        if (selectedTags.Count > 0)
        {
            projects = projects.Where(p =>
                p.ProjectTags.Any(pt => selectedTags.Contains(pt.Tag.Name)));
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

    /// <summary>
    /// Полная карточка проекта для экрана проекта: описание, ссылки, автор,
    /// средние по критериям и распределение оценок. Удалённый проект не находится.
    /// </summary>
    public async Task<ProjectDetail?> GetByIdAsync(
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var project = await _db.Projects
            .AsNoTracking()
            .Where(p => p.Id == projectId && !p.IsDeleted)
            .Include(p => p.Author)
            .Include(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .Include(p => p.Links)
            .Include(p => p.Reviews)
            .FirstOrDefaultAsync(cancellationToken);

        if (project is null)
        {
            return null;
        }

        return new ProjectDetail
        {
            Id = project.Id,
            Slug = project.Slug,
            Title = project.Title,
            ShortDescription = project.ShortDescription,
            FullDescription = project.FullDescription,
            CoverImage = project.CoverImage,
            Tags = project.ProjectTags
                .Select(pt => pt.Tag.Name)
                .OrderBy(name => name)
                .ToList(),
            Rating = project.Rating,
            ReviewsCount = project.ReviewsCount,
            AuthorId = project.AuthorId,
            AuthorName = string.IsNullOrWhiteSpace(project.Author.Name)
                ? project.Author.Login
                : project.Author.Name,
            AuthorAvatarUrl = project.Author.AvatarUrl,
            AuthorRole = project.Author.Role,
            CreatedAt = project.CreatedAt,
            IsVerified = project.IsVerified,
            Links = project.Links
                .OrderBy(link => link.Id)
                .Select(link => new ProjectLinkItem
                {
                    Title = link.Title,
                    Url = link.Url
                })
                .ToList(),
            CriterionAverages = RatingCalculator.CriterionAverages(project.Reviews),
            RatingDistribution = RatingCalculator.Distribution(project.Reviews)
        };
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