using Ord.MasterData.Services.Dtos;
using Volo.Abp.DependencyInjection;

namespace Ord.MasterData.Repository
{
    public interface IUserRepository:IScopedDependency
    {
        Task<UserMobileDto?> GetMobileDto(Guid userId);
        Task<IEnumerable<string>> GetPermissionGrants(Guid userId);
    }
}
