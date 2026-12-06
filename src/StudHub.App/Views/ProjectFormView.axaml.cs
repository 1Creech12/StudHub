using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Platform.Storage;
using StudHub.App.ViewModels;

namespace StudHub.App.Views;

/// <summary>
/// Форма проекта: выбор обложки, перетаскивание файла и кнопки Markdown.
/// Вся бизнес-логика — в <see cref="ProjectFormViewModel"/> и Data-сервисах.
/// </summary>
public partial class ProjectFormView : UserControl
{
    public ProjectFormView()
    {
        InitializeComponent();

        // Обложку можно перетащить в пунктирную область.
        DragDrop.SetAllowDrop(CoverDropZone, true);
        CoverDropZone.AddHandler(DragDrop.DragOverEvent, OnCoverDragOver);
        CoverDropZone.AddHandler(DragDrop.DropEvent, OnCoverDrop);
    }

    private async void OnPickCoverClick(object? sender, RoutedEventArgs e)
    {
        if (DataContext is not ProjectFormViewModel viewModel)
        {
            return;
        }

        var topLevel = TopLevel.GetTopLevel(this);

        if (topLevel?.StorageProvider is null)
        {
            return;
        }

        var files = await topLevel.StorageProvider.OpenFilePickerAsync(
            new FilePickerOpenOptions
            {
                Title = "Выберите обложку",
                AllowMultiple = false,
                FileTypeFilter = new[]
                {
                    new FilePickerFileType("Изображения")
                    {
                        Patterns = new[] { "*.png", "*.jpg", "*.jpeg" },
                        MimeTypes = new[] { "image/png", "image/jpeg" }
                    }
                }
            });

        if (files.Count == 0)
        {
            return;
        }

        await using var stream = await files[0].OpenReadAsync();
        await viewModel.SetCoverAsync(stream);
    }

    private void OnCoverDragOver(object? sender, DragEventArgs e)
    {
        e.DragEffects = e.DataTransfer.Contains(DataFormat.File)
            ? DragDropEffects.Copy
            : DragDropEffects.None;

        e.Handled = true;
    }

    private async void OnCoverDrop(object? sender, DragEventArgs e)
    {
        e.Handled = true;

        if (DataContext is not ProjectFormViewModel viewModel)
        {
            return;
        }

        var files = e.DataTransfer.TryGetFiles();
        var file = files?.OfType<IStorageFile>().FirstOrDefault();

        if (file is null)
        {
            return;
        }

        await using var stream = await file.OpenReadAsync();
        await viewModel.SetCoverAsync(stream);
    }

    private void OnTagInputKeyDown(object? sender, KeyEventArgs e)
    {
        if (DataContext is not ProjectFormViewModel viewModel)
        {
            return;
        }

        if (e.Key == Key.Enter)
        {
            viewModel.AddTagCommand.Execute(null);
            e.Handled = true;
        }
        else if (e.Key == Key.Back &&
                 sender is TextBox { Text.Length: 0 })
        {
            viewModel.RemoveLastTagCommand.Execute(null);
            e.Handled = true;
        }
    }

    private void OnBoldClick(object? sender, RoutedEventArgs e) =>
        WrapSelection("**", "**", "текст");

    private void OnItalicClick(object? sender, RoutedEventArgs e) =>
        WrapSelection("*", "*", "текст");

    private void OnCodeClick(object? sender, RoutedEventArgs e) =>
        WrapSelection("`", "`", "код");

    private void OnLinkClick(object? sender, RoutedEventArgs e) =>
        WrapSelection("[", "](https://)", "текст");

    private void OnHeadingClick(object? sender, RoutedEventArgs e) =>
        PrefixLine("## ");

    private void OnBulletClick(object? sender, RoutedEventArgs e) =>
        PrefixLine("- ");

    /// <summary>Оборачивает выделение в Markdown-разметку.</summary>
    private void WrapSelection(string before, string after, string placeholder)
    {
        var box = FullDescriptionBox;
        var text = box.Text ?? string.Empty;
        var start = Math.Clamp(box.SelectionStart, 0, text.Length);
        var end = Math.Clamp(box.SelectionEnd, start, text.Length);
        var selected = text[start..end];
        var content = selected.Length == 0 ? placeholder : selected;

        box.Text = text[..start] + before + content + after + text[end..];
        box.SelectionStart = start + before.Length;
        box.SelectionEnd = start + before.Length + content.Length;
        box.Focus();
    }

    /// <summary>Добавляет Markdown-префикс к началу текущей строки.</summary>
    private void PrefixLine(string prefix)
    {
        var box = FullDescriptionBox;
        var text = box.Text ?? string.Empty;
        var start = Math.Clamp(box.SelectionStart, 0, text.Length);
        var lineStart = start == 0 ? 0 : text.LastIndexOf('\n', start - 1) + 1;

        box.Text = text[..lineStart] + prefix + text[lineStart..];
        box.SelectionStart = start + prefix.Length;
        box.SelectionEnd = start + prefix.Length;
        box.Focus();
    }
}
