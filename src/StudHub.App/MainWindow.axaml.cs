using System;
using Avalonia.Controls;
using Avalonia.Platform;

namespace StudHub.App;

public partial class MainWindow : Window
{
    public MainWindow()
    {
        InitializeComponent();

        Icon = new WindowIcon(
            AssetLoader.Open(new Uri("avares://StudHub.App/Assets/icons/studhub-icon.png")));
    }
}
