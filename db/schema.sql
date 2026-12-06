CREATE TABLE IF NOT EXISTS `__EFMigrationsHistory` (
    `MigrationId` varchar(150) CHARACTER SET utf8mb4 NOT NULL,
    `ProductVersion` varchar(32) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK___EFMigrationsHistory` PRIMARY KEY (`MigrationId`)
) CHARACTER SET=utf8mb4;

START TRANSACTION;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    ALTER DATABASE CHARACTER SET utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `tags` (
        `id` int NOT NULL AUTO_INCREMENT,
        `name` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `slug` varchar(60) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_tags` PRIMARY KEY (`id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `users` (
        `id` int NOT NULL AUTO_INCREMENT,
        `login` varchar(32) CHARACTER SET utf8mb4 NOT NULL,
        `password_hash` varchar(100) CHARACTER SET utf8mb4 NOT NULL,
        `name` varchar(60) CHARACTER SET utf8mb4 NOT NULL,
        `first_name` varchar(60) CHARACTER SET utf8mb4 NULL,
        `middle_name` varchar(60) CHARACTER SET utf8mb4 NULL,
        `surname` varchar(60) CHARACTER SET utf8mb4 NULL,
        `role` varchar(16) CHARACTER SET utf8mb4 NOT NULL,
        `avatar_url` varchar(500) CHARACTER SET utf8mb4 NULL,
        `bio` varchar(500) CHARACTER SET utf8mb4 NULL,
        `created_at` datetime(6) NOT NULL,
        `is_blocked` tinyint(1) NOT NULL,
        `must_change_password` tinyint(1) NOT NULL DEFAULT FALSE,
        CONSTRAINT `PK_users` PRIMARY KEY (`id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `projects` (
        `id` int NOT NULL AUTO_INCREMENT,
        `title` varchar(80) CHARACTER SET utf8mb4 NOT NULL,
        `slug` varchar(120) CHARACTER SET utf8mb4 NOT NULL,
        `short_description` varchar(160) CHARACTER SET utf8mb4 NOT NULL,
        `full_description` longtext CHARACTER SET utf8mb4 NOT NULL,
        `cover_image` longblob NULL,
        `author_id` int NOT NULL,
        `is_verified` tinyint(1) NOT NULL,
        `is_deleted` tinyint(1) NOT NULL,
        `rating` double NOT NULL,
        `reviews_count` int NOT NULL,
        `created_at` datetime(6) NOT NULL,
        `updated_at` datetime(6) NOT NULL,
        CONSTRAINT `PK_projects` PRIMARY KEY (`id`),
        CONSTRAINT `FK_projects_users_author_id` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `comments` (
        `id` int NOT NULL AUTO_INCREMENT,
        `project_id` int NOT NULL,
        `author_id` int NOT NULL,
        `text` varchar(10000) CHARACTER SET utf8mb4 NOT NULL,
        `is_hidden` tinyint(1) NOT NULL,
        `created_at` datetime(6) NOT NULL,
        CONSTRAINT `PK_comments` PRIMARY KEY (`id`),
        CONSTRAINT `FK_comments_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
        CONSTRAINT `FK_comments_users_author_id` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `project_links` (
        `id` int NOT NULL AUTO_INCREMENT,
        `project_id` int NOT NULL,
        `title` varchar(60) CHARACTER SET utf8mb4 NOT NULL,
        `url` varchar(500) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_project_links` PRIMARY KEY (`id`),
        CONSTRAINT `FK_project_links_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `project_tags` (
        `project_id` int NOT NULL,
        `tag_id` int NOT NULL,
        CONSTRAINT `PK_project_tags` PRIMARY KEY (`project_id`, `tag_id`),
        CONSTRAINT `FK_project_tags_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
        CONSTRAINT `FK_project_tags_tags_tag_id` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE TABLE `reviews` (
        `id` int NOT NULL AUTO_INCREMENT,
        `project_id` int NOT NULL,
        `author_id` int NOT NULL,
        `task_and_relevance_score` int NOT NULL,
        `technical_implementation_score` int NOT NULL,
        `interface_and_usability_score` int NOT NULL,
        `performance_and_demo_score` int NOT NULL,
        `documentation_and_presentation_score` int NOT NULL,
        `text` varchar(4000) CHARACTER SET utf8mb4 NOT NULL,
        `is_hidden` tinyint(1) NOT NULL,
        `created_at` datetime(6) NOT NULL,
        `updated_at` datetime(6) NOT NULL,
        CONSTRAINT `PK_reviews` PRIMARY KEY (`id`),
        CONSTRAINT `CK_reviews_scores` CHECK (task_and_relevance_score BETWEEN 1 AND 5 AND technical_implementation_score BETWEEN 1 AND 5 AND interface_and_usability_score BETWEEN 1 AND 5 AND performance_and_demo_score BETWEEN 1 AND 5 AND documentation_and_presentation_score BETWEEN 1 AND 5),
        CONSTRAINT `FK_reviews_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
        CONSTRAINT `FK_reviews_users_author_id` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_comments_author_id` ON `comments` (`author_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_comments_project_id_created_at` ON `comments` (`project_id`, `created_at`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_project_links_project_id` ON `project_links` (`project_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_project_tags_tag_id` ON `project_tags` (`tag_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_projects_author_id` ON `projects` (`author_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE UNIQUE INDEX `IX_projects_slug` ON `projects` (`slug`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE INDEX `IX_reviews_author_id` ON `reviews` (`author_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE UNIQUE INDEX `IX_reviews_project_id_author_id` ON `reviews` (`project_id`, `author_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE UNIQUE INDEX `IX_tags_name` ON `tags` (`name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE UNIQUE INDEX `IX_tags_slug` ON `tags` (`slug`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    CREATE UNIQUE INDEX `IX_users_login` ON `users` (`login`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261129104227_InitialCreate') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20261129104227_InitialCreate', '8.0.13');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;

START TRANSACTION;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203074604_AddFavorites') THEN

    CREATE TABLE `favorites` (
        `user_id` int NOT NULL,
        `project_id` int NOT NULL,
        `created_at` datetime(6) NOT NULL,
        CONSTRAINT `PK_favorites` PRIMARY KEY (`user_id`, `project_id`),
        CONSTRAINT `FK_favorites_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
        CONSTRAINT `FK_favorites_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203074604_AddFavorites') THEN

    CREATE INDEX `IX_favorites_project_id` ON `favorites` (`project_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203074604_AddFavorites') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20261203074604_AddFavorites', '8.0.13');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;

START TRANSACTION;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203080630_AddBookmarks') THEN

    CREATE TABLE `bookmarks` (
        `user_id` int NOT NULL,
        `project_id` int NOT NULL,
        `created_at` datetime(6) NOT NULL,
        CONSTRAINT `PK_bookmarks` PRIMARY KEY (`user_id`, `project_id`),
        CONSTRAINT `FK_bookmarks_projects_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
        CONSTRAINT `FK_bookmarks_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203080630_AddBookmarks') THEN

    CREATE INDEX `IX_bookmarks_project_id` ON `bookmarks` (`project_id`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203080630_AddBookmarks') THEN

    DO 0; -- Триггер создаётся в конце файла, вне хранимой процедуры.

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203080630_AddBookmarks') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20261203080630_AddBookmarks', '8.0.13');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;

START TRANSACTION;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE tags ADD COLUMN group_name varchar(16) NOT NULL DEFAULT 'general';

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects ADD COLUMN category varchar(16) NULL;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects ADD COLUMN app_type varchar(16) NULL;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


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
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects MODIFY COLUMN category varchar(16) NOT NULL;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects MODIFY COLUMN app_type varchar(16) NULL;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects ADD CONSTRAINT CK_projects_category CHECK (category IN ('rpo', 'kgid', 'epk'));

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    ALTER TABLE projects ADD CONSTRAINT CK_projects_app_type CHECK (app_type IN ('mobile', 'web', 'desktop'));

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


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
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


                    INSERT IGNORE INTO project_tags (project_id, tag_id)
                    SELECT p.id, t.id
                    FROM projects p
                    JOIN tags t ON t.slug IN (p.category, p.app_type);
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


    DO 0; -- Триггер создаётся в конце файла, вне хранимой процедуры.
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


    DO 0; -- Триггер создаётся в конце файла, вне хранимой процедуры.
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN


    DO 0; -- Триггер создаётся в конце файла, вне хранимой процедуры.
                

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261203094242_AddProjectRequiredTags') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20261203094242_AddProjectRequiredTags', '8.0.13');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;
-- ---------------------------------------------------------------------------
-- Триггеры. MySQL не разрешает CREATE TRIGGER внутри хранимой процедуры,
-- поэтому они вынесены в конец файла. Определения соответствуют миграциям.
-- ---------------------------------------------------------------------------

<<<<<<< Updated upstream
START TRANSACTION;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261205094049_OptionalProjectAppType') THEN

    ALTER TABLE `projects` DROP CONSTRAINT `CK_projects_app_type`;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261205094049_OptionalProjectAppType') THEN

    ALTER TABLE `projects` ADD CONSTRAINT `CK_projects_app_type` CHECK (app_type IN ('', 'mobile', 'web', 'desktop'));

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20261205094049_OptionalProjectAppType') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20261205094049_OptionalProjectAppType', '8.0.13');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;

-- ---------------------------------------------------------------------------
-- Триггеры. MySQL не разрешает CREATE TRIGGER внутри хранимой процедуры,
-- поэтому они вынесены в конец файла. Определения соответствуют миграциям.
-- ---------------------------------------------------------------------------

=======
>>>>>>> Stashed changes
DROP TRIGGER IF EXISTS `trg_bookmarks_limit_before_insert`;
DELIMITER //
CREATE TRIGGER `trg_bookmarks_limit_before_insert`
BEFORE INSERT ON `bookmarks` FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM `bookmarks` WHERE `user_id` = NEW.`user_id`) >= 8 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Нельзя добавить больше 8 закладок';
    END IF;
END//
DELIMITER ;

DROP TRIGGER IF EXISTS `trg_projects_required_tags_insert`;
DELIMITER //
CREATE TRIGGER `trg_projects_required_tags_insert`
AFTER INSERT ON `projects` FOR EACH ROW
BEGIN
    INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`)
    SELECT NEW.`id`, t.`id`
    FROM `tags` t
    WHERE t.`slug` = NEW.`category`;

    IF NEW.`app_type` IS NOT NULL THEN
        INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`)
        SELECT NEW.`id`, t.`id`
        FROM `tags` t
        WHERE t.`slug` = NEW.`app_type`;
    END IF;
END//
DELIMITER ;

DROP TRIGGER IF EXISTS `trg_projects_required_tags_update`;
DELIMITER //
CREATE TRIGGER `trg_projects_required_tags_update`
AFTER UPDATE ON `projects` FOR EACH ROW
BEGIN
    IF NOT (NEW.`category` <=> OLD.`category`) OR NOT (NEW.`app_type` <=> OLD.`app_type`) THEN
        DELETE pt
        FROM `project_tags` pt
        JOIN `tags` t ON t.`id` = pt.`tag_id`
        WHERE pt.`project_id` = NEW.`id`
          AND t.`group_name` IN ('category', 'app_type')
          AND NOT (t.`slug` <=> NEW.`category`)
          AND NOT (t.`slug` <=> NEW.`app_type`);

        INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`)
        SELECT NEW.`id`, t.`id`
        FROM `tags` t
        WHERE t.`slug` = NEW.`category`;

        IF NEW.`app_type` IS NOT NULL THEN
            INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`)
            SELECT NEW.`id`, t.`id`
            FROM `tags` t
            WHERE t.`slug` = NEW.`app_type`;
        END IF;
    END IF;
END//
DELIMITER ;

DROP TRIGGER IF EXISTS `trg_project_tags_single_required`;
DELIMITER //
CREATE TRIGGER `trg_project_tags_single_required`
BEFORE INSERT ON `project_tags` FOR EACH ROW
BEGIN
    IF (SELECT group_name FROM `tags` WHERE `id` = NEW.`tag_id`) IN ('category', 'app_type')
       AND EXISTS (
           SELECT 1
           FROM `project_tags` pt
           JOIN `tags` t ON t.`id` = pt.`tag_id`
           WHERE pt.`project_id` = NEW.`project_id`
             AND t.`group_name` = (SELECT group_name FROM `tags` WHERE `id` = NEW.`tag_id`)
             AND pt.`tag_id` <> NEW.`tag_id`)
    THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'У проекта может быть только один тег этой группы';
    END IF;
END//
<<<<<<< Updated upstream
DELIMITER ;
=======
DELIMITER ;
>>>>>>> Stashed changes
