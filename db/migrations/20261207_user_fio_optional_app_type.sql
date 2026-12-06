-- StudHub: ФИО пользователей в отдельных колонках и необязательный тип приложения.
--
-- Скрипт идемпотентен: его можно применять повторно к уже обновлённой базе.
-- Запуск:
--   Get-Content db/migrations/20261207_user_fio_optional_app_type.sql |
--       docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
--
-- Колонка users.name сохраняется как отображаемое имя для обратной совместимости.

SET NAMES utf8mb4;

SET @db := DATABASE();

-- 1. Имя, отчество и фамилия — три отдельные колонки.
SET @has_first_name := (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'users' AND COLUMN_NAME = 'first_name');
SET @sql := IF(@has_first_name = 0,
    'ALTER TABLE `users` ADD COLUMN `first_name` varchar(60) NULL AFTER `password_hash`',
    'DO 0');
PREPARE studhub_stmt FROM @sql;
EXECUTE studhub_stmt;
DEALLOCATE PREPARE studhub_stmt;

SET @has_middle_name := (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'users' AND COLUMN_NAME = 'middle_name');
SET @sql := IF(@has_middle_name = 0,
    'ALTER TABLE `users` ADD COLUMN `middle_name` varchar(60) NULL AFTER `first_name`',
    'DO 0');
PREPARE studhub_stmt FROM @sql;
EXECUTE studhub_stmt;
DEALLOCATE PREPARE studhub_stmt;

SET @has_surname := (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'users' AND COLUMN_NAME = 'surname');
SET @sql := IF(@has_surname = 0,
    'ALTER TABLE `users` ADD COLUMN `surname` varchar(60) NULL AFTER `middle_name`',
    'DO 0');
PREPARE studhub_stmt FROM @sql;
EXECUTE studhub_stmt;
DEALLOCATE PREPARE studhub_stmt;

-- 2. Если old-колонки name нет, возвращаем её для совместимости приложения.
SET @has_name := (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'users' AND COLUMN_NAME = 'name');
SET @sql := IF(@has_name = 0,
    'ALTER TABLE `users` ADD COLUMN `name` varchar(60) NOT NULL DEFAULT '''' AFTER `password_hash`',
    'DO 0');
PREPARE studhub_stmt FROM @sql;
EXECUTE studhub_stmt;
DEALLOCATE PREPARE studhub_stmt;

-- 3. Заполняем отображаемое имя, если его не было.
UPDATE `users`
SET `name` = COALESCE(NULLIF(TRIM(CONCAT_WS(' ', `first_name`, `middle_name`, `surname`)), ''), `login`)
WHERE `name` = '';

-- 4. Разбираем старое единое имя на имя и фамилию (отчество при наличии слов).
UPDATE `users`
SET `first_name` = CASE
        WHEN `first_name` IS NULL OR `first_name` = ''
            THEN SUBSTRING_INDEX(TRIM(`name`), ' ', 1)
        ELSE `first_name`
    END,
    `surname` = CASE
        WHEN (`surname` IS NULL OR `surname` = '') AND LOCATE(' ', TRIM(`name`)) > 0
            THEN SUBSTRING_INDEX(TRIM(`name`), ' ', -1)
        ELSE `surname`
    END
WHERE `name` IS NOT NULL AND TRIM(`name`) <> '';

-- 5. Явные значения для демо-пользователей.
UPDATE `users`
SET `first_name` = NULL, `middle_name` = NULL, `surname` = NULL
WHERE `login` = 'admin';

UPDATE `users`
SET `first_name` = 'Иван', `middle_name` = 'Сергеевич', `surname` = 'Петров'
WHERE `login` = 'ivan_petrov';

UPDATE `users`
SET `first_name` = 'Мария', `middle_name` = 'Андреевна', `surname` = 'Смирнова'
WHERE `login` = 'maria_s';

UPDATE `users`
SET `first_name` = 'Алексей', `middle_name` = 'Викторович', `surname` = 'Кузнецов'
WHERE `login` = 'student1';

-- 6. Синхронизируем отображаемое имя с заполненным ФИО.
UPDATE `users`
SET `name` = TRIM(CONCAT_WS(' ', `first_name`, `middle_name`, `surname`))
WHERE `first_name` IS NOT NULL AND `first_name` <> '';

UPDATE `users`
SET `name` = 'Администратор'
WHERE `login` = 'admin' AND (`name` IS NULL OR `name` = '' OR `name` = 'admin');

-- 7. Тип приложения (теги «Веб», «Мобильное», «Десктоп») больше не обязателен.
ALTER TABLE `projects` MODIFY COLUMN `app_type` varchar(16) NULL;

-- 8. Триггеры: тег app_type ставится только при заполненном типе.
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
    IF NEW.`category` <> OLD.`category` OR NOT (NEW.`app_type` <=> OLD.`app_type`) THEN
        DELETE pt
        FROM `project_tags` pt
        JOIN `tags` t ON t.`id` = pt.`tag_id`
        WHERE pt.`project_id` = NEW.`id`
          AND t.`group_name` IN ('category', 'app_type')
          AND t.`slug` <> NEW.`category`
          AND (NEW.`app_type` IS NULL OR t.`slug` <> NEW.`app_type`);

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