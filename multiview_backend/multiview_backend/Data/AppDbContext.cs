using Microsoft.EntityFrameworkCore;
using multiview_backend.Models;

namespace multiview_backend.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public DbSet<User> Users { get; set; }
    public DbSet<Channel> Channels { get; set; }
    public DbSet<Favorite> Favorites { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<User>().ToTable("Users");
        modelBuilder.Entity<Channel>().ToTable("Channel");
        modelBuilder.Entity<Favorite>().ToTable("Favorites");

        modelBuilder.Entity<Favorite>()
            .HasKey(f => new { f.UserID, f.ChannelID });

        modelBuilder.Entity<Favorite>()
            .HasOne<User>()
            .WithMany()
            .HasForeignKey(f => f.UserID);

        modelBuilder.Entity<Favorite>()
            .HasOne<Channel>()
            .WithMany()
            .HasForeignKey(f => f.ChannelID);
    }
}