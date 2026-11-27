using StudHub.Domain.Services;

namespace StudHub.Tests.Domain;

public class CredentialsGeneratorTests
{
    [Theory]
    [InlineData("Иван Петров", "ivan.petrov")]
    [InlineData("Пётр Сидоров", "petr.sidorov")]
    [InlineData("Anna Smith", "anna.smith")]
    public void LoginFromName_ProducesReadableLogin(string name, string expected)
    {
        Assert.Equal(expected, CredentialsGenerator.LoginFromName(name));
    }

    [Fact]
    public void LoginFromName_RespectsMaxLength()
    {
        var name = new string('а', 100);

        var login = CredentialsGenerator.LoginFromName(name);

        Assert.True(login.Length <= ValidationRules.LoginMaxLength);
        Assert.True(ValidationRules.IsValidLogin(login));
    }

    [Fact]
    public void GeneratePassword_HasRequestedLength()
    {
        Assert.Equal(10, CredentialsGenerator.GeneratePassword().Length);
        Assert.Equal(16, CredentialsGenerator.GeneratePassword(16).Length);
    }

    [Fact]
    public void GeneratePassword_IsRandom()
    {
        Assert.NotEqual(CredentialsGenerator.GeneratePassword(), CredentialsGenerator.GeneratePassword());
    }

    [Fact]
    public void GeneratePassword_PassesPasswordRule()
    {
        Assert.True(ValidationRules.IsValidPassword(CredentialsGenerator.GeneratePassword()));
    }
}
