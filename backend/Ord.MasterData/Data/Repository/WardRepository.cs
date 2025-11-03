using Ord.Tutorial.Data;
using Ord.Tutorial.Entities;
using Volo.Abp.DependencyInjection;
using Volo.Abp.EntityFrameworkCore;

namespace Ord.Tutorial.Repository;

public class WardRepository : BaseRepository<WardEntity, int>, IWardRepository
{
    public WardRepository(IAbpLazyServiceProvider serviceProvider) : base(serviceProvider)
    {
    }


    /// <summary>
    /// Cập nhật lại ProvinceCode trong bảng Wards khi mã Code của Province thay đổi.
    /// </summary>
    public async Task<int> UpdateProvinceCodeAsync(string codeOld, string codeNew)
    {
        var sql = @"
            UPDATE Wards
            SET ProvinceCode = @CodeNew
            WHERE ProvinceCode = @CodeOld
              AND IsDeleted = 0;
        ";

        return await ExecuteAsync(sql, new { CodeNew = codeNew, CodeOld = codeOld });
    }
}