using Microsoft.EntityFrameworkCore;
using StudHub.Domain.Entities;

namespace StudHub.Data;

/// <summary>
/// Контекст EF Core — единственная точка доступа к MySQL 8.0.
/// Клиент (StudHub.App) работает с БД только через этот контекст.
/// </summary>
public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<User> Users => Set<User>();

    public DbSet<Project> Projects => Set<Project>();

    public DbSet<ProjectLink> ProjectLinks => Set<ProjectLink>();

    public DbSet<Tag> Tags => Set<Tag>();

    public DbSet<ProjectTag> ProjectTags => Set<ProjectTag>();

    public DbSet<Review> Reviews => Set<Review>();

    public DbSet<Comment> Comments => Set<Comment>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // Все конфигурации лежат в StudHub.Data/Configurations.
        modelBuilder.ApplyConfigurationsFromAssembly(typeof(AppDbContext).Assembly);
    }
}
