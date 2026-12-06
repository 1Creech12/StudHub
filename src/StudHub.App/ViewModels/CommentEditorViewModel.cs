using System.Globalization;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Services;

namespace StudHub.App.ViewModels;

/// <summary>
/// Форма нового комментария к проекту. Текст сохраняет
/// <see cref="CommentService"/>, проверки длины — тоже на его стороне.
/// </summary>
public partial class CommentEditorViewModel : ViewModelBase
{
    private readonly DatabaseService _database;
    private readonly SessionService _session;
    private readonly int _projectId;
    private readonly Action _close;
    private readonly Func<Task> _saved;

    [ObservableProperty]
    private string _text = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasError))]
    private string? _error;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CanSave))]
    private bool _isSaving;

    public CommentEditorViewModel(
        DatabaseService database,
        SessionService session,
        int projectId,
        string projectTitle,
        Action close,
        Func<Task> saved)
    {
        _database = database;
        _session = session;
        _projectId = projectId;
        _close = close;
        _saved = saved;
        ProjectTitle = projectTitle;
    }

    public string ProjectTitle { get; }

    public bool HasError => !string.IsNullOrWhiteSpace(Error);

    public bool CanSave => !IsSaving;

    public string CommentLimitText =>
        ValidationRules.CommentTextMaxLength.ToString(
            "N0",
            CultureInfo.GetCultureInfo("ru-RU"));

    public string TextCountText =>
        $"{Text.Length.ToString("N0", CultureInfo.GetCultureInfo("ru-RU"))} / " +
        CommentLimitText;

    [RelayCommand]
    private void Close() => _close();

    [RelayCommand]
    private async Task SaveAsync()
    {
        if (IsSaving || _session.CurrentUser is not { } user)
        {
            return;
        }

        Error = null;

        try
        {
            IsSaving = true;

            await using var context = _database.CreateContext();
            var result = await new CommentService(context)
                .AddAsync(user.Id, _projectId, Text);

            if (!result.Success)
            {
                Error = result.Error ?? "Не удалось отправить комментарий.";
                return;
            }

            await _saved();
        }
        catch
        {
            Error = "База данных недоступна — комментарий не отправлен.";
        }
        finally
        {
            IsSaving = false;
        }
    }

    partial void OnTextChanged(string value) =>
        OnPropertyChanged(nameof(TextCountText));
}
