using Ord.Tutorial.Utils;
using Volo.Abp.Application.Dtos;

namespace Ord.Util.Dtos;

public class CommonResultDto<T>
{
    public string Code { get; set; }
    public string? Message { get; set; }
    public bool success => Code.Equals("00");
    public T? Data { get; set; }

    public CommonResultDto<T> WithMessage(string message)
    {
        Message = message;
        return this;
    }

    // Static methods để tạo nhanh response

    /// <summary>
    /// Tạo response thành công với data
    /// </summary>
    public static CommonResultDto<T> Ok(T data)
    {
        return new CommonResultDto<T>
        {
            Code = "00",
            Message = "Success",
            Data = data
        };
    }

    /// <summary>
    /// Tạo response thất bại với mã lỗi và message
    /// </summary>
    public static CommonResultDto<T> Failed(string errorCode, string? message = null)
    {
        return new CommonResultDto<T>
        {
            Code = errorCode,
            Message = message ?? "Failed",
            Data = default(T)
        };
    }

    /// <summary>
    /// Tạo response thất bại với message (mã lỗi mặc định là "99")
    /// </summary>
    public static CommonResultDto<T> Failed(string? message = null)
    {
        return new CommonResultDto<T>
        {
            Code = "99", // Mã lỗi mặc định
            Message = message ?? "Failed",
            Data = default(T)
        };
    }

    /// <summary>
    /// Tạo response thất bại với exception
    /// </summary>
    public static CommonResultDto<T> Failed(Exception ex)
    {
        return new CommonResultDto<T>
        {
            Code = "99",
            Message = ex.Message,
            Data = default(T)
        };
    }

    /// <summary>
    /// Tạo response với điều kiện
    /// </summary>
    public static CommonResultDto<T> Create(bool isSuccess, T? data = default, string? message = null)
    {
        if (isSuccess)
        {
            return Ok(data);
        }
        else
        {
            return Failed(message);
        }
    }
}