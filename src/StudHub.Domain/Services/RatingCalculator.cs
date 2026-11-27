using StudHub.Domain.Entities;

namespace StudHub.Domain.Services;

/// <summary>
/// Расчёт оценок. Вынесен в Domain, чтобы покрывать тестами без БД.
/// </summary>
public static class RatingCalculator
{
    /// <summary>Итоговая оценка отзыва — среднее пяти оценок, округление до 2 знаков (ФТ-20).</summary>
    public static double ReviewAverage(IEnumerable<int> scores)
    {
        var list = scores.ToList();
        if (list.Count == 0)
        {
            return 0;
        }

        return Math.Round(list.Average(), 2);
    }

    /// <summary>
    /// Рейтинг проекта — среднее итоговых оценок опубликованных (не скрытых) отзывов (ФТ-21).
    /// </summary>
    public static double ProjectRating(IEnumerable<Review> reviews)
    {
        var published = reviews.Where(r => !r.IsHidden).ToList();
        if (published.Count == 0)
        {
            return 0;
        }

        return Math.Round(published.Average(r => r.OverallScore), 2);
    }

    /// <summary>Средний балл по каждому из пяти критериев (ФТ-10).</summary>
    public static IReadOnlyDictionary<Enums.ReviewCriterion, double> CriterionAverages(IEnumerable<Review> reviews)
    {
        var published = reviews.Where(r => !r.IsHidden).ToList();

        return Enum.GetValues<Enums.ReviewCriterion>()
            .ToDictionary(
                criterion => criterion,
                criterion => published.Count == 0
                    ? 0
                    : Math.Round(published.Average(r => r.ScoreBy(criterion)), 2));
    }

    /// <summary>Распределение итоговых оценок отзыва по «звёздам» для карточки проекта (ФТ-10).</summary>
    public static IReadOnlyDictionary<int, int> Distribution(IEnumerable<Review> reviews)
    {
        var published = reviews.Where(r => !r.IsHidden).ToList();
        var distribution = Enumerable.Range(1, 5).ToDictionary(star => star, _ => 0);

        foreach (var review in published)
        {
            var star = Math.Clamp((int)Math.Round(review.OverallScore), 1, 5);
            distribution[star]++;
        }

        return distribution;
    }
}
