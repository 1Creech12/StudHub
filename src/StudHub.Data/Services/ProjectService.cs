using Microsoft.EntityFrameworkCore;
using StudHub.Data.Models;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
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
    /// Категория последнего опубликованного проекта автора — чтобы форма
    /// создания подставляла группу, которую выбирали в прошлый раз.
    /// </summary>
    public async Task<string?> GetLastCategoryAsync(
        int authorId,
        CancellationToken cancellationToken = default)
    {
        return await _db.Projects
            .AsNoTracking()
            .Where(p => p.AuthorId == authorId && !p.IsDeleted)
            .OrderByDescending(p => p.CreatedAt)
            .ThenByDescending(p => p.Id)
            .Select(p => p.Category)
            .FirstOrDefaultAsync(cancellationToken);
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

    /// <summary>
    /// Публикует новый проект автора. Проект сразу виден на витрине,
    /// ссылка формируется из названия (ФТ-13–17).
    /// </summary>
    public async Task<OperationResult<int>> AddAsync(
        int authorId,
        ProjectInput input,
        CancellationToken cancellationToken = default)
    {
        if (!TryValidate(input, out var error))
        {
            return OperationResult<int>.Fail(error);
        }

        var authorExists = await _db.Users
            .AsNoTracking()
            .AnyAsync(u => u.Id == authorId, cancellationToken);

        if (!authorExists)
        {
            return OperationResult<int>.Fail("Пользователь не найден.");
        }

        var title = input.Title.Trim();
        var tags = await ResolveTagsAsync(NormalizeTags(input), cancellationToken);

        var now = DateTime.UtcNow;
        var project = new Project
        {
            Title = title,
            Slug = await CreateUniqueSlugAsync(title, cancellationToken),
            ShortDescription = input.ShortDescription.Trim(),
            FullDescription = input.FullDescription?.Trim() ?? string.Empty,
            CoverImage = input.CoverImage,
            AuthorId = authorId,
            Category = input.Category.Trim().ToLowerInvariant(),
            AppType = input.AppType?.Trim().ToLowerInvariant() ?? string.Empty,
            IsVerified = false,
            IsDeleted = false,
            Rating = 0,
            ReviewsCount = 0,
            CreatedAt = now,
            UpdatedAt = now
        };

        foreach (var tag in tags.Where(tag => !IsSystemTag(tag)))
        {
            project.ProjectTags.Add(new ProjectTag { Tag = tag });
        }

        foreach (var link in NormalizeLinks(input))
        {
            project.Links.Add(new ProjectLink
            {
                Title = link.Title,
                Url = link.Url
            });
        }

        _db.Projects.Add(project);

        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException)
        {
            return OperationResult<int>.Fail(
                "Не удалось сохранить проект. Проверьте название, теги и ссылки.");
        }

        return OperationResult<int>.Ok(project.Id);
    }

    /// <summary>
    /// Изменяет проект. Доступно автору и администратору, ссылка проекта
    /// не меняется (ФТ-15).
    /// </summary>
    public async Task<OperationResult> UpdateAsync(
        int userId,
        int projectId,
        ProjectInput input,
        CancellationToken cancellationToken = default)
    {
        if (!TryValidate(input, out var error))
        {
            return OperationResult.Fail(error);
        }

        var project = await _db.Projects
            .Include(p => p.ProjectTags).ThenInclude(pt => pt.Tag)
            .Include(p => p.Links)
            .FirstOrDefaultAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (project is null)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        var user = await _db.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);

        if (user is null || (project.AuthorId != userId && user.Role != UserRole.Admin))
        {
            return OperationResult.Fail("Изменять проект может только автор или администратор.");
        }

        var tags = await ResolveTagsAsync(NormalizeTags(input), cancellationToken);

        SyncTags(project, tags);
        SyncLinks(project, NormalizeLinks(input));

        project.Title = input.Title.Trim();
        project.ShortDescription = input.ShortDescription.Trim();
        project.FullDescription = input.FullDescription?.Trim() ?? string.Empty;
        project.CoverImage = input.CoverImage;
        project.Category = input.Category.Trim().ToLowerInvariant();
        project.AppType = input.AppType?.Trim().ToLowerInvariant() ?? string.Empty;
        project.UpdatedAt = DateTime.UtcNow;

        try
        {
            await _db.SaveChangesAsync(cancellationToken);
        }
        catch (DbUpdateException)
        {
            return OperationResult.Fail(
                "Не удалось сохранить проект. Проверьте название, теги и ссылки.");
        }

        return OperationResult.Ok();
    }

    /// <summary>
    /// Мягко удаляет проект. Доступно автору и администратору.
    /// </summary>
    public async Task<OperationResult> DeleteAsync(
        int userId,
        int projectId,
        CancellationToken cancellationToken = default)
    {
        var project = await _db.Projects
            .FirstOrDefaultAsync(
                p => p.Id == projectId && !p.IsDeleted,
                cancellationToken);

        if (project is null)
        {
            return OperationResult.Fail("Проект не найден.");
        }

        var user = await _db.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.Id == userId, cancellationToken);

        if (user is null || (project.AuthorId != userId && user.Role != UserRole.Admin))
        {
            return OperationResult.Fail("Удалять проект может только автор или администратор.");
        }

        project.IsDeleted = true;
        project.UpdatedAt = DateTime.UtcNow;

        await _db.SaveChangesAsync(cancellationToken);

        return OperationResult.Ok();
    }

    private static readonly string[] Categories = { "rpo", "kgid", "epk" };

    private static readonly string[] AppTypes = { "mobile", "web", "desktop" };

    private static bool TryValidate(ProjectInput input, out string error)
    {
        var title = input.Title?.Trim() ?? string.Empty;

        if (title.Length is < ValidationRules.ProjectTitleMinLength
            or > ValidationRules.ProjectTitleMaxLength)
        {
            error = $"Название — от {ValidationRules.ProjectTitleMinLength} " +
                    $"до {ValidationRules.ProjectTitleMaxLength} символов.";
            return false;
        }

        var shortDescription = input.ShortDescription?.Trim() ?? string.Empty;

        if (shortDescription.Length is < ValidationRules.ProjectShortDescriptionMinLength
            or > ValidationRules.ProjectShortDescriptionMaxLength)
        {
            error = $"Краткое описание — от {ValidationRules.ProjectShortDescriptionMinLength} " +
                    $"до {ValidationRules.ProjectShortDescriptionMaxLength} символов.";
            return false;
        }

        var fullDescription = input.FullDescription?.Trim() ?? string.Empty;

        if (fullDescription.Length > ValidationRules.ProjectFullDescriptionMaxLength)
        {
            error = $"Полное описание — не длиннее " +
                    $"{ValidationRules.ProjectFullDescriptionMaxLength} символов.";
            return false;
        }

        if (!Categories.Contains(input.Category?.Trim().ToLowerInvariant() ?? string.Empty))
        {
            error = "Категория должна быть rpo, kgid или epk.";
            return false;
        }

        // Тип приложения необязателен: пустая строка допустима, но если значение
        // указано, оно должно быть одним из известных.
        var appType = input.AppType?.Trim().ToLowerInvariant() ?? string.Empty;

        if (appType.Length > 0 && !AppTypes.Contains(appType))
        {
            error = "Тип приложения должен быть mobile, web или desktop.";
            return false;
        }

        var tags = NormalizeTags(input);

        // Свои теги необязательны: ограничение только сверху.
        if (tags.Count > ValidationRules.ProjectTagsMax)
        {
            error = $"Тегов — не больше {ValidationRules.ProjectTagsMax}.";
            return false;
        }

        if (tags.Any(tag => tag.Length > 40))
        {
            error = "Название тега — не длиннее 40 символов.";
            return false;
        }

        foreach (var link in NormalizeLinks(input))
        {
            if (link.Title.Length is < 1 or > 60)
            {
                error = "Подпись ссылки — от 1 до 60 символов.";
                return false;
            }

            if (link.Url.Length is < 1 or > 500 || !IsValidUrl(link.Url))
            {
                error = "Ссылка должна быть адресом http или https.";
                return false;
            }
        }

        error = string.Empty;
        return true;
    }

    private static List<string> NormalizeTags(ProjectInput input) =>
        (input.Tags ?? Array.Empty<string>())
            .Where(tag => !string.IsNullOrWhiteSpace(tag))
            .Select(tag => tag.Trim())
            .Distinct(StringComparer.OrdinalIgnoreCase)
            .ToList();

    private static IReadOnlyList<ProjectLinkInput> NormalizeLinks(ProjectInput input) =>
        (input.Links ?? Array.Empty<ProjectLinkInput>())
            .Select(link => new ProjectLinkInput
            {
                Title = link.Title?.Trim() ?? string.Empty,
                Url = link.Url?.Trim() ?? string.Empty
            })
            .ToList();

    private static bool IsValidUrl(string url) =>
        Uri.TryCreate(url, UriKind.Absolute, out var uri) &&
        (uri.Scheme == Uri.UriSchemeHttp || uri.Scheme == Uri.UriSchemeHttps);

    private async Task<string> CreateUniqueSlugAsync(
        string title,
        CancellationToken cancellationToken)
    {
        var baseSlug = SlugGenerator.FromTitle(title);

        if (baseSlug.Length > 100)
        {
            baseSlug = baseSlug[..100].Trim('-');
        }

        if (baseSlug.Length == 0)
        {
            baseSlug = "project";
        }

        var slug = baseSlug;
        var suffix = 2;

        while (await _db.Projects.AnyAsync(p => p.Slug == slug, cancellationToken))
        {
            slug = SlugGenerator.WithSuffix(baseSlug, suffix++);
        }

        return slug;
    }

    private async Task<List<Tag>> ResolveTagsAsync(
        IReadOnlyList<string> names,
        CancellationToken cancellationToken)
    {
        var allTags = await _db.Tags.ToListAsync(cancellationToken);
        var result = new List<Tag>(names.Count);

        foreach (var name in names)
        {
            var tag = allTags.FirstOrDefault(t =>
                string.Equals(t.Name, name, StringComparison.OrdinalIgnoreCase));

            if (tag is null)
            {
                tag = new Tag
                {
                    Name = name,
                    Slug = CreateUniqueTagSlug(name, allTags),
                    GroupName = "general"
                };

                allTags.Add(tag);
                _db.Tags.Add(tag);
            }

            result.Add(tag);
        }

        return result;
    }

    private static string CreateUniqueTagSlug(string name, IReadOnlyCollection<Tag> existing)
    {
        var baseSlug = SlugGenerator.FromTitle(name);

        if (baseSlug.Length > 50)
        {
            baseSlug = baseSlug[..50].Trim('-');
        }

        if (baseSlug.Length == 0)
        {
            baseSlug = "tag";
        }

        var slug = baseSlug;
        var suffix = 2;

        while (existing.Any(tag => tag.Slug == slug))
        {
            slug = SlugGenerator.WithSuffix(baseSlug, suffix++);
        }

        return slug;
    }

    private void SyncTags(Project project, IReadOnlyList<Tag> tags)
    {
        // Категория и тип приложения выставляются полями проекта, а теги этих
        // групп синхронизирует триггер базы. Руками их не трогаем.
        var targetGeneral = tags
            .Where(tag => !IsSystemTag(tag))
            .Select(tag => tag.Name)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);

        foreach (var relation in project.ProjectTags.ToList())
        {
            if (IsSystemTag(relation.Tag))
            {
                continue;
            }

            if (!targetGeneral.Contains(relation.Tag.Name))
            {
                _db.ProjectTags.Remove(relation);
                project.ProjectTags.Remove(relation);
            }
        }

        var existingGeneral = project.ProjectTags
            .Where(relation => !IsSystemTag(relation.Tag))
            .Select(relation => relation.Tag.Name)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);

        foreach (var tag in tags)
        {
            if (IsSystemTag(tag))
            {
                continue;
            }

            if (!existingGeneral.Contains(tag.Name))
            {
                project.ProjectTags.Add(new ProjectTag { Tag = tag });
            }
        }
    }

    private static bool IsSystemTag(Tag tag) =>
        tag.GroupName is "category" or "app_type";

    private void SyncLinks(Project project, IReadOnlyList<ProjectLinkInput> links)
    {
        foreach (var link in project.Links.ToList())
        {
            _db.ProjectLinks.Remove(link);
        }

        project.Links.Clear();

        foreach (var link in links)
        {
            project.Links.Add(new ProjectLink
            {
                Title = link.Title,
                Url = link.Url
            });
        }
    }
}