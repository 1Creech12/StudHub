namespace StudHub.Domain.Models;

/// <summary>Варианты сортировки на витрине.</summary>
public enum SortMode
{
    Newest,      // сначала новые
    RatingHigh,  // самый высокий рейтинг
    RatingLow,   // самый низкий рейтинг
    ReviewsHigh  // больше всего отзывов
}