using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Platform;

namespace StudHub.App.Services;

/// <summary>
/// Загружает картинки для карточек. Обложка приходит байтами из БД,
/// аватар — ссылкой. Внешние http-ссылки не тянем: для них остаётся
/// кружок с буквой, чтобы карточка не ждала сеть.
/// </summary>
public static class ImageLoader
{
    public static Bitmap? FromBytes(byte[]? bytes)
    {
        if (bytes is not { Length: > 0 })
        {
            return null;
        }

        try
        {
            using var stream = new MemoryStream(bytes);
            return new Bitmap(stream);
        }
        catch
        {
            return null;
        }
    }

    public static Bitmap? FromUrl(string? url)
    {
        if (string.IsNullOrWhiteSpace(url))
        {
            return null;
        }

        try
        {
            if (url.StartsWith("avares://", StringComparison.OrdinalIgnoreCase))
            {
                return new Bitmap(AssetLoader.Open(new Uri(url)));
            }

            if (Uri.TryCreate(url, UriKind.Absolute, out var uri) &&
                uri.IsFile &&
                File.Exists(uri.LocalPath))
            {
                return new Bitmap(uri.LocalPath);
            }

            if (File.Exists(url))
            {
                return new Bitmap(url);
            }
        }
        catch
        {
            // Битый файл или неподдерживаемый формат — покажем букву.
        }

        return null;
    }
}
