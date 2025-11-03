using Microsoft.Extensions.Configuration;
using Ord.MasterData.Services.Dtos;
using RestSharp;
using Volo.Abp;
using Volo.Abp.Domain.Services;

namespace Ord.MasterData.Services;

public class OAuthService(IConfiguration configuration) : IDomainService
{

    public async Task<LoginOutputDto> LoginAsync(LoginDto input)
    {
        // Lấy URL từ cấu hình appsettings.json
        var authority = configuration["AuthServer:Authority"];
        var tokenUrl = $"{authority.TrimEnd('/')}/connect/token";

        // Tạo client và request
        var options = new RestClientOptions(tokenUrl)
        {
            ThrowOnAnyError = false,
            Timeout = TimeSpan.FromSeconds(90)
        };
        var client = new RestClient(options);

        var request = new RestRequest("", Method.Post);
        request.AddHeader("Content-Type", "application/x-www-form-urlencoded");

        // Gửi form data (RestSharp mới dùng AddParameter(key, value, ParameterType.GetOrPost))
        request.AddParameter("grant_type", "password");
        request.AddParameter("client_id", "Tutorial_App");
        request.AddParameter("username", input.UserName);
        request.AddParameter("password", input.Password);
        request.AddParameter("audience", "Tutorial");
        request.AddParameter("scope", "openid profile email offline_access Tutorial");

        // Gọi API
        var response = await client.ExecuteAsync<LoginOutputDto>(request);
        if (!response.IsSuccessful)
        {
            throw new UserFriendlyException("LOGIN_FALID");
        }
        return response.Data;
    }
}