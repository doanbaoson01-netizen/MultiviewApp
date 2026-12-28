using Microsoft.EntityFrameworkCore;
using multiview_backend.Data;
using multiview_backend.Services;

var builder = WebApplication.CreateBuilder(args);
builder.Configuration.AddUserSecrets<Program>();

builder.WebHost.ConfigureKestrel(serverOptions => {
    serverOptions.ListenAnyIP(5286);
    serverOptions.ListenAnyIP(7125, listenOptions =>
    {
        listenOptions.UseHttps();
    });
});

// Register database connection
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(
        builder.Configuration.GetConnectionString("DefaultConnection")
    )
);

// Add services to the container.

builder.Services.AddControllers();
// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();
builder.Services.AddHttpClient<YoutubeService>();
builder.Services.AddHttpClient<HolodexService>();

var app = builder.Build();

// Test database connection
app.MapGet("/db-check", async (AppDbContext db) =>
{
    bool connected = await db.Database.CanConnectAsync();

    return connected
        ? Results.Ok("Connected to SQL Server!")
        : Results.Problem("Cannot connect to SQL Server.");
});

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

app.UseAuthorization();

app.MapControllers();

app.MapGet("/users", async (AppDbContext db) =>
{
    return await db.Users.ToListAsync();
});
app.MapGet("/channels", async (AppDbContext db) =>
{
    return await db.Channels.ToListAsync();
});

app.MapGet("/favorites", async (AppDbContext db) =>
{
    return await db.Favorites.ToListAsync();
});

app.Run();
