using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Ord.MasterData.Services;
using Ord.MasterData.Services.Dtos;
using Volo.Abp.Application.Services;
using Volo.Abp.Users;

namespace Ord.MasterData.AppServices
{
    public class BootstapAppService(
        MobileSettingService mobileSettingService,
            UserService userService,
            ICurrentUser currentUser
        ) : ApplicationService
    {
        [HttpGet("api/mobile/boostrap")]
        public async Task<BootstrapMobileAppDto> GetMobile()
        {
            var result = new BootstrapMobileAppDto();
            result.Setting = await mobileSettingService.GetSettingMobile();
            result.IsLogined = currentUser != null && currentUser.Id.HasValue;
            if (result.IsLogined)
            {
                result.User = await userService.GetUserMobileAsync(currentUser.Id.Value);
            }
            return result;
        }
    }
}
