using System.ComponentModel.DataAnnotations;

namespace Ord.MasterData.Services.Dtos;

public class LoginOutputDto
{
    public string access_token { get; set; }
}

public class LoginDto
{
    [Required]
    public string UserName { get; set; }
    [Required]
    public string Password { get; set; }
}