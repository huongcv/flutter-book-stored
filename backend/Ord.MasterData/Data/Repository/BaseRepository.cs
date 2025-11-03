using System.Data;
using Dapper;
using Ord.Tutorial.Data;
using Volo.Abp.DependencyInjection;
using Volo.Abp.Domain.Entities;
using Volo.Abp.Domain.Repositories.Dapper;
using Volo.Abp.Domain.Repositories.EntityFrameworkCore;
using Volo.Abp.EntityFrameworkCore;

namespace Ord.Tutorial.Repository;

public class DapperSupportRepository : DapperRepository<MasterDataDbContext>
{
    public DapperSupportRepository(IAbpLazyServiceProvider serviceProvider)
        : base(serviceProvider.LazyGetService<IDbContextProvider<MasterDataDbContext>>())
    {
    }

    public async Task<int> ExecuteAsync(string sql, object? param = null, CommandType? commandType = null)
    {
        var conn = await GetDbConnectionAsync();
        var tran = await GetDbTransactionAsync();
        return await conn.ExecuteAsync(sql, param, tran, commandType: commandType);
    }

    public async Task<T?> QueryFirstOrDefaultAsync<T>(string sql, object? param = null, CommandType? commandType = null)
    {
        var conn = await GetDbConnectionAsync();
        var tran = await GetDbTransactionAsync();
        return await conn.QueryFirstOrDefaultAsync<T>(sql, param, tran, commandType: commandType);
    }

    public async Task<IEnumerable<T>> QueryListAsync<T>(string sql, object? param = null, CommandType? commandType = null)
    {
        var conn = await GetDbConnectionAsync();
        var tran = await GetDbTransactionAsync();
        return await conn.QueryAsync<T>(sql, param, tran, commandType: commandType);
    }
}

public class BaseRepository<TEntity, TKey> :
    EfCoreRepository<MasterDataDbContext, TEntity, TKey>
    where TEntity : class, IEntity<TKey>
{

    private DapperSupportRepository _dapper;
    public BaseRepository(IAbpLazyServiceProvider serviceProvider)
        : base(serviceProvider.LazyGetService<IDbContextProvider<MasterDataDbContext>>())
    {
        _dapper = new DapperSupportRepository(serviceProvider);
    }

    // Kế thừa khả năng Dapper bằng composition (gọi BaseEfRepository)
    protected async Task<int> ExecuteAsync(string sql, object? param = null, CommandType? commandType = null)
        => await _dapper.ExecuteAsync(sql, param, commandType);

    protected async Task<T?> QueryFirstOrDefaultAsync<T>(string sql, object? param = null, CommandType? commandType = null)
        => await _dapper.QueryFirstOrDefaultAsync<T>(sql, param, commandType);

    protected async Task<IEnumerable<T>> QueryListAsync<T>(string sql, object? param = null, CommandType? commandType = null)
        => await _dapper.QueryListAsync<T>(sql, param, commandType);

}
