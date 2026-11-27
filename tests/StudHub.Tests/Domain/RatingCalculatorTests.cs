using StudHub.Domain.Entities;
using StudHub.Domain.Enums;
using StudHub.Domain.Services;

namespace StudHub.Tests.Domain;

public class RatingCalculatorTests
{
    private static Review Review(int score, bool hidden = false) => new()
    {
        TaskAndRelevanceScore = score,
        TechnicalImplementationScore = score,
        InterfaceAndUsabilityScore = score,
        PerformanceAndDemoScore = score,
        DocumentationAndPresentationScore = score,
        Text = new string('а', 20),
        IsHidden = hidden
    };

    [Fact]
    public void ReviewAverage_ReturnsMeanOfFiveScores()
    {
        var average = RatingCalculator.ReviewAverage(new[] { 5, 4, 3, 2, 1 });

        Assert.Equal(3.0, average);
    }

    [Fact]
    public void ReviewAverage_Empty_ReturnsZero()
    {
        Assert.Equal(0, RatingCalculator.ReviewAverage(Array.Empty<int>()));
    }

    [Fact]
    public void ProjectRating_IgnoresHiddenReviews()
    {
        var reviews = new[] { Review(5), Review(3), Review(1, hidden: true) };

        Assert.Equal(4.0, RatingCalculator.ProjectRating(reviews));
    }

    [Fact]
    public void ProjectRating_NoPublishedReviews_ReturnsZero()
    {
        var reviews = new[] { Review(5, hidden: true) };

        Assert.Equal(0, RatingCalculator.ProjectRating(reviews));
    }

    [Fact]
    public void Review_OverallScore_IsAverageOfCriteria()
    {
        var review = new Review
        {
            TaskAndRelevanceScore = 5,
            TechnicalImplementationScore = 5,
            InterfaceAndUsabilityScore = 4,
            PerformanceAndDemoScore = 4,
            DocumentationAndPresentationScore = 3
        };

        Assert.Equal(4.2, review.OverallScore);
    }

    [Fact]
    public void Distribution_CountsOnlyPublishedReviews()
    {
        var reviews = new[] { Review(5), Review(5), Review(3), Review(1, hidden: true) };

        var distribution = RatingCalculator.Distribution(reviews);

        Assert.Equal(2, distribution[5]);
        Assert.Equal(1, distribution[3]);
        Assert.Equal(0, distribution[1]);
    }

    [Fact]
    public void CriterionAverages_CalculatesEachCriterion()
    {
        var review = new Review
        {
            TaskAndRelevanceScore = 4,
            TechnicalImplementationScore = 5,
            InterfaceAndUsabilityScore = 3,
            PerformanceAndDemoScore = 4,
            DocumentationAndPresentationScore = 5
        };

        var averages = RatingCalculator.CriterionAverages(new[] { review });

        Assert.Equal(4, averages[ReviewCriterion.TaskAndRelevance]);
        Assert.Equal(5, averages[ReviewCriterion.DocumentationAndPresentation]);
    }
}
