using StudHub.Domain.Services;

namespace StudHub.Tests.Domain;

public class SlugGeneratorTests
{
    [Fact]
    public void FromTitle_TransliteratesRussian()
    {
        Assert.Equal("moy-proekt", SlugGenerator.FromTitle("Мой проект"));
    }

    [Fact]
    public void FromTitle_KeepsLatinAndDigits()
    {
        Assert.Equal("studhub-2026", SlugGenerator.FromTitle("StudHub 2026"));
    }

    [Fact]
    public void FromTitle_EmptyTitle_ReturnsFallback()
    {
        Assert.Equal("project", SlugGenerator.FromTitle("   "));
    }
}
