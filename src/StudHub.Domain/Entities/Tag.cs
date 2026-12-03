namespace StudHub.Domain.Entities;

public class Tag
{
    public int Id { get; set; }

    public string Name { get; set; } = string.Empty;

    public string Slug { get; set; } = string.Empty;

    /// <summary>Группа тега: general, category (РПО/КГиД/ЭпК) или app_type (Мобильное/Веб/Десктоп).</summary>
    public string GroupName { get; set; } = "general";

    public ICollection<ProjectTag> ProjectTags { get; set; } = new List<ProjectTag>();
}
