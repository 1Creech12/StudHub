using System.Globalization;

namespace StudHub.App.Services;

/// <summary>
/// Даты в карточке проекта: «12 ноября 2026» для шапки и «12.11.2026»
/// для блока «О проекте». Время из БД приходит в UTC.
/// </summary>
public static class DateText
{
    private static readonly string[] MonthNames =
    {
        "января", "февраля", "марта", "апреля", "мая", "июня",
        "июля", "августа", "сентября", "октября", "ноября", "декабря"
    };

    public static DateTime ToLocal(DateTime value) => value.Kind switch
    {
        DateTimeKind.Utc => value.ToLocalTime(),
        DateTimeKind.Unspecified => DateTime.SpecifyKind(value, DateTimeKind.Utc).ToLocalTime(),
        _ => value
    };

    /// <summary>«12 ноября 2026».</summary>
    public static string Long(DateTime value)
    {
        var at = ToLocal(value);
        return $"{at.Day} {MonthNames[at.Month - 1]} {at.Year}";
    }

    /// <summary>«12.11.2026».</summary>
    public static string Short(DateTime value) =>
        ToLocal(value).ToString("dd.MM.yyyy", CultureInfo.InvariantCulture);
}
