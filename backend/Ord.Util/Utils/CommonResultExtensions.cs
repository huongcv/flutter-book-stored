using Ord.Util.Dtos;

namespace Ord.Tutorial.Utils;

public static class CommonResultExtensions
{
    public static CommonResultDto<T> ToOk<T>(this T data, string? message = null)
    {
        return new CommonResultDto<T>
        {
            Code = "00",
            Message = message ?? "Success",
            Data = data
        };
    }
}

// Thêm class helper không generic
public static class AppServiceResult
{
    public static CommonResultDto<T> Ok<T>(T data = default)
        => new() { Code = "00", Message = "Success", Data = data };

    // Các method Failed  
    public static CommonResultDto<T> Fail<T>(string? message = null)
        => new() { Code = "99", Message = message ?? "Failed", Data = default };

    public static CommonResultDto<T> Fail<T>(string code, string? message)
        => new() { Code = code, Message = message, Data = default };
}