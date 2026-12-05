using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using StudHub.Domain.Entities;
using StudHub.Domain.Services;

namespace StudHub.Data.Configurations;

public class ProjectConfiguration : IEntityTypeConfiguration<Project>
{
    public void Configure(EntityTypeBuilder<Project> builder)
    {
        builder.ToTable("projects");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Title).HasMaxLength(ValidationRules.ProjectTitleMaxLength).IsRequired();
        builder.Property(x => x.Slug).HasMaxLength(120).IsRequired();
        builder.HasIndex(x => x.Slug).IsUnique();

        builder.Property(x => x.ShortDescription)
            .HasMaxLength(ValidationRules.ProjectShortDescriptionMaxLength)
            .IsRequired();

        builder.Property(x => x.FullDescription)
            .HasMaxLength(ValidationRules.ProjectFullDescriptionMaxLength)
            .IsRequired();

        // Обложка хранится в БД (ФТ-17).
        builder.Property(x => x.CoverImage).HasColumnType("longblob");

        builder.Property(x => x.Rating).HasPrecision(3, 2);

        builder.Property(x => x.Category).HasMaxLength(16).IsRequired();
        builder.Property(x => x.AppType).HasMaxLength(16).IsRequired();

        builder.ToTable(t =>
        {
            t.HasCheckConstraint("CK_projects_category", "category IN ('rpo', 'kgid', 'epk')");
            t.HasCheckConstraint("CK_projects_app_type", "app_type IN ('', 'mobile', 'web', 'desktop')");
        });

        builder.HasMany(x => x.Links)
            .WithOne(x => x.Project)
            .HasForeignKey(x => x.ProjectId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(x => x.Reviews)
            .WithOne(x => x.Project)
            .HasForeignKey(x => x.ProjectId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(x => x.Comments)
            .WithOne(x => x.Project)
            .HasForeignKey(x => x.ProjectId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}
