using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using StudHub.Domain.Entities;
using StudHub.Domain.Services;

namespace StudHub.Data.Configurations;

public class ReviewConfiguration : IEntityTypeConfiguration<Review>
{
    public void Configure(EntityTypeBuilder<Review> builder)
    {
        builder.ToTable("reviews");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Text).HasMaxLength(ValidationRules.ReviewTextMaxLength).IsRequired();

        builder.Ignore(x => x.OverallScore);

        // Один отзыв на проект от одного пользователя.
        builder.HasIndex(x => new { x.ProjectId, x.AuthorId }).IsUnique();

        builder.ToTable(t => t.HasCheckConstraint(
            "CK_reviews_scores",
            "task_and_relevance_score BETWEEN 1 AND 5 AND technical_implementation_score BETWEEN 1 AND 5 " +
            "AND interface_and_usability_score BETWEEN 1 AND 5 AND performance_and_demo_score BETWEEN 1 AND 5 " +
            "AND documentation_and_presentation_score BETWEEN 1 AND 5"));
    }
}
