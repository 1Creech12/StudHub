using StudHub.Domain.Enums;

namespace StudHub.Domain.Entities;

/// <summary>
/// Отзыв: пять обязательных оценок 1–5, текст 20–4000 символов.
/// Один отзыв на проект от одного пользователя, свой проект оценивать нельзя.
/// </summary>
public class Review
{
    public int Id { get; set; }

    public int ProjectId { get; set; }
    public Project Project { get; set; } = null!;

    public int AuthorId { get; set; }
    public User Author { get; set; } = null!;

    /// <summary>Постановка задачи и актуальность.</summary>
    public int TaskAndRelevanceScore { get; set; }

    /// <summary>Техническая реализация.</summary>
    public int TechnicalImplementationScore { get; set; }

    /// <summary>Интерфейс и удобство.</summary>
    public int InterfaceAndUsabilityScore { get; set; }

    /// <summary>Работоспособность и демо.</summary>
    public int PerformanceAndDemoScore { get; set; }

    /// <summary>Документация и презентация.</summary>
    public int DocumentationAndPresentationScore { get; set; }

    public string Text { get; set; } = string.Empty;

    /// <summary>Скрытый отзыв не участвует в рейтинге (ФТ-21).</summary>
    public bool IsHidden { get; set; }

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    /// <summary>Итоговая оценка отзыва — среднее пяти оценок (ФТ-20).</summary>
    public double OverallScore =>
        Math.Round(
            (TaskAndRelevanceScore
             + TechnicalImplementationScore
             + InterfaceAndUsabilityScore
             + PerformanceAndDemoScore
             + DocumentationAndPresentationScore) / 5.0,
            2);

    public int ScoreBy(ReviewCriterion criterion) => criterion switch
    {
        ReviewCriterion.TaskAndRelevance => TaskAndRelevanceScore,
        ReviewCriterion.TechnicalImplementation => TechnicalImplementationScore,
        ReviewCriterion.InterfaceAndUsability => InterfaceAndUsabilityScore,
        ReviewCriterion.PerformanceAndDemo => PerformanceAndDemoScore,
        ReviewCriterion.DocumentationAndPresentation => DocumentationAndPresentationScore,
        _ => throw new ArgumentOutOfRangeException(nameof(criterion), criterion, null)
    };
}
