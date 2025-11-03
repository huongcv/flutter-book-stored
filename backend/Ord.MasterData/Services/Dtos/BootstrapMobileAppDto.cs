namespace Ord.MasterData.Services.Dtos
{
    public class BootstrapMobileAppDto
    {
        public bool IsLogined { get; set; }
        public UserMobileDto? User { get; set; }
        public SettingMobileDto Setting { get; set; }
    }
    public class UserMobileDto
    {
        public Guid Id { get; set; }
        public Guid? TenantId { get; set; }
        public string? UserName { get; set; }
        public string? Name { get; set; }
        public string? Email { get; set; }
        public IEnumerable<string>? Permissions { get; set; }
    }
    public class SettingMobileDto
    {
        public string? Logo { get; set; }
        public Dictionary<string, object>? ExtendsData { get; set; }
    }
}
