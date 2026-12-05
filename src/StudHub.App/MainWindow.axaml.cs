using System;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Platform;
using StudHub.App.Services;
using StudHub.App.ViewModels;

namespace StudHub.App;

public partial class MainWindow : Window
{
    /// <summary>Сдвиг мыши, после которого начинается перетаскивание.</summary>
    private const double DragThreshold = 4;

    private PointerPressedEventArgs? _dragPress;
    private Point _dragOrigin;
    private int _dragProjectId;
    private bool _isDragging;

    public MainWindow()
    {
        InitializeComponent();

        Icon = new WindowIcon(
            AssetLoader.Open(new Uri("avares://StudHub.App/Assets/icons/studhub-icon.png")));

        // Перетаскивание карточек: витрина и строки «Моих проектов» помечены классом draggable.
        AddHandler(PointerPressedEvent, OnPointerPressed, RoutingStrategies.Tunnel);
        AddHandler(PointerMovedEvent, OnPointerMoved, RoutingStrategies.Tunnel);
        AddHandler(PointerReleasedEvent, OnPointerReleased, RoutingStrategies.Tunnel);

        // Сайдбар принимает карточки проекта как закладки.
        DragDrop.SetAllowDrop(BookmarksDropZone, true);
        BookmarksDropZone.AddHandler(DragDrop.DragOverEvent, OnBookmarksDragOver);
        BookmarksDropZone.AddHandler(DragDrop.DragLeaveEvent, OnBookmarksDragLeave);
        BookmarksDropZone.AddHandler(DragDrop.DropEvent, OnBookmarksDrop);
    }

    private void OnPointerPressed(object? sender, PointerPressedEventArgs e)
    {
        ResetDrag();

        if (!e.GetCurrentPoint(this).Properties.IsLeftButtonPressed || e.Source is not StyledElement source)
        {
            return;
        }

        StyledElement? current = source;

        while (current is not null)
        {
            if (current is Control control &&
                control.Classes.Contains("draggable") &&
                control.DataContext is ProjectCardViewModel { Id: > 0 } card)
            {
                _dragPress = e;
                _dragProjectId = card.Id;
                _dragOrigin = e.GetPosition(this);
                return;
            }

            current = current.Parent;
        }
    }

    private async void OnPointerMoved(object? sender, PointerEventArgs e)
    {
        if (_dragPress is null || _isDragging || _dragProjectId <= 0)
        {
            return;
        }

        if (!e.GetCurrentPoint(this).Properties.IsLeftButtonPressed)
        {
            ResetDrag();
            return;
        }

        var point = e.GetPosition(this);

        if (Math.Abs(point.X - _dragOrigin.X) < DragThreshold &&
            Math.Abs(point.Y - _dragOrigin.Y) < DragThreshold)
        {
            return;
        }

        _isDragging = true;

        try
        {
            await DragDrop.DoDragDropAsync(
                _dragPress,
                ProjectDrag.Create(_dragProjectId),
                DragDropEffects.Copy);
        }
        catch
        {
            // Отмена перетаскивания не должна ронять окно.
        }
        finally
        {
            BookmarksDropZone.Classes.Remove("dragover");
            ResetDrag();
        }
    }

    private void OnPointerReleased(object? sender, PointerReleasedEventArgs e) => ResetDrag();

    private void OnBookmarksDragOver(object? sender, DragEventArgs e)
    {
        var canDrop =
            DataContext is MainWindowViewModel { IsAuthenticated: true } &&
            ProjectDrag.CanAccept(e.DataTransfer);

        e.DragEffects = canDrop ? DragDropEffects.Copy : DragDropEffects.None;

        if (canDrop)
        {
            BookmarksDropZone.Classes.Add("dragover");
        }
        else
        {
            BookmarksDropZone.Classes.Remove("dragover");
        }

        e.Handled = true;
    }

    private void OnBookmarksDragLeave(object? sender, DragEventArgs e)
    {
        BookmarksDropZone.Classes.Remove("dragover");
        e.Handled = true;
    }

    private async void OnBookmarksDrop(object? sender, DragEventArgs e)
    {
        BookmarksDropZone.Classes.Remove("dragover");
        e.Handled = true;

        if (DataContext is MainWindowViewModel viewModel &&
            ProjectDrag.TryGetProjectId(e.DataTransfer, out var projectId))
        {
            await viewModel.AddBookmarkAsync(projectId);
        }
    }

    private void ResetDrag()
    {
        _dragPress = null;
        _dragProjectId = 0;
        _isDragging = false;
    }
}
