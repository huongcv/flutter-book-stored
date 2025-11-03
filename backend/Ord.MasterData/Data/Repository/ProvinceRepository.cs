using Ord.Tutorial.Data;
using Ord.Tutorial.Entities;
using Volo.Abp.DependencyInjection;
using Volo.Abp.EntityFrameworkCore;

namespace Ord.Tutorial.Repository;

public class ProvinceRepository : BaseRepository<ProvinceEntity, int>, IProvinceRepository
{
    public ProvinceRepository(IAbpLazyServiceProvider serviceProvider) : base(serviceProvider)
    {
    }

    public async Task<bool> ExistsByCodeAsync(string code, int? provinceId)
    {
        var sql = @"
        SELECT EXISTS(
            SELECT 1
            FROM Provinces
            WHERE Code = @Code  AND IsDeleted = 0
              AND (@ProvinceId = 0 OR Id <> @ProvinceId)
        ) AS IsExists;
    ";

        var result = await QueryFirstOrDefaultAsync<bool?>(sql,
            new
            {
                Code = code,
                ProvinceId = provinceId ?? 0
            });
        return result == true;
    }

    public async Task<bool> IsUsingInWard(int id)
    {
        var sql = $@"SELECT EXISTS(
            SELECT 1 
            FROM Wards w
            JOIN Provinces p ON w.ProvinceCode = p.Code
            WHERE p.IsDeleted = 0 AND w.IsDeleted = 0 AND p.Id = @ProvinceId
            ) AS IsExists";
        var result = await QueryFirstOrDefaultAsync<bool?>(sql, new { ProvinceId = id });
        return result == true;
    }
}