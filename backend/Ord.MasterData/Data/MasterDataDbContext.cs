using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Ord.Tutorial.Entities;
using Volo.Abp.EntityFrameworkCore;
using Volo.Abp.EntityFrameworkCore.Modeling;

namespace Ord.Tutorial.Data;

public class MasterDataDbContext(DbContextOptions<MasterDataDbContext> options) : AbpDbContext<MasterDataDbContext>(options)
{
    public virtual DbSet<BookEntity> Books { get; set; }
    public virtual DbSet<ProvinceEntity> Provinces { get; set; }
    public virtual DbSet<WardEntity> Wards { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
    {
#if DEBUG
        optionsBuilder
            .EnableSensitiveDataLogging() // hiện giá trị parameters
            .EnableDetailedErrors()       // hiện lỗi chi tiết
            .LogTo(Console.WriteLine, LogLevel.Information); // in ra console
#endif
        base.OnConfiguring(optionsBuilder);
    }

    protected override void OnModelCreating(ModelBuilder builder)
    {
        base.OnModelCreating(builder);


        /* Configure your own entities here */

        builder.Entity<BookEntity>(b =>
        {
            b.ConfigureByConvention();
            b.Property(x => x.Name).IsRequired().HasMaxLength(200);
        });
        builder.Entity<ProvinceEntity>(p =>
        {
            p.ConfigureByConvention();

            p.ToTable("Provinces");
            p.HasIndex(x => x.Code).IsUnique();
            p.Property(x => x.Code).IsRequired().HasMaxLength(50);
            p.Property(x => x.Name).IsRequired().HasMaxLength(255);
        });

        builder.Entity<WardEntity>(w =>
        {
            w.ConfigureByConvention();
            w.HasIndex(x => x.Code).IsUnique();
            w.Property(x => x.Code).IsRequired().HasMaxLength(50);
            w.Property(x => x.Name).IsRequired().HasMaxLength(255);
            w.Property(x => x.ProvinceCode).IsRequired().HasMaxLength(50);

            w.HasOne<ProvinceEntity>()
                .WithMany()
                .HasForeignKey(w => w.ProvinceCode)
                .HasPrincipalKey(p => p.Code)
                .OnDelete(DeleteBehavior.Restrict);
        });
    }
}