using Ord.MasterData.Repository;
using Ord.MasterData.Services.Dtos;
using Ord.Tutorial.Repository;
using Volo.Abp.DependencyInjection;

namespace Ord.MasterData.Data.Repository
{
    public class UserRepository : DapperSupportRepository, IUserRepository
    {
        public UserRepository(IAbpLazyServiceProvider serviceProvider) : base(serviceProvider)
        {
        }

        public Task<UserMobileDto?> GetMobileDto(Guid id)
        {
            const string sql = $@"SELECT Id,TenantId,UserName,Name,Email
                from AbpUsers where Id = @id ";
            return QueryFirstOrDefaultAsync<UserMobileDto>(sql, new
            {
                id = id
            });
        }

        public Task<IEnumerable<string>> GetPermissionGrants(Guid userId)
        {
            const string sql = $@"SELECT rp.Name 
            from AbpPermissionGrants rp
            join AbpRoles r on rp.ProviderKey = r.NormalizedName and rp.ProviderName = 'R' 
            join AbpUserRoles ur on ur.RoleId = r.Id
            where ur.UserId = @userId";
            return QueryListAsync<string>(sql, new
            {
                userId = userId
            });
        }
    }
}
