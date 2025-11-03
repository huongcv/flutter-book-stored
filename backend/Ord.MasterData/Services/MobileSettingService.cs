using Ord.MasterData.Services.Dtos;
using Volo.Abp.Domain.Services;

namespace Ord.MasterData.Services
{
    public class MobileSettingService : DomainService
    {
        public async Task<SettingMobileDto> GetSettingMobile()
        {
            var result = new SettingMobileDto();
            return result;
        }
    }
}
