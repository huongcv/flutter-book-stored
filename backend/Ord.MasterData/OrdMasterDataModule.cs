using Microsoft.Extensions.DependencyInjection;
using Ord.Tutorial.Data;
using Volo.Abp.AspNetCore.Mvc;
using Volo.Abp.AutoMapper;
using Volo.Abp.Dapper;
using Volo.Abp.EntityFrameworkCore;
using Volo.Abp.Modularity;

namespace Ord.MasterData
{
    [DependsOn(typeof(AbpDapperModule),
           typeof(AbpAutoMapperModule))]
    public class OrdMasterDataModule: AbpModule
    {
        public override void ConfigureServices(ServiceConfigurationContext context)
        {
            ConfigureEfCore(context);
            ConfigureAutoApiControllers();
            ConfigureAutoMapper(context);
        }
        private void ConfigureEfCore(ServiceConfigurationContext context)
        {
            context.Services.AddAbpDbContext<MasterDataDbContext>(options =>
            {
                /* You can remove "includeAllEntities: true" to create
                 * default repositories only for aggregate roots
                 * Documentation: https://docs.abp.io/en/abp/latest/Entity-Framework-Core#add-default-repositories
                 */
                options.AddDefaultRepositories(includeAllEntities: true);
            });

            Configure<AbpDbContextOptions>(options =>
            {
                options.Configure(configurationContext => { configurationContext.UseMySQL(); });
            });
        }
        private void ConfigureAutoMapper(ServiceConfigurationContext context)
        {
            context.Services.AddAutoMapperObjectMapper<OrdMasterDataModule>();
            Configure<AbpAutoMapperOptions>(options =>
            {
                /* Uncomment `validate: true` if you want to enable the Configuration Validation feature.
                 * See AutoMapper's documentation to learn what it is:
                 * https://docs.automapper.org/en/stable/Configuration-validation.html
                 */
                options.AddMaps<OrdMasterDataModule>( /* validate: true */);
            });
        }
        private void ConfigureAutoApiControllers()
        {
            Configure<AbpAspNetCoreMvcOptions>(options =>
            {
                options.ConventionalControllers.Create(
                    typeof(OrdMasterDataModule).Assembly,
                    opts =>
                    {
                        opts.RootPath = "master-data";
                    });
            });
        }
    }
}
