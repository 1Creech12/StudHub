namespace StudHub.Domain.Entities;

/// <summary>Ссылка проекта: репозиторий, демо, презентация и т.п.</summary>
public class ProjectLink
{
    public int Id { get; set; }

    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public string Title { get; set; } = string.Empty;

    public string Url { get; set; } = string.Empty;
}
