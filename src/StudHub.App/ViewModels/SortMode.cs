namespace StudHub.App.ViewModels;

/// <summary>Режимы сортировки витрины (ФТ-7).</summary>
public enum SortMode
{
    /// <summary>Сначала новые — по дате создания.</summary>
    Newest,

    /// <summary>Самый высокий рейтинг.</summary>
    RatingHigh,

    /// <summary>Самый низкий рейтинг.</summary>
    RatingLow,

    /// <summary>Больше всего отзывов.</summary>
    ReviewsHigh
}
