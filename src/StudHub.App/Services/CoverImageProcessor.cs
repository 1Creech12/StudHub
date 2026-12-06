using SkiaSharp;

namespace StudHub.App.Services;

/// <summary>
/// Приводит обложку к 800×600 (ФТ-17): центр изображения кадрируется до 4:3
/// и масштабируется. По комментарию к <c>ProjectInput</c> это делает приложение,
/// а не слой данных.
/// </summary>
public static class CoverImageProcessor
{
    public const int Width = 800;
    public const int Height = 600;

    /// <summary>Читает PNG/JPG и возвращает готовые байты 800×600. null — файл не картинка.</summary>
    public static byte[]? Resize(Stream source)
    {
        using var original = SKBitmap.Decode(source);

        if (original is null || original.Width <= 0 || original.Height <= 0)
        {
            return null;
        }

        var targetRatio = (double)Width / Height;
        var sourceRatio = (double)original.Width / original.Height;

        int cropWidth;
        int cropHeight;

        if (sourceRatio > targetRatio)
        {
            cropHeight = original.Height;
            cropWidth = (int)Math.Round(cropHeight * targetRatio);
        }
        else
        {
            cropWidth = original.Width;
            cropHeight = (int)Math.Round(cropWidth / targetRatio);
        }

        var cropX = (original.Width - cropWidth) / 2;
        var cropY = (original.Height - cropHeight) / 2;

        using var resized = new SKBitmap(
            new SKImageInfo(Width, Height, SKColorType.Rgba8888, SKAlphaType.Premul));

        using (var canvas = new SKCanvas(resized))
        {
            canvas.Clear(SKColors.Transparent);

            using var paint = new SKPaint { IsAntialias = true };

            canvas.DrawBitmap(
                original,
                new SKRect(cropX, cropY, cropX + cropWidth, cropY + cropHeight),
                new SKRect(0, 0, Width, Height),
                paint);
        }

        using var image = SKImage.FromBitmap(resized);
        using var data = image.Encode(SKEncodedImageFormat.Png, 100);

        return data?.ToArray();
    }
}
