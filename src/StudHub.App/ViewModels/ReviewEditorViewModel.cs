using System.Globalization;
using Avalonia.Media;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using StudHub.App.Services;
using StudHub.Data.Services;
using StudHub.Domain.Models;
using StudHub.Domain.Services;

namespace StudHub.App.ViewModels;

/// <summary>
/// Форма отзыва поверх карточки проекта. Оценки и текст сохраняет
/// <see cref="ReviewService"/>: App только собирает <see cref="ReviewInput"/>.
/// Если пользователь уже оставлял отзыв, те же поля открываются для правки.
/// </summary>
public partial class ReviewEditorViewModel : ViewModelBase
{
    private readonly DatabaseService _database;
    private readonly SessionService _session;
    private readonly int _projectId;
    private readonly Action _close;
    private readonly Func<Task> _saved;

    private int? _reviewId;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CoverLetter))]
    private string _projectTitle = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ShowAuthorRole))]
    private string _authorName = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(ShowAuthorRole))]
    private string _authorRoleText = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasCover))]
    private byte[]? _coverImage;

    [ObservableProperty]
    private string _text = string.Empty;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasError))]
    private string? _error;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CanSave))]
    private bool _isLoading;

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(CanSave))]
    private bool _isSaving;

    public ReviewEditorViewModel(
        DatabaseService database,
        SessionService session,
        int projectId,
        Action close,
        Func<Task> saved)
    {
        _database = database;
        _session = session;
        _projectId = projectId;
        _close = close;
        _saved = saved;

        Criteria = new[]
        {
            new ReviewCriterionRowViewModel(
                "Постановка задачи",
                "Понятна ли проблема и польза",
                OnScoreChanged),
            new ReviewCriterionRowViewModel(
                "Техническая реализация",
                "Архитектура и качество кода",
                OnScoreChanged),
            new ReviewCriterionRowViewModel(
                "Интерфейс и удобство",
                "Сценарии и оформление",
                OnScoreChanged),
            new ReviewCriterionRowViewModel(
                "Работоспособность и демо",
                "Запускается и делает заявленное",
                OnScoreChanged),
            new ReviewCriterionRowViewModel(
                "Документация",
                "README и инструкция запуска",
                OnScoreChanged)
        };
    }

    public IReadOnlyList<ReviewCriterionRowViewModel> Criteria { get; }

    public bool IsEdit => _reviewId is not null;

    public string SaveText => "Опубликовать";

    public bool HasError => !string.IsNullOrWhiteSpace(Error);

    public bool CanSave => !IsSaving && !IsLoading;

    public bool HasCover => CoverImage is { Length: > 0 };

    public bool ShowAuthorRole =>
        !string.Equals(AuthorName, AuthorRoleText, StringComparison.OrdinalIgnoreCase);

    public string CoverLetter =>
        string.IsNullOrWhiteSpace(ProjectTitle)
            ? "?"
            : ProjectTitle.Trim()[..1].ToUpperInvariant();

    /// <summary>Итог — среднее пяти оценок из домена; пока оценены не все, «—».</summary>
    public string OverallText
    {
        get
        {
            if (Criteria.Any(criterion => !criterion.HasScore))
            {
                return "—";
            }

            var value = RatingCalculator.ReviewAverage(
                Criteria.Select(criterion => criterion.Score));

            return value.ToString("0.0", CultureInfo.InvariantCulture);
        }
    }

    public string TextCountText =>
        $"{Text.Length.ToString("N0", CultureInfo.GetCultureInfo("ru-RU"))} / " +
        ValidationRules.ReviewTextMaxLength.ToString(
            "N0",
            CultureInfo.GetCultureInfo("ru-RU"));

    /// <summary>Заглушка обложки — тот же градиент, что в карточке проекта.</summary>
    public IBrush CoverBrush => new LinearGradientBrush
    {
        StartPoint = new Avalonia.RelativePoint(0, 0, Avalonia.RelativeUnit.Relative),
        EndPoint = new Avalonia.RelativePoint(1, 1, Avalonia.RelativeUnit.Relative),
        GradientStops =
        {
            new GradientStop(Color.Parse("#1F3A5F"), 0),
            new GradientStop(Color.Parse("#2F81F7"), 1)
        }
    };

    /// <summary>Загружает проект для шапки и свой отзыв, если он уже есть.</summary>
    public async Task InitializeAsync()
    {
        if (_session.CurrentUser is not { } user)
        {
            Error = "Нужно войти в аккаунт.";
            return;
        }

        try
        {
            IsLoading = true;
            Error = null;

            await using var context = _database.CreateContext();

            var project = await new ProjectService(context).GetByIdAsync(_projectId);

            if (project is null)
            {
                Error = "Проект не найден или был удалён.";
                return;
            }

            ProjectTitle = project.Title;
            AuthorName = project.AuthorName;
            AuthorRoleText = PersonText.Role(project.AuthorRole);
            CoverImage = project.CoverImage;

            var reviews = await new ReviewService(context)
                .GetForProjectAsync(_projectId);

            var own = reviews.FirstOrDefault(review => review.AuthorId == user.Id);

            if (own is null)
            {
                return;
            }

            _reviewId = own.Id;
            OnPropertyChanged(nameof(IsEdit));

            Criteria[0].SetScore(own.TaskAndRelevanceScore);
            Criteria[1].SetScore(own.TechnicalImplementationScore);
            Criteria[2].SetScore(own.InterfaceAndUsabilityScore);
            Criteria[3].SetScore(own.PerformanceAndDemoScore);
            Criteria[4].SetScore(own.DocumentationAndPresentationScore);
            Text = own.Text;
        }
        catch
        {
            Error = "База данных недоступна — не удалось загрузить отзыв.";
        }
        finally
        {
            IsLoading = false;
            OnPropertyChanged(nameof(OverallText));
        }
    }

    [RelayCommand]
    private void Close() => _close();

    /// <summary>Новый отзыв — AddAsync, существующий — UpdateAsync.</summary>
    [RelayCommand]
    private async Task SaveAsync()
    {
        if (IsSaving || _session.CurrentUser is not { } user)
        {
            return;
        }

        Error = null;

        if (Criteria.Any(criterion => !criterion.HasScore))
        {
            Error = "Поставьте оценку по всем пяти критериям.";
            return;
        }

        try
        {
            IsSaving = true;

            await using var context = _database.CreateContext();
            var service = new ReviewService(context);
            var input = BuildInput();

            var result = _reviewId is { } reviewId
                ? await service.UpdateAsync(user.Id, reviewId, input)
                : await service.AddAsync(user.Id, _projectId, input);

            if (!result.Success)
            {
                Error = result.Error ?? "Не удалось сохранить отзыв.";
                return;
            }

            await _saved();
        }
        catch
        {
            Error = "База данных недоступна — отзыв не сохранён.";
        }
        finally
        {
            IsSaving = false;
        }
    }

    /// <summary>Удаление своего отзыва — только в режиме редактирования.</summary>
    [RelayCommand]
    private async Task DeleteAsync()
    {
        if (IsSaving || _reviewId is not { } reviewId ||
            _session.CurrentUser is not { } user)
        {
            return;
        }

        Error = null;

        try
        {
            IsSaving = true;

            await using var context = _database.CreateContext();
            var result = await new ReviewService(context).DeleteAsync(user.Id, reviewId);

            if (!result.Success)
            {
                Error = result.Error ?? "Не удалось удалить отзыв.";
                return;
            }

            await _saved();
        }
        catch
        {
            Error = "База данных недоступна — отзыв не удалён.";
        }
        finally
        {
            IsSaving = false;
        }
    }

    private ReviewInput BuildInput() => new()
    {
        TaskAndRelevanceScore = Criteria[0].Score,
        TechnicalImplementationScore = Criteria[1].Score,
        InterfaceAndUsabilityScore = Criteria[2].Score,
        PerformanceAndDemoScore = Criteria[3].Score,
        DocumentationAndPresentationScore = Criteria[4].Score,
        Text = Text
    };

    private void OnScoreChanged() => OnPropertyChanged(nameof(OverallText));

    partial void OnTextChanged(string value) =>
        OnPropertyChanged(nameof(TextCountText));
}
