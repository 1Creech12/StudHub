namespace StudHub.Domain.Entities;

/// <summary>Связь проекта и тега (от 1 до 5 тегов на проект).</summary>
public class ProjectTag
{
    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public int TagId { get; set; }
    public Tag Tag { get; set; } = null!;
}
