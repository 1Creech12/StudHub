namespace StudHub.Data.Services;

/// <summary>Результат операции без значения.</summary>
public readonly record struct OperationResult(bool Success, string? Error)
{
    public static OperationResult Ok() => new(true, null);

    public static OperationResult Fail(string error) => new(false, error);
}

/// <summary>Результат операции со значением.</summary>
public readonly record struct OperationResult<T>(bool Success, T? Value, string? Error)
{
    public static OperationResult<T> Ok(T value) => new(true, value, null);

    public static OperationResult<T> Fail(string error) => new(false, default, error);
}
