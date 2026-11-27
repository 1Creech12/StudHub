using StudHub.Domain.Services;

namespace StudHub.Tests.Domain;

public class ValidationRulesTests
{
    [Theory]
    [InlineData("ivan.petrov")]
    [InlineData("ivan_petrov")]
    [InlineData("ivan-petrov")]
    [InlineData("student2026")]
    public void IsValidLogin_AcceptsCorrectLogins(string login)
    {
        Assert.True(ValidationRules.IsValidLogin(login));
    }

    [Theory]
    [InlineData(null)]
    [InlineData("")]
    [InlineData("ab")]
    [InlineData(".ivan")]
    [InlineData("ivan petrov")]
    [InlineData("иван")]
    [InlineData("ivan@petrov")]
    public void IsValidLogin_RejectsBadLogins(string? login)
    {
        Assert.False(ValidationRules.IsValidLogin(login));
    }

    [Theory]
    [InlineData("12345678", true)]
    [InlineData("1234567", false)]
    [InlineData("", false)]
    public void IsValidPassword_ChecksMinLength(string password, bool expected)
    {
        Assert.Equal(expected, ValidationRules.IsValidPassword(password));
    }

    [Theory]
    [InlineData("Иван", true)]
    [InlineData("И", false)]
    [InlineData("   ", false)]
    public void IsValidUserName_ChecksRange(string name, bool expected)
    {
        Assert.Equal(expected, ValidationRules.IsValidUserName(name));
    }
}
