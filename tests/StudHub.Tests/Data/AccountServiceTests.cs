using Microsoft.EntityFrameworkCore;
using StudHub.Data;
using StudHub.Data.Security;
using StudHub.Data.Services;
using StudHub.Domain.Entities;
using StudHub.Domain.Enums;

namespace StudHub.Tests.Data;

public class AccountServiceTests
{
    private static AppDbContext CreateContext() =>
        new(new DbContextOptionsBuilder<AppDbContext>()
            .UseInMemoryDatabase($"studhub-{Guid.NewGuid()}")
            .Options);

    private static User Admin() => new()
    {
        Login = "admin",
        PasswordHash = PasswordHasher.Hash("adminpass1"),
        Name = "Администратор",
        Role = UserRole.Admin
    };

    private static User Student() => new()
    {
        Login = "student",
        PasswordHash = PasswordHasher.Hash("studentpass1"),
        Name = "Иван Петров",
        Role = UserRole.Student
    };

    [Fact]
    public async Task CreateAccount_Admin_CreatesUserWithHashedPassword()
    {
        await using var db = CreateContext();
        var admin = Admin();
        db.Users.Add(admin);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.CreateAccountAsync(
            admin.Id, "ivan.petrov", "tempPass123", "Иван Петров", UserRole.Student);

        Assert.True(result.Success, result.Error);
        var created = await db.Users.SingleAsync(u => u.Login == "ivan.petrov");
        Assert.NotEqual("tempPass123", created.PasswordHash);
        Assert.True(PasswordHasher.Verify("tempPass123", created.PasswordHash));
        Assert.True(created.MustChangePassword);
        Assert.Equal(UserRole.Student, created.Role);
    }

    [Fact]
    public async Task CreateAccount_NotAdmin_IsForbidden()
    {
        await using var db = CreateContext();
        var student = Student();
        db.Users.Add(student);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.CreateAccountAsync(
            student.Id, "new.user", "tempPass123", "Новый Пользователь", UserRole.Student);

        Assert.False(result.Success);
        Assert.Equal("Действие доступно только администратору.", result.Error);
        Assert.Equal(1, await db.Users.CountAsync());
    }

    [Fact]
    public async Task CreateAccount_DuplicateLogin_IsRejected()
    {
        await using var db = CreateContext();
        var admin = Admin();
        db.Users.Add(admin);
        db.Users.Add(Student());
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.CreateAccountAsync(
            admin.Id, "STUDENT", "tempPass123", "Другой Студент", UserRole.Student);

        Assert.False(result.Success);
        Assert.Equal("Такой логин уже занят.", result.Error);
    }

    [Theory]
    [InlineData("ab")]
    [InlineData("_login")]
    [InlineData("логин")]
    [InlineData("with space")]
    public async Task CreateAccount_InvalidLogin_IsRejected(string login)
    {
        await using var db = CreateContext();
        var admin = Admin();
        db.Users.Add(admin);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.CreateAccountAsync(
            admin.Id, login, "tempPass123", "Иван Петров", UserRole.Student);

        Assert.False(result.Success);
    }

    [Fact]
    public async Task CreateAccount_ShortPassword_IsRejected()
    {
        await using var db = CreateContext();
        var admin = Admin();
        db.Users.Add(admin);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.CreateAccountAsync(
            admin.Id, "ivan.petrov", "short", "Иван Петров", UserRole.Student);

        Assert.False(result.Success);
        Assert.Contains("не короче 8", result.Error);
    }

    [Fact]
    public async Task SignIn_CorrectCredentials_ReturnsUser()
    {
        await using var db = CreateContext();
        db.Users.Add(Student());
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.SignInAsync("STUDENT", "studentpass1");

        Assert.True(result.Success, result.Error);
        Assert.Equal("student", result.Value!.Login);
    }

    [Fact]
    public async Task SignIn_WrongPassword_IsRejected()
    {
        await using var db = CreateContext();
        db.Users.Add(Student());
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.SignInAsync("student", "wrong-pass");

        Assert.False(result.Success);
        Assert.Equal("Неверный логин или пароль.", result.Error);
    }

    [Fact]
    public async Task SignIn_BlockedUser_IsRejected()
    {
        await using var db = CreateContext();
        var student = Student();
        student.IsBlocked = true;
        db.Users.Add(student);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.SignInAsync("student", "studentpass1");

        Assert.False(result.Success);
        Assert.Contains("заблокирован", result.Error);
    }

    [Fact]
    public async Task ResetPassword_Admin_SetsTemporaryPassword()
    {
        await using var db = CreateContext();
        var admin = Admin();
        var student = Student();
        db.Users.AddRange(admin, student);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.ResetPasswordAsync(admin.Id, student.Id, "newPassword1");

        Assert.True(result.Success, result.Error);
        var updated = await db.Users.SingleAsync(u => u.Id == student.Id);
        Assert.True(PasswordHasher.Verify("newPassword1", updated.PasswordHash));
        Assert.True(updated.MustChangePassword);
    }

    [Fact]
    public async Task ChangeRole_Admin_ChangesRole()
    {
        await using var db = CreateContext();
        var admin = Admin();
        var student = Student();
        db.Users.AddRange(admin, student);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.ChangeRoleAsync(admin.Id, student.Id, UserRole.Teacher);

        Assert.True(result.Success, result.Error);
        Assert.Equal(UserRole.Teacher, (await db.Users.SingleAsync(u => u.Id == student.Id)).Role);
    }

    [Fact]
    public async Task ChangeRole_OwnRole_IsRejected()
    {
        await using var db = CreateContext();
        var admin = Admin();
        db.Users.Add(admin);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var result = await service.ChangeRoleAsync(admin.Id, admin.Id, UserRole.Student);

        Assert.False(result.Success);
        Assert.Equal("Нельзя изменить собственную роль.", result.Error);
    }

    [Fact]
    public async Task SuggestLogin_UsesNameAndAvoidsCollisions()
    {
        await using var db = CreateContext();
        db.Users.Add(Student());
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var login = await service.SuggestLoginAsync("Иван Петров");
        var second = await service.SuggestLoginAsync("Пётр Сидоров");

        Assert.Equal("ivan.petrov", login);
        Assert.Equal("petr.sidorov", second);
    }

    [Fact]
    public async Task SuggestLogin_BusyLogin_GetsSuffix()
    {
        await using var db = CreateContext();
        var existing = Student();
        existing.Login = "ivan.petrov";
        db.Users.Add(existing);
        await db.SaveChangesAsync();

        var service = new AccountService(db);

        var login = await service.SuggestLoginAsync("Иван Петров");

        Assert.Equal("ivan.petrov2", login);
    }
}
