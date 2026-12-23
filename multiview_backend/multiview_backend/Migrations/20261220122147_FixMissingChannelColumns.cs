using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace multiview_backend.Migrations
{
    /// <inheritdoc />
    public partial class FixMissingChannelColumns : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
        name: "YoutubeChannelID",
        table: "Channel",
        type: "nvarchar(max)",
        nullable: false,
        defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "ChannelName",
                table: "Channel",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "ChannelThumbnail",
                table: "Channel",
                type: "nvarchar(max)",
                nullable: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
        name: "YoutubeChannelID",
        table: "Channel");

            migrationBuilder.DropColumn(
                name: "ChannelName",
                table: "Channel");

            migrationBuilder.DropColumn(
                name: "ChannelThumbnail",
                table: "Channel");
        }
    }
}
