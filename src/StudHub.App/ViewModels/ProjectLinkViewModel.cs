using System.Diagnostics;
using CommunityToolkit.Mvvm.Input;

namespace StudHub.App.ViewModels;

/// <summary>Ссылка проекта в блоке «О проекте»: открывается в браузере.</summary>
public sealed class ProjectLinkViewModel
{
    public ProjectLinkViewModel(string title, string url, bool hasSeparator)
    {
        Title = title;
        Url = url;
        HasSeparator = hasSeparator;
        OpenCommand = new RelayCommand(Open);
    }

    public string Title { get; }

    public string Url { get; }

    /// <summary>Точка-разделитель перед ссылкой, кроме первой.</summary>
    public bool HasSeparator { get; }

    public IRelayCommand OpenCommand { get; }

    private void Open()
    {
        if (string.IsNullOrWhiteSpace(Url))
        {
            return;
        }

        try
        {
            Process.Start(new ProcessStartInfo(Url) { UseShellExecute = true });
        }
        catch
        {
            // Некорректная ссылка не должна ронять карточку.
        }
    }
}
