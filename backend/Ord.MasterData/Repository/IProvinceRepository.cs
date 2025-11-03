using Ord.Tutorial.Entities;
using Volo.Abp.DependencyInjection;
using Volo.Abp.Domain.Repositories;

namespace Ord.Tutorial.Repository;

public interface IProvinceRepository : IRepository<ProvinceEntity, int>, IScopedDependency
{
    Task<bool> ExistsByCodeAsync(string code, int? provinceId);
    Task<bool> IsUsingInWard(int id);
}