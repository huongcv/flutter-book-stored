using Ord.Tutorial.Entities;
using Volo.Abp.DependencyInjection;
using Volo.Abp.Domain.Repositories;

namespace Ord.Tutorial.Repository;

public interface IWardRepository : IRepository<WardEntity, int>, IScopedDependency
{
    Task<int> UpdateProvinceCodeAsync(string codeOld, string codeNew);
}