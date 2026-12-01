using System.Globalization;
using Avalonia.Data.Converters;
using StudHub.App.Services;

namespace StudHub.App.Converters;

/// <summary>Ссылка на аватар → картинка. Пусто или http — null, останется буква.</summary>
public sealed class UrlToBitmapConverter : IValueConverter
{
    public object? Convert(
        object? value,
        Type targetType,
        object? parameter,
        CultureInfo culture) =>
        value is string url ? ImageLoader.FromUrl(url) : null;

    public object? ConvertBack(
        object? value,
        Type targetType,
        object? parameter,
        CultureInfo culture) =>
        throw new NotSupportedException();
}
