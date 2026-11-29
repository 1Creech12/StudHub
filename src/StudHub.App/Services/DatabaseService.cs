using Microsoft.EntityFrameworkCore;
using StudHub.Data;

namespace StudHub.App.Services;

/// <summary>
/// Создаёт AppDbContext для клиента. При недоступной БД вызывающий код
/// показывает сообщение и кнопку «Повторить» (раздел 7 ТЗ).
/// </summary>
public class DatabaseService
{
    private const string DefaultConnection =
        "Server=localhost;Port=3306;Database=studhub;User=studhub;Password=studhub;";

    private readonly string _connectionString;

    public DatabaseService()
    {
        _connectionString =
            Environment.GetEnvironmentVariable("STUDHUB_CONNECTION") ?? DefaultConnection;
    }

    public AppDbContext CreateContext()
    {
        var options = new DbContextOptionsBuilder<AppDbContext>()
            .UseMySql(_connectionString, new MySqlServerVersion(new Version(8, 0, 36)))
            .Options;

        return new AppDbContext(options);
    }

    /// <summary>Проверка доступности базы для экрана «Повторить».</summary>
    public async Task<bool> CanConnectAsync(CancellationToken cancellationToken = default)
    {
        await using var context = CreateContext();
        return await context.Database.CanConnectAsync(cancellationToken);
    }
}
