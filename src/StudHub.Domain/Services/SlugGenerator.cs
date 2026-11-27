using System.Text;
using System.Text.RegularExpressions;

namespace StudHub.Domain.Services;

/// <summary>Формирование уникальной ссылки проекта из названия (ФТ-14).</summary>
public static partial class SlugGenerator
{
    private static readonly Dictionary<char, string> Transliteration = new()
    {
        ['а'] = "a", ['б'] = "b", ['в'] = "v", ['г'] = "g", ['д'] = "d", ['е'] = "e",
        ['ё'] = "e", ['ж'] = "zh", ['з'] = "z", ['и'] = "i", ['й'] = "y", ['к'] = "k",
        ['л'] = "l", ['м'] = "m", ['н'] = "n", ['о'] = "o", ['п'] = "p", ['р'] = "r",
        ['с'] = "s", ['т'] = "t", ['у'] = "u", ['ф'] = "f", ['х'] = "h", ['ц'] = "ts",
        ['ч'] = "ch", ['ш'] = "sh", ['щ'] = "sch", ['ъ'] = "", ['ы'] = "y", ['ь'] = "",
        ['э'] = "e", ['ю'] = "yu", ['я'] = "ya"
    };

    public static string FromTitle(string title)
    {
        var builder = new StringBuilder(title.Length);

        foreach (var character in title.ToLowerInvariant())
        {
            if (Transliteration.TryGetValue(character, out var transliterated))
            {
                builder.Append(transliterated);
            }
            else if (char.IsLetterOrDigit(character) && character < 128)
            {
                builder.Append(character);
            }
            else
            {
                builder.Append('-');
            }
        }

        var slug = NonSlugCharacters().Replace(builder.ToString(), "-").Trim('-');
        return slug.Length == 0 ? "project" : slug;
    }

    /// <summary>Добавляет суффикс, если ссылка уже занята.</summary>
    public static string WithSuffix(string slug, int suffix) => $"{slug}-{suffix}";

    [GeneratedRegex("-{2,}")]
    private static partial Regex NonSlugCharacters();
}
