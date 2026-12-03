using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using StudHub.Domain.Entities;

namespace StudHub.Data.Configurations;

public class TagConfiguration : IEntityTypeConfiguration<Tag>
{
    public void Configure(EntityTypeBuilder<Tag> builder)
    {
        builder.ToTable("tags");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Name).HasMaxLength(40).IsRequired();
        builder.HasIndex(x => x.Name).IsUnique();

        builder.Property(x => x.Slug).HasMaxLength(60).IsRequired();

        builder.Property(x => x.GroupName).HasMaxLength(16).IsRequired();
        builder.HasIndex(x => x.Slug).IsUnique();
    }
}

public class ProjectTagConfiguration : IEntityTypeConfiguration<ProjectTag>
{
    public void Configure(EntityTypeBuilder<ProjectTag> builder)
    {
        builder.ToTable("project_tags");

        builder.HasKey(x => new { x.ProjectId, x.TagId });

        builder.HasOne(x => x.Project)
            .WithMany(x => x.ProjectTags)
            .HasForeignKey(x => x.ProjectId);

        builder.HasOne(x => x.Tag)
            .WithMany(x => x.ProjectTags)
            .HasForeignKey(x => x.TagId);
    }
}

public class ProjectLinkConfiguration : IEntityTypeConfiguration<ProjectLink>
{
    public void Configure(EntityTypeBuilder<ProjectLink> builder)
    {
        builder.ToTable("project_links");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Title).HasMaxLength(60).IsRequired();
        builder.Property(x => x.Url).HasMaxLength(500).IsRequired();
    }
}

public class CommentConfiguration : IEntityTypeConfiguration<Comment>
{
    public void Configure(EntityTypeBuilder<Comment> builder)
    {
        builder.ToTable("comments");

        builder.HasKey(x => x.Id);

        builder.Property(x => x.Text).HasMaxLength(10_000).IsRequired();

        builder.HasOne(x => x.Author)
            .WithMany(x => x.Comments)
            .HasForeignKey(x => x.AuthorId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasIndex(x => new { x.ProjectId, x.CreatedAt });
    }
}
