using StudHub.Domain.Entities;
using StudHub.Domain.Models;

namespace StudHub.Data.Services;

/// <summary>
/// Сборка карточки проекта для экранов: витрина, «Мои проекты», закладки.
/// Один маппинг, чтобы одинаковые поля везде выглядели одинаково.
/// Требует загруженных <see cref="Project.Author"/> и <see cref="Project.ProjectTags"/>.
/// </summary>
internal static class ProjectCardMapper
{
    public static ProjectCard ToCard(Project project) => new()
    {
        Id = project.Id,
        Title = project.Title,
        ShortDescription = project.ShortDescription,
        CoverImage = project.CoverImage,
        Tags = project.ProjectTags
            .Select(pt => pt.Tag.Name)
            .OrderBy(name => name)
            .ToList(),
        Rating = project.Rating,
        ReviewsCount = project.ReviewsCount,
        AuthorName = string.IsNullOrWhiteSpace(project.Author.Name)
            ? project.Author.Login
            : project.Author.Name,
        AuthorAvatarUrl = project.Author.AvatarUrl,
        IsVerified = project.IsVerified,
        CreatedAt = project.CreatedAt
    };
}
