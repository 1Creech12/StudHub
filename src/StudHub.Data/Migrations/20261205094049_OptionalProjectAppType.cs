using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace StudHub.Data.Migrations
{
    /// <inheritdoc />
    public partial class OptionalProjectAppType : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropCheckConstraint(
                name: "CK_projects_app_type",
                table: "projects");

            migrationBuilder.AddCheckConstraint(
                name: "CK_projects_app_type",
                table: "projects",
                sql: "app_type IN ('', 'mobile', 'web', 'desktop')");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropCheckConstraint(
                name: "CK_projects_app_type",
                table: "projects");

            migrationBuilder.AddCheckConstraint(
                name: "CK_projects_app_type",
                table: "projects",
                sql: "app_type IN ('mobile', 'web', 'desktop')");
        }
    }
}
