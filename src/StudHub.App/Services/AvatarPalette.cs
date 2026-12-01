using Avalonia;
using Avalonia.Media;

namespace StudHub.App.Services;

/// <summary>
/// Один и тот же автор всегда получает один и тот же градиент —
/// цвет считается из имени, а не хранится в базе.
/// </summary>
public static class AvatarPalette
{
    private static readonly IBrush[] Brushes =
    {
        Gradient("#D066C8", "#8B3FD1"),
        Gradient("#3D8BFD", "#1C56C9"),
        Gradient("#4FBF6E", "#1F8A4C"),
        Gradient("#F0A35E", "#C05C1E"),
        Gradient("#E06C75", "#9C2B36")
    };

    public static IBrush For(string? name)
    {
        if (string.IsNullOrWhiteSpace(name))
        {
            return Brushes[0];
        }

        var hash = 0;

        foreach (var ch in name)
        {
            hash = unchecked((hash * 31) + ch) & 0x7FFFFFFF;
        }

        return Brushes[hash % Brushes.Length];
    }

    private static IBrush Gradient(string from, string to) => new LinearGradientBrush
    {
        StartPoint = new RelativePoint(0, 0, RelativeUnit.Relative),
        EndPoint = new RelativePoint(1, 1, RelativeUnit.Relative),
        GradientStops =
        {
            new GradientStop(Color.Parse(from), 0),
            new GradientStop(Color.Parse(to), 1)
        }
    };
}
