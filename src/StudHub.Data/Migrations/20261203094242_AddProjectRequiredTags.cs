using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace StudHub.Data.Migrations
{
    /// <inheritdoc />
    public partial class AddProjectRequiredTags : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("ALTER TABLE tags ADD COLUMN group_name varchar(16) NOT NULL DEFAULT 'general';");

            migrationBuilder.Sql("ALTER TABLE projects ADD COLUMN category varchar(16) NULL;");
            migrationBuilder.Sql("ALTER TABLE projects ADD COLUMN app_type varchar(16) NULL;");

            // Заполняем существующие проекты допустимыми значениями.
            migrationBuilder.Sql(@"
                UPDATE projects
                SET category = CASE
                        WHEN id IN (25, 26) THEN 'kgid'
                        WHEN id IN (27, 28, 29) THEN 'epk'
                        ELSE 'rpo'
                    END,
                    app_type = CASE
                        WHEN id IN (17, 18) THEN 'mobile'
                        WHEN id IN (6, 7, 8, 9, 10, 13, 15, 16, 19, 22, 23, 24, 25, 30) THEN 'desktop'
                        ELSE 'web'
                    END;
            ");

            migrationBuilder.Sql("ALTER TABLE projects MODIFY COLUMN category varchar(16) NOT NULL;");
            migrationBuilder.Sql("ALTER TABLE projects MODIFY COLUMN app_type varchar(16) NOT NULL;");

            migrationBuilder.Sql(
                "ALTER TABLE projects ADD CONSTRAINT CK_projects_category " +
                "CHECK (category IN ('rpo', 'kgid', 'epk'));");

            migrationBuilder.Sql(
                "ALTER TABLE projects ADD CONSTRAINT CK_projects_app_type " +
                "CHECK (app_type IN ('mobile', 'web', 'desktop'));");

            // Обязательные теги: ровно один из группы категории и один из группы типа приложения.
            migrationBuilder.Sql(@"
                INSERT INTO tags (name, slug, group_name) VALUES
                    ('РПО', 'rpo', 'category'),
                    ('КГиД', 'kgid', 'category'),
                    ('ЭпК', 'epk', 'category'),
                    ('Мобильное', 'mobile', 'app_type'),
                    ('Веб', 'web', 'app_type'),
                    ('Десктоп', 'desktop', 'app_type')
                ON DUPLICATE KEY UPDATE
                    name = VALUES(name),
                    group_name = VALUES(group_name);
            ");

            // Проставляем обязательные теги уже существующим проектам.
            migrationBuilder.Sql(@"
                INSERT IGNORE INTO project_tags (project_id, tag_id)
                SELECT p.id, t.id
                FROM projects p
                JOIN tags t ON t.slug IN (p.category, p.app_type);
            ");

            // Новый проект автоматически получает свои обязательные теги.
            migrationBuilder.Sql(@"
                CREATE TRIGGER trg_projects_required_tags_insert
                AFTER INSERT ON projects FOR EACH ROW
                BEGIN
                    INSERT IGNORE INTO project_tags (project_id, tag_id)
                    SELECT NEW.id, t.id
                    FROM tags t
                    WHERE t.slug IN (NEW.category, NEW.app_type);
                END;
            ");

            // При смене категории или типа приложения теги синхронизируются.
            migrationBuilder.Sql(@"
                CREATE TRIGGER trg_projects_required_tags_update
                AFTER UPDATE ON projects FOR EACH ROW
                BEGIN
                    IF NEW.category <> OLD.category OR NEW.app_type <> OLD.app_type THEN
                        DELETE pt
                        FROM project_tags pt
                        JOIN tags t ON t.id = pt.tag_id
                        WHERE pt.project_id = NEW.id
                          AND t.group_name IN ('category', 'app_type')
                          AND t.slug NOT IN (NEW.category, NEW.app_type);

                        INSERT IGNORE INTO project_tags (project_id, tag_id)
                        SELECT NEW.id, t.id
                        FROM tags t
                        WHERE t.slug IN (NEW.category, NEW.app_type);
                    END IF;
                END;
            ");

            // Нельзя вручную добавить второй тег той же обязательной группы.
            migrationBuilder.Sql(@"
                CREATE TRIGGER trg_project_tags_single_required
                BEFORE INSERT ON project_tags FOR EACH ROW
                BEGIN
                    IF (SELECT group_name FROM tags WHERE id = NEW.tag_id) IN ('category', 'app_type')
                       AND EXISTS (
                           SELECT 1
                           FROM project_tags pt
                           JOIN tags t ON t.id = pt.tag_id
                           WHERE pt.project_id = NEW.project_id
                             AND t.group_name = (SELECT group_name FROM tags WHERE id = NEW.tag_id)
                             AND pt.tag_id <> NEW.tag_id)
                    THEN
                        SIGNAL SQLSTATE '45000'
                            SET MESSAGE_TEXT = 'У проекта может быть только один тег этой группы';
                    END IF;
                END;
            ");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("DROP TRIGGER IF EXISTS trg_project_tags_single_required;");
            migrationBuilder.Sql("DROP TRIGGER IF EXISTS trg_projects_required_tags_update;");
            migrationBuilder.Sql("DROP TRIGGER IF EXISTS trg_projects_required_tags_insert;");

            migrationBuilder.Sql(@"
                DELETE pt
                FROM project_tags pt
                JOIN tags t ON t.id = pt.tag_id
                WHERE t.group_name IN ('category', 'app_type');
            ");

            migrationBuilder.Sql("DELETE FROM tags WHERE slug IN ('rpo', 'kgid', 'epk', 'mobile', 'web', 'desktop');");

            migrationBuilder.Sql("ALTER TABLE projects DROP CHECK CK_projects_category;");
            migrationBuilder.Sql("ALTER TABLE projects DROP CHECK CK_projects_app_type;");
            migrationBuilder.Sql("ALTER TABLE projects DROP COLUMN category;");
            migrationBuilder.Sql("ALTER TABLE projects DROP COLUMN app_type;");
            migrationBuilder.Sql("ALTER TABLE tags DROP COLUMN group_name;");
        }
    }
}
