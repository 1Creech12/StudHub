using CommunityToolkit.Mvvm.ComponentModel;

namespace StudHub.App.ViewModels;

/// <summary>Карточка проекта в сетке витрины (ФТ-6).</summary>
public partial class ProjectCardViewModel : ViewModelBase
{
    [ObservableProperty]
    private string _title = string.Empty;

    [ObservableProperty]
    private string _shortDescription = string.Empty;

    [ObservableProperty]
    private string _authorName = string.Empty;

    [ObservableProperty]
    private double _rating;

    [ObservableProperty]
    private int _reviewsCount;

    [ObservableProperty]
    private bool _isVerified;
}
