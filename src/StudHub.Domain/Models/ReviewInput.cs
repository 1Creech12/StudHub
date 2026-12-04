namespace StudHub.Domain.Models;

/// <summary>Данные формы отзыва: пять оценок 1–5 и текст 20–4000 символов.</summary>
public sealed class ReviewInput
{
    public int TaskAndRelevanceScore { get; init; }
    public int TechnicalImplementationScore { get; init; }
    public int InterfaceAndUsabilityScore { get; init; }
    public int PerformanceAndDemoScore { get; init; }
    public int DocumentationAndPresentationScore { get; init; }
    public string Text { get; init; } = "";
}
