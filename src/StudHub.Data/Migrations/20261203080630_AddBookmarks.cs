using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace StudHub.Data.Migrations
{
    /// <inheritdoc />
    public partial class AddBookmarks : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "bookmarks",
                columns: table => new
                {
                    user_id = table.Column<int>(type: "int", nullable: false),
                    project_id = table.Column<int>(type: "int", nullable: false),
                    created_at = table.Column<DateTime>(type: "datetime(6)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_bookmarks", x => new { x.user_id, x.project_id });
                    table.ForeignKey(
                        name: "FK_bookmarks_projects_project_id",
                        column: x => x.project_id,
                        principalTable: "projects",
                        principalColumn: "id",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_bookmarks_users_user_id",
                        column: x => x.user_id,
                        principalTable: "users",
                        principalColumn: "id",
                        onDelete: ReferentialAction.Cascade);
                })
                .Annotation("MySql:CharSet", "utf8mb4");

            migrationBuilder.CreateIndex(
                name: "IX_bookmarks_project_id",
                table: "bookmarks",
                column: "project_id");

            // Не больше 8 закладок на пользователя: MySQL не поддерживает CHECK с подзапросом.
            migrationBuilder.Sql(
                "CREATE TRIGGER trg_bookmarks_limit_before_insert " +
                "BEFORE INSERT ON bookmarks FOR EACH ROW " +
                "BEGIN " +
                "IF (SELECT COUNT(*) FROM bookmarks WHERE user_id = NEW.user_id) >= 8 THEN " +
                "SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Нельзя добавить больше 8 закладок'; " +
                "END IF; " +
                "END;");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("DROP TRIGGER IF EXISTS trg_bookmarks_limit_before_insert;");

            migrationBuilder.DropTable(
                name: "bookmarks");
        }
    }
}
