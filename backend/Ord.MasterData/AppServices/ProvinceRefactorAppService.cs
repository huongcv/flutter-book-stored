using Microsoft.AspNetCore.Mvc;
using Ord.Tutorial.Entities;
using Ord.Tutorial.Repository;
using Ord.Tutorial.Services.Dtos;
using Volo.Abp;
using Volo.Abp.Application.Dtos;
using Volo.Abp.Application.Services;

namespace Ord.MasterData.AppServices;

public class ProvinceRefactorAppService(
    IProvinceRepository provinceRepository,
    IWardRepository wardRepository)
    : CrudAppService<ProvinceEntity, ProvinceDto, int, ProvincePagedRequestDto, CreateUpdateProvinceDto>(
        provinceRepository)
{
    protected override async Task<IQueryable<ProvinceEntity>> CreateFilteredQueryAsync(ProvincePagedRequestDto input)
    {
        var query = await base.CreateFilteredQueryAsync(input);
        query.WhereIf(!string.IsNullOrWhiteSpace(input.Filter), x =>
            x.Code.Contains(input.Filter) ||
            x.Name.Contains(input.Filter));
        return query;
    }

    [HttpPost]
    [ActionName("GetPaged")]
    public override async Task<PagedResultDto<ProvinceDto>> GetListAsync(ProvincePagedRequestDto input)
    {
        return await base.GetListAsync(input);
    }

    protected override async Task<ProvinceDto> MapToGetOutputDtoAsync(ProvinceEntity entity)
    {
        var dto = await base.MapToGetOutputDtoAsync(entity);
        // cho phép sửa code nếu chưa có ward dùng 
        // giảm thiểu được khi ở front-end
        dto.IsCodeEditable = !await provinceRepository.IsUsingInWard(entity.Id);
        return dto;
    }

    [HttpPost]
    [ActionName("Create")]
    public override Task<ProvinceDto> CreateAsync(CreateUpdateProvinceDto input)
    {
        return base.CreateAsync(input);
    }

    [HttpPost]
    [ActionName("Update")]
    public override Task<ProvinceDto> UpdateAsync(int id, CreateUpdateProvinceDto input)
    {
        return base.UpdateAsync(id, input);
    }

    [HttpPost]
    [ActionName("Remove")]
    public override async Task DeleteAsync(int id)
    {
        // không cần kiểm tra id có tồn tại không (vì nó nằm tại base rồi)


        if (await provinceRepository.IsUsingInWard(id))
        {
            throw new UserFriendlyException($"Cannot delete. This province is assigned to with wards!");
        }

        await base.DeleteAsync(id);
    }

    // Sử dụng kết hợp để map entity và validate
    protected override async Task<ProvinceEntity> MapToEntityAsync(CreateUpdateProvinceDto createInput)
    {
        if (await provinceRepository.ExistsByCodeAsync(createInput.Code, null))
        {
            throw new UserFriendlyException($"Province code '{createInput.Code}' already exists");
        }

        // hơi thừa (cẩn thận quá :D)
        // if (await _provinceRepository.AnyAsync(x => x.Name == createInput.Name))
        //     throw new UserFriendlyException($"Province name '{createInput.Name}' already exists");
        return await base.MapToEntityAsync(createInput);
    }

    // map cho entity update và validate
    protected override async Task MapToEntityAsync(CreateUpdateProvinceDto updateInput, ProvinceEntity entity)
    {
        // không cần kiểm tra id có tồn tại không nữa

        // kiểm tra code khi có update mới
        if (updateInput.Code != entity.Code)
        {
            if (await provinceRepository.ExistsByCodeAsync(updateInput.Code, entity.Id))
            {
                throw new UserFriendlyException($"Province code '{updateInput.Code}' already exists");
            }

            // cho phép cập nhật provinceCode
            await wardRepository.UpdateProvinceCodeAsync(entity.Code, updateInput.Code);
        }

        await base.MapToEntityAsync(updateInput, entity);
        //   throw new UserFriendlyException($"Test rollback");
    }
}