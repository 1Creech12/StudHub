namespace StudHub.Data.Models;

/// <summary>Данные формы создания и редактирования проекта (ФТ-13).</summary>
public sealed class ProjectInput
{
    public string Title { get; init; } = "";
    public string ShortDescription { get; init; } = "";
    public string FullDescription { get; init; } = "";

    /// <summary>Категория: rpo, kgid или epk.</summary>
    public string Category { get; init; } = "";

    /// <summary>Тип приложения: mobile, web или desktop. Необязателен: пустая строка допустима.</summary>
    public string AppType { get; init; } = "";

    /// <summary>Обложка уже приведена к 800×600 на стороне приложения.</summary>
    public byte[]? CoverImage { get; init; }

    public IReadOnlyList<string> Tags { get; init; } = Array.Empty<string>();
    public IReadOnlyList<ProjectLinkInput> Links { get; init; } = Array.Empty<ProjectLinkInput>();
}

/// <summary>Ссылка проекта: подпись и адрес.</summary>
public sealed class ProjectLinkInput
{
    public string Title { get; init; } = "";
    public string Url { get; init; } = "";
}
