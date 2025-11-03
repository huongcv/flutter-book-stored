using Ord.MasterData.Repository;
using Ord.MasterData.Services.Dtos;
using Volo.Abp.Domain.Services;

namespace Ord.MasterData.Services
{
    public class UserService(IUserRepository userRepository) : DomainService
    {
        public async Task<UserMobileDto> GetUserMobileAsync(Guid id)
        {
            var result = await userRepository.GetMobileDto(id);
            result.Permissions = await userRepository.GetPermissionGrants(id);
            return result;
        }
    }
}
