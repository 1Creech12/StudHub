using System.Globalization;
using Avalonia.Data.Converters;
using StudHub.App.Services;

namespace StudHub.App.Converters;

/// <summary>Байты обложки из БД → картинка для Image.</summary>
public sealed class BytesToBitmapConverter : IValueConverter
{
    public object? Convert(
        object? value,
        Type targetType,
        object? parameter,
        CultureInfo culture) =>
        value is byte[] bytes ? ImageLoader.FromBytes(bytes) : null;

    public object? ConvertBack(
        object? value,
        Type targetType,
        object? parameter,
        CultureInfo culture) =>
        throw new NotSupportedException();
}
