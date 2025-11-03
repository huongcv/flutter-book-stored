using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Configuration;
using Ord.MasterData.Services;
using Ord.MasterData.Services.Dtos;
using Ord.Tutorial.Utils;
using Ord.Util.Dtos;
using Volo.Abp.Application.Services;

namespace Ord.MasterData.AppServices;

public class AuthAppService(OAuthService oAuth) : ApplicationService
{
    private readonly IConfiguration _configuration;

    [HttpPost("api/auth/login")]
    public async Task<CommonResultDto<LoginOutputDto>> LoginAsync(LoginDto input)
    {
        var dto = await oAuth.LoginAsync(input);
        return AppServiceResult.Ok(dto);
    }
}