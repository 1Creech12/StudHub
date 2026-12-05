namespace StudHub.App.ViewModels;

/// <summary>Одна строка распределения оценок: звёзды, число отзывов и длина полосы.</summary>
public sealed class RatingBarViewModel
{
    private const double MaxBarWidth = 200;

    public RatingBarViewModel(int stars, int count, int maxCount)
    {
        Stars = stars;
        Count = count;
        Width = maxCount <= 0 ? 0 : MaxBarWidth * count / maxCount;
    }

    public int Stars { get; }

    public int Count { get; }

    /// <summary>Длина закрашенной части полосы в пикселях.</summary>
    public double Width { get; }
}
