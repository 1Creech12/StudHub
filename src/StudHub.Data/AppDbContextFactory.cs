using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;

namespace StudHub.Data;

/// <summary>
/// Фабрика для команд <c>dotnet ef migrations</c> / <c>dotnet ef database update</c>.
/// Строка подключения берётся из переменной окружения STUDHUB_CONNECTION
/// или из docker-compose.yml по умолчанию.
/// </summary>
public class AppDbContextFactory : IDesignTimeDbContextFactory<AppDbContext>
{
    private const string DefaultConnection =
        "Server=localhost;Port=3306;Database=studhub;User=studhub;Password=studhub;";

    public AppDbContext CreateDbContext(string[] args)
    {
        var connectionString =
            Environment.GetEnvironmentVariable("STUDHUB_CONNECTION") ?? DefaultConnection;

        var options = new DbContextOptionsBuilder<AppDbContext>()
            .UseMySql(connectionString, new MySqlServerVersion(new Version(8, 0, 36)))
            .Options;

        return new AppDbContext(options);
    }
}
