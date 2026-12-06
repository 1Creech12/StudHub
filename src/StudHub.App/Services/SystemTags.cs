namespace StudHub.App.Services;

/// <summary>
/// Системные теги категории и типа приложения. Они приходят в карточке проекта
/// вместе с обычными тегами, но в форме редактирования показываются отдельными
/// чипсами и не должны попадать в список пользовательских тегов.
/// </summary>
public static class SystemTags
{
    private static readonly HashSet<string> Names = new(StringComparer.OrdinalIgnoreCase)
    {
        "РПО", "КГиД", "ЭпК", "Мобильное", "Веб", "Десктоп",
        "rpo", "kgid", "epk", "mobile", "web", "desktop"
    };

    public static bool IsSystem(string name) => Names.Contains(name);
}
