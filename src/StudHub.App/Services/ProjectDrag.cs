using System.Globalization;
using Avalonia.Input;

namespace StudHub.App.Services;

/// <summary>
/// Данные перетаскивания карточки проекта в закладки. Используется собственный
/// формат, чтобы принять только перетаскивание из самого приложения.
/// </summary>
public static class ProjectDrag
{
    private static readonly DataFormat<string> Format =
        DataFormat.CreateStringApplicationFormat("studhub-project-id");

    /// <summary>Готовый объект переноса с идентификатором проекта.</summary>
    public static IDataTransfer Create(int projectId)
    {
        var transfer = new DataTransfer();

        transfer.Add(DataTransferItem.Create(
            Format,
            projectId.ToString(CultureInfo.InvariantCulture)));

        return transfer;
    }

    /// <summary>Подходит ли перенос для закладок.</summary>
    public static bool CanAccept(IDataTransfer? transfer) => transfer?.Contains(Format) == true;

    /// <summary>Достаёт идентификатор проекта из переноса.</summary>
    public static bool TryGetProjectId(IDataTransfer? transfer, out int projectId)
    {
        projectId = 0;

        if (transfer is null || !transfer.Contains(Format))
        {
            return false;
        }

        var value = transfer.TryGetValue(Format);

        return int.TryParse(
                   value,
                   NumberStyles.Integer,
                   CultureInfo.InvariantCulture,
                   out projectId) &&
               projectId > 0;
    }
}
