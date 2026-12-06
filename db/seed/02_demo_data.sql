-- Демо-данные витрины StudHub: пользователи, теги, проекты, отзывы и комментарии.
-- Выполнять ПОСЛЕ db/seed/01_admin.sql: проекты и отзывы ссылаются на admin (id = 1).
--
-- Скрипт идемпотентен: повторный запуск обновляет строки по id.
-- Запуск:
--   Get-Content db/seed/02_demo_data.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
--
-- Пароль демо-пользователей: password (BCrypt-хеш-заглушка).

SET NAMES utf8mb4;

START TRANSACTION;

-- Пользователи-авторы (админ создаётся в 01_admin.sql)
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `first_name`, `middle_name`, `surname`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (2,'ivan_petrov','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Иван Петров','Иван','Сергеевич','Петров','Teacher',NULL,'Преподаватель Python','2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
    `first_name` = VALUES(`first_name`),
    `middle_name` = VALUES(`middle_name`),
    `surname` = VALUES(`surname`),
    `role` = VALUES(`role`),
    `avatar_url` = VALUES(`avatar_url`),
    `bio` = VALUES(`bio`),
    `created_at` = VALUES(`created_at`),
    `is_blocked` = VALUES(`is_blocked`),
    `must_change_password` = VALUES(`must_change_password`);
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `first_name`, `middle_name`, `surname`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (3,'maria_s','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Мария Смирнова','Мария','Андреевна','Смирнова','Teacher',NULL,'Дизайнер и преподаватель','2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
    `first_name` = VALUES(`first_name`),
    `middle_name` = VALUES(`middle_name`),
    `surname` = VALUES(`surname`),
    `role` = VALUES(`role`),
    `avatar_url` = VALUES(`avatar_url`),
    `bio` = VALUES(`bio`),
    `created_at` = VALUES(`created_at`),
    `is_blocked` = VALUES(`is_blocked`),
    `must_change_password` = VALUES(`must_change_password`);
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `first_name`, `middle_name`, `surname`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (4,'student1','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Алексей Кузнецов','Алексей','Викторович','Кузнецов','Student',NULL,NULL,'2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
    `first_name` = VALUES(`first_name`),
    `middle_name` = VALUES(`middle_name`),
    `surname` = VALUES(`surname`),
    `role` = VALUES(`role`),
    `avatar_url` = VALUES(`avatar_url`),
    `bio` = VALUES(`bio`),
    `created_at` = VALUES(`created_at`),
    `is_blocked` = VALUES(`is_blocked`),
    `must_change_password` = VALUES(`must_change_password`);

-- Теги
INSERT INTO `tags` (`name`, `slug`) VALUES ('Python','python')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('JavaScript','javascript')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('TypeScript','typescript')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('React','react')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Node.js','nodejs')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('HTML/CSS','html-css')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Git','git')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Docker','docker')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Linux','linux')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Базы данных','databases')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('SQL','sql')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('API','api')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Машинное обучение','machine-learning')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Data Science','data-science')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Java','java')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('C#','csharp')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Unity','unity')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Android','android')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('iOS','ios')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Сети','networking')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Кибербезопасность','security')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Дизайн','design')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Figma','figma')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Продукт','product')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Управление проектами','management')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Английский','english')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);
INSERT INTO `tags` (`name`, `slug`) VALUES ('Алгоритмы','algorithms')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`);

-- Теги категории и типа приложения (тип приложения необязателен)
INSERT INTO `tags` (`name`, `slug`, `group_name`) VALUES
    ('РПО', 'rpo', 'category'),
    ('КГиД', 'kgid', 'category'),
    ('ЭпК', 'epk', 'category'),
    ('Мобильное', 'mobile', 'app_type'),
    ('Веб', 'web', 'app_type'),
    ('Десктоп', 'desktop', 'app_type')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `group_name` = VALUES(`group_name`);

-- Проекты
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (1,'HTML и CSS с нуля','html-css-basics','Создайте первую страницу и сверстайте её по макету.','Основы HTML-тегов, CSS-селекторов, блочной модели и Flexbox. Практика на реальном макете лендинга.',NULL,3,1,0,4.2,2,'2026-10-12 18:46:33.000000','2026-11-26 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (2,'Адаптивная верстка','responsive-layout','Научитесь верстать сайты под любые экраны.','Media-запросы, мобильный-first подход, Grid, контейнерные запросы и типичные ошибки адаптива.',NULL,3,1,0,4,2,'2026-10-14 18:46:33.000000','2026-11-27 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (3,'React для начинающих','react-for-beginners','Компоненты, хуки и состояние приложения.','JSX, props, state, useEffect, работа с формами и маршрутизация. В финале — SPA-приложение.',NULL,2,1,0,3.8,2,'2026-10-16 18:46:33.000000','2026-11-28 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (4,'Node.js и Express','nodejs-express','Создайте REST API на JavaScript.','Event loop, модули, middleware, роутинг, работа с БД и обработка ошибок в Express.',NULL,2,1,0,4.2,2,'2026-10-18 18:46:33.000000','2026-11-25 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (5,'TypeScript на практике','typescript-in-practice','Типизация, которая реально помогает.','Типы, интерфейсы, дженерики, утилитарные типы и постепенный переход с JavaScript. Курс на модерации.',NULL,2,0,0,4,2,'2026-10-20 18:46:33.000000','2026-10-20 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (6,'Git и GitHub','git-github','Ветки, коммиты и командная работа.','Основы Git, merge и rebase, разрешение конфликтов, pull request и code review.',NULL,1,1,0,3.8,2,'2026-10-22 18:46:33.000000','2026-11-29 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (7,'Docker для разработчиков','docker-for-developers','Контейнеры без боли.','Образы, контейнеры, Dockerfile, volumes, docker compose и деплой приложения.',NULL,2,1,0,4.2,2,'2026-10-24 18:46:33.000000','2026-11-24 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (8,'Python для анализа данных','python-data-analysis','От таблиц Excel к настоящему анализу.','Загрузка данных, очистка, агрегация, визуализация и первые выводы на реальных датасетах. Курс снят с публикации.',NULL,2,1,1,0,0,'2026-10-26 18:46:33.000000','2026-11-19 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (9,'Pandas и NumPy','pandas-numpy','Главные библиотеки для работы с данными.','Series и DataFrame, индексация, группировки, join и векторизованные вычисления.',NULL,2,1,0,3.8,2,'2026-10-28 18:46:33.000000','2026-11-28 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (10,'Машинное обучение с нуля','machine-learning-basics','Регрессия, классификация и кластеризация.','Подготовка признаков, обучение моделей, метрики качества и переобучение. Практика на sklearn.',NULL,2,1,0,4.2,2,'2026-10-30 18:46:33.000000','2026-11-30 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (11,'Django: веб-разработка','django-web-development','Полноценный сайт на Python.','Модели, ORM, представления, шаблоны, админка, формы и аутентификация.',NULL,3,1,0,4,2,'2026-11-01 18:46:33.000000','2026-11-26 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (12,'FastAPI: API за час','fastapi-quickstart','Быстрый современный API на Python.','Pydantic-схемы, зависимости, асинхронность, документация и тестирование. Курс на модерации.',NULL,2,0,0,3.8,2,'2026-11-03 18:46:33.000000','2026-11-03 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (13,'Java с нуля','java-basics','Синтаксис и ООП на практике.','Переменные, классы, наследование, коллекции, исключения и первые консольные приложения.',NULL,3,1,0,4.2,2,'2026-11-05 18:46:33.000000','2026-11-27 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (14,'Spring Boot','spring-boot','Бэкенд на Java для реальных проектов.','REST-контроллеры, JPA, валидация, безопасность и конфигурация приложения.',NULL,2,1,0,4,2,'2026-11-07 18:46:33.000000','2026-11-29 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (15,'C# и .NET','csharp-dotnet','Разработка приложений на платформе .NET.','Типы, LINQ, async/await, ASP.NET Core и работа с базами данных.',NULL,3,1,0,3.8,2,'2026-11-09 18:46:33.000000','2026-11-25 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (16,'Unity: игры с нуля','unity-game-dev','Создайте свою первую игру.','Сцены, префабы, физика, скрипты на C# и публикация проекта.',NULL,1,1,0,4.2,2,'2026-11-11 18:46:33.000000','2026-11-28 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (17,'Android на Kotlin','android-kotlin','Мобильная разработка под Android.','Activity, Compose, навигация, работа с сетью и локальным хранилищем. Курс на модерации.',NULL,2,0,0,4,2,'2026-11-13 18:46:33.000000','2026-11-13 18:46:33.000000','rpo','mobile')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (18,'iOS на Swift','ios-swift','Приложения для iPhone и iPad.','SwiftUI, навигация, работа с API, хранение данных и публикация в App Store.',NULL,3,1,0,3.8,2,'2026-11-15 18:46:33.000000','2026-11-26 18:46:33.000000','rpo','mobile')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (19,'PostgreSQL: продвинутый SQL','postgresql-advanced','Индексы, планы и оптимизация запросов.','EXPLAIN, индексы, оконные функции, CTE, транзакции и уровни изоляции.',NULL,2,1,0,4.2,2,'2026-11-17 18:46:33.000000','2026-11-30 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (20,'MongoDB','mongodb-basics','Документная база данных на практике.','Коллекции, документы, запросы, агрегации и моделирование данных.',NULL,3,1,0,4,2,'2026-11-18 18:46:33.000000','2026-11-27 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (21,'Redis','redis-caching','Кэширование и быстрые структуры данных.','Строки, списки, хеши, TTL, pub/sub и кэширование запросов.',NULL,2,1,0,3.8,2,'2026-11-19 18:46:33.000000','2026-11-29 18:46:33.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (22,'Linux для начинающих','linux-basics','Терминал, файлы и процессы.','Команды, права доступа, пакеты, процессы, systemd и основы администрирования.',NULL,1,1,0,4.2,2,'2026-11-20 18:46:33.000000','2026-11-30 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (23,'Сети и TCP/IP','networking-tcp-ip','Как данные путешествуют по сети.','Модель OSI, IP-адресация, DNS, TCP/UDP, маршрутизация и диагностика.',NULL,2,1,0,4,2,'2026-11-21 18:46:33.000000','2026-11-28 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (24,'Кибербезопасность','cybersecurity-basics','Базовые принципы защиты систем.','Уязвимости, аутентификация, шифрование, OWASP Top 10 и безопасная разработка. Курс на модерации.',NULL,3,0,0,3.8,2,'2026-11-22 18:46:33.000000','2026-11-22 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (25,'Figma: продвинутый уровень','figma-advanced','Компоненты, варианты и автолейаут.','Дизайн-система, переменные, интерактивные прототипы и передача макетов в разработку.',NULL,3,1,0,4.2,2,'2026-11-23 18:46:33.000000','2026-11-29 18:46:33.000000','kgid','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (26,'UX/UI дизайн','ux-ui-design','От исследования до готового интерфейса.','Пользовательские сценарии, wireframes, визуальный стиль и тестирование гипотез. Курс снят с публикации.',NULL,3,1,1,0,0,'2026-11-24 18:46:33.000000','2026-11-25 18:46:33.000000','kgid','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (27,'Продуктовая аналитика','product-analytics','Метрики, воронки и A/B-тесты.','Выбор метрик, дашборды, когортный анализ и корректная интерпретация экспериментов.',NULL,1,1,0,3.8,2,'2026-11-25 18:46:33.000000','2026-11-30 18:46:33.000000','epk','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (28,'Управление проектами','project-management','От идеи до релиза в срок.','Scrum, Kanban, планирование, риски и коммуникация с командой.',NULL,1,1,0,4.2,2,'2026-11-26 18:46:33.000000','2026-11-29 18:46:33.000000','epk','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (29,'Технический английский','tech-english','Английский для разработчиков.','Документация, code review, письменная коммуникация и разговорные конструкции. Курс на модерации.',NULL,3,0,0,4,2,'2026-11-27 18:46:33.000000','2026-11-27 18:46:33.000000','epk','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (30,'Алгоритмы и структуры данных','algorithms-data-structures','Подготовка к собеседованиям.','Сложность O(n), массивы, связные списки, деревья, графы и динамическое программирование.',NULL,2,1,0,3.8,2,'2026-11-28 18:46:33.000000','2026-11-30 18:46:33.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);

-- Связи проектов и тегов
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 8, id FROM `tags` WHERE `slug` = 'python';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 9, id FROM `tags` WHERE `slug` = 'python';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 10, id FROM `tags` WHERE `slug` = 'python';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 11, id FROM `tags` WHERE `slug` = 'python';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 12, id FROM `tags` WHERE `slug` = 'python';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 3, id FROM `tags` WHERE `slug` = 'javascript';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 4, id FROM `tags` WHERE `slug` = 'javascript';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 5, id FROM `tags` WHERE `slug` = 'javascript';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 5, id FROM `tags` WHERE `slug` = 'typescript';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 3, id FROM `tags` WHERE `slug` = 'react';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 4, id FROM `tags` WHERE `slug` = 'nodejs';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 1, id FROM `tags` WHERE `slug` = 'html-css';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 2, id FROM `tags` WHERE `slug` = 'html-css';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 6, id FROM `tags` WHERE `slug` = 'git';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 7, id FROM `tags` WHERE `slug` = 'docker';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 7, id FROM `tags` WHERE `slug` = 'linux';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 22, id FROM `tags` WHERE `slug` = 'linux';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 11, id FROM `tags` WHERE `slug` = 'databases';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 19, id FROM `tags` WHERE `slug` = 'databases';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 20, id FROM `tags` WHERE `slug` = 'databases';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 21, id FROM `tags` WHERE `slug` = 'databases';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 19, id FROM `tags` WHERE `slug` = 'sql';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 12, id FROM `tags` WHERE `slug` = 'api';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 14, id FROM `tags` WHERE `slug` = 'api';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 10, id FROM `tags` WHERE `slug` = 'machine-learning';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 8, id FROM `tags` WHERE `slug` = 'data-science';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 9, id FROM `tags` WHERE `slug` = 'data-science';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 27, id FROM `tags` WHERE `slug` = 'data-science';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 13, id FROM `tags` WHERE `slug` = 'java';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 14, id FROM `tags` WHERE `slug` = 'java';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 15, id FROM `tags` WHERE `slug` = 'csharp';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 16, id FROM `tags` WHERE `slug` = 'csharp';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 16, id FROM `tags` WHERE `slug` = 'unity';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 17, id FROM `tags` WHERE `slug` = 'android';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 18, id FROM `tags` WHERE `slug` = 'ios';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 23, id FROM `tags` WHERE `slug` = 'networking';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 24, id FROM `tags` WHERE `slug` = 'security';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 1, id FROM `tags` WHERE `slug` = 'design';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 25, id FROM `tags` WHERE `slug` = 'design';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 26, id FROM `tags` WHERE `slug` = 'design';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 25, id FROM `tags` WHERE `slug` = 'figma';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 27, id FROM `tags` WHERE `slug` = 'product';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 28, id FROM `tags` WHERE `slug` = 'management';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 29, id FROM `tags` WHERE `slug` = 'english';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 30, id FROM `tags` WHERE `slug` = 'algorithms';

-- Отзывы
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (1,1,2,4,5,3,4,5,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-29 13:00:00.000000','2026-11-29 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (2,1,4,4,5,3,4,5,'Полезный курс, но местами не хватает глубины.',0,'2026-11-29 16:00:00.000000','2026-11-29 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (3,2,4,5,3,4,5,3,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-29 20:00:00.000000','2026-11-29 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (4,2,1,5,3,4,5,3,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-29 23:00:00.000000','2026-11-30 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (5,3,1,3,4,5,3,4,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-11-30 03:00:00.000000','2026-11-30 05:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (6,3,3,3,4,5,3,4,'Материал актуальный, примеры современные.',0,'2026-11-30 06:00:00.000000','2026-11-30 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (7,4,3,4,5,3,4,5,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-11-30 10:00:00.000000','2026-11-30 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (8,4,4,4,5,3,4,5,'Много практики, задания действительно помогают закрепить тему.',0,'2026-11-30 13:00:00.000000','2026-11-30 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (9,5,4,5,3,4,5,3,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-30 17:00:00.000000','2026-11-30 19:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (10,5,1,5,3,4,5,3,'Полезный курс, но местами не хватает глубины.',0,'2026-11-30 20:00:00.000000','2026-11-30 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (11,6,2,3,4,5,3,4,'Практические задания интересные, хотя проверка занимает время.',0,'2026-12-01 00:00:00.000000','2026-12-01 02:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (12,6,3,3,4,5,3,4,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-12-01 03:00:00.000000','2026-12-01 05:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (13,7,3,4,5,3,4,5,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-12-01 07:00:00.000000','2026-12-01 09:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (14,7,4,4,5,3,4,5,'Материал актуальный, примеры современные.',0,'2026-12-01 10:00:00.000000','2026-12-01 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (15,9,1,3,4,5,3,4,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-29 09:00:00.000000','2026-11-29 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (16,9,3,3,4,5,3,4,'Полезный курс, но местами не хватает глубины.',0,'2026-11-29 12:00:00.000000','2026-11-29 14:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (17,10,3,4,5,3,4,5,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-29 16:00:00.000000','2026-11-29 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (18,10,4,4,5,3,4,5,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-29 19:00:00.000000','2026-11-29 21:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (19,11,4,5,3,4,5,3,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-11-29 23:00:00.000000','2026-11-30 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (20,11,1,5,3,4,5,3,'Материал актуальный, примеры современные.',0,'2026-11-30 02:00:00.000000','2026-11-30 04:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (21,12,1,3,4,5,3,4,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-11-30 06:00:00.000000','2026-11-30 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (22,12,3,3,4,5,3,4,'Много практики, задания действительно помогают закрепить тему.',0,'2026-11-30 09:00:00.000000','2026-11-30 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (23,13,2,4,5,3,4,5,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-30 13:00:00.000000','2026-11-30 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (24,13,4,4,5,3,4,5,'Полезный курс, но местами не хватает глубины.',0,'2026-11-30 16:00:00.000000','2026-11-30 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (25,14,4,5,3,4,5,3,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-30 20:00:00.000000','2026-11-30 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (26,14,1,5,3,4,5,3,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-30 23:00:00.000000','2026-12-01 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (27,15,1,3,4,5,3,4,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-12-01 03:00:00.000000','2026-12-01 05:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (28,15,2,3,4,5,3,4,'Материал актуальный, примеры современные.',0,'2026-12-01 06:00:00.000000','2026-12-01 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (29,16,3,4,5,3,4,5,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-12-01 10:00:00.000000','2026-12-01 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (30,16,4,4,5,3,4,5,'Много практики, задания действительно помогают закрепить тему.',0,'2026-12-01 13:00:00.000000','2026-12-01 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (31,17,4,5,3,4,5,3,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-12-01 17:00:00.000000','2026-12-01 19:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (32,17,1,5,3,4,5,3,'Полезный курс, но местами не хватает глубины.',0,'2026-11-29 08:00:00.000000','2026-11-29 10:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (33,18,1,3,4,5,3,4,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-29 12:00:00.000000','2026-11-29 14:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (34,18,2,3,4,5,3,4,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-29 15:00:00.000000','2026-11-29 17:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (35,19,3,4,5,3,4,5,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-11-29 19:00:00.000000','2026-11-29 21:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (36,19,4,4,5,3,4,5,'Материал актуальный, примеры современные.',0,'2026-11-29 22:00:00.000000','2026-11-30 00:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (37,20,4,5,3,4,5,3,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-11-30 02:00:00.000000','2026-11-30 04:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (38,20,1,5,3,4,5,3,'Много практики, задания действительно помогают закрепить тему.',0,'2026-11-30 05:00:00.000000','2026-11-30 07:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (39,21,1,3,4,5,3,4,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-30 09:00:00.000000','2026-11-30 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (40,21,3,3,4,5,3,4,'Полезный курс, но местами не хватает глубины.',0,'2026-11-30 12:00:00.000000','2026-11-30 14:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (41,22,3,4,5,3,4,5,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-30 16:00:00.000000','2026-11-30 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (42,22,4,4,5,3,4,5,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-30 19:00:00.000000','2026-11-30 21:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (43,23,4,5,3,4,5,3,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-11-30 23:00:00.000000','2026-12-01 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (44,23,1,5,3,4,5,3,'Материал актуальный, примеры современные.',0,'2026-12-01 02:00:00.000000','2026-12-01 04:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (45,24,1,3,4,5,3,4,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-12-01 06:00:00.000000','2026-12-01 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (46,24,2,3,4,5,3,4,'Много практики, задания действительно помогают закрепить тему.',0,'2026-12-01 09:00:00.000000','2026-12-01 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (47,25,2,4,5,3,4,5,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-12-01 13:00:00.000000','2026-12-01 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (48,25,4,4,5,3,4,5,'Полезный курс, но местами не хватает глубины.',0,'2026-12-01 16:00:00.000000','2026-12-01 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (49,27,2,3,4,5,3,4,'Понравились разборы реальных кейсов и обратная связь.',0,'2026-11-29 15:00:00.000000','2026-11-29 17:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (50,27,3,3,4,5,3,4,'Материал актуальный, примеры современные.',0,'2026-11-29 18:00:00.000000','2026-11-29 20:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (51,28,3,4,5,3,4,5,'Курс отлично структурирован, материал подаётся последовательно.',0,'2026-11-29 22:00:00.000000','2026-11-30 00:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (52,28,4,4,5,3,4,5,'Много практики, задания действительно помогают закрепить тему.',0,'2026-11-30 01:00:00.000000','2026-11-30 03:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (53,29,4,5,3,4,5,3,'Подходит новичкам: сложные вещи разобраны простым языком.',0,'2026-11-30 05:00:00.000000','2026-11-30 07:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (54,29,1,5,3,4,5,3,'Полезный курс, но местами не хватает глубины.',0,'2026-11-30 08:00:00.000000','2026-11-30 10:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (55,30,1,3,4,5,3,4,'Практические задания интересные, хотя проверка занимает время.',0,'2026-11-30 12:00:00.000000','2026-11-30 14:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (56,30,3,3,4,5,3,4,'Курс помог систематизировать знания и закрыть пробелы.',0,'2026-11-30 15:00:00.000000','2026-11-30 17:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);

-- Комментарии
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (1,1,2,'Отличный материал, особенно понравилась практика.',0,'2026-11-29 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (2,1,4,'Подскажите, подойдёт ли курс новичку без опыта?',0,'2026-11-30 02:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (3,2,4,'Прошёл курс за неделю, очень доволен.',0,'2026-11-29 20:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (4,3,1,'Структура курса логичная, всё понятно.',0,'2026-11-30 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (5,3,3,'Спасибо за подробные объяснения!',0,'2026-11-30 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (6,4,3,'Полезно, уже применил знания на работе.',0,'2026-11-30 06:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (7,5,4,'Спасибо за курс, было полезно!',0,'2026-11-30 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (8,5,1,'А будет продолжение по этой теме?',0,'2026-11-30 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (9,6,2,'Отличный материал, особенно понравилась практика.',0,'2026-11-30 16:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (10,7,3,'Прошёл курс за неделю, очень доволен.',0,'2026-11-30 21:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (11,7,4,'Хотелось бы больше примеров из реальных проектов.',0,'2026-12-01 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (12,9,1,'Полезно, уже применил знания на работе.',0,'2026-12-01 07:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (13,9,3,'Курс супер, рекомендую всем коллегам.',0,'2026-12-01 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (14,10,3,'Спасибо за курс, было полезно!',0,'2026-12-01 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (15,11,4,'Отличный материал, особенно понравилась практика.',0,'2026-12-01 17:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (16,11,1,'Подскажите, подойдёт ли курс новичку без опыта?',0,'2026-11-29 16:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (17,12,1,'Прошёл курс за неделю, очень доволен.',0,'2026-11-29 10:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (18,13,2,'Структура курса логичная, всё понятно.',0,'2026-11-29 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (19,13,4,'Спасибо за подробные объяснения!',0,'2026-11-30 02:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (20,14,4,'Полезно, уже применил знания на работе.',0,'2026-11-29 20:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (21,15,1,'Спасибо за курс, было полезно!',0,'2026-11-30 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (22,15,2,'А будет продолжение по этой теме?',0,'2026-11-30 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (23,16,3,'Отличный материал, особенно понравилась практика.',0,'2026-11-30 06:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (24,17,4,'Прошёл курс за неделю, очень доволен.',0,'2026-11-30 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (25,17,1,'Хотелось бы больше примеров из реальных проектов.',0,'2026-11-30 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (26,18,1,'Структура курса логичная, всё понятно.',0,'2026-11-30 16:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (27,19,3,'Полезно, уже применил знания на работе.',0,'2026-11-30 21:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (28,19,4,'Курс супер, рекомендую всем коллегам.',0,'2026-12-01 08:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (29,20,4,'Спасибо за курс, было полезно!',0,'2026-12-01 02:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (30,21,1,'Отличный материал, особенно понравилась практика.',0,'2026-12-01 07:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (31,21,3,'Подскажите, подойдёт ли курс новичку без опыта?',0,'2026-12-01 18:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (32,22,3,'Прошёл курс за неделю, очень доволен.',0,'2026-12-01 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (33,23,4,'Структура курса логичная, всё понятно.',0,'2026-12-01 17:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (34,23,1,'Спасибо за подробные объяснения!',0,'2026-11-29 16:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (35,24,1,'Полезно, уже применил знания на работе.',0,'2026-11-29 10:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (36,25,2,'Спасибо за курс, было полезно!',0,'2026-11-29 15:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (37,25,4,'А будет продолжение по этой теме?',0,'2026-11-30 02:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (38,27,2,'Прошёл курс за неделю, очень доволен.',0,'2026-11-30 01:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (39,27,3,'Хотелось бы больше примеров из реальных проектов.',0,'2026-11-30 12:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (40,28,3,'Структура курса логичная, всё понятно.',0,'2026-11-30 06:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (41,29,4,'Полезно, уже применил знания на работе.',0,'2026-11-30 11:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (42,29,1,'Курс супер, рекомендую всем коллегам.',0,'2026-11-30 22:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);
INSERT INTO `comments` (`id`, `project_id`, `author_id`, `text`, `is_hidden`, `created_at`) VALUES (43,30,1,'Спасибо за курс, было полезно!',0,'2026-11-30 16:00:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`);

-- Избранное
INSERT INTO `favorites` (`user_id`, `project_id`, `created_at`) VALUES
    (1, 3, '2026-12-01 09:00:00'),
    (1, 10, '2026-12-01 11:00:00'),
    (1, 19, '2026-12-01 13:00:00'),
    (4, 1, '2026-11-30 09:00:00'),
    (4, 3, '2026-11-30 11:00:00'),
    (4, 6, '2026-11-30 13:00:00'),
    (4, 9, '2026-11-30 15:00:00'),
    (4, 10, '2026-11-30 17:00:00'),
    (4, 16, '2026-11-30 19:00:00'),
    (4, 19, '2026-11-30 21:00:00'),
    (4, 22, '2026-11-30 23:00:00'),
    (4, 25, '2026-12-01 01:00:00'),
    (4, 27, '2026-12-01 03:00:00'),
    (4, 28, '2026-12-01 05:00:00'),
    (4, 30, '2026-12-01 07:00:00')
ON DUPLICATE KEY UPDATE
    `created_at` = VALUES(`created_at`);

-- Закладки: только проекты автора-пользователя (не больше 8 на пользователя)
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 1, 6, '2026-12-02 09:00:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 1 AND `project_id` = 6);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 1, 16, '2026-12-02 09:10:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 1 AND `project_id` = 16);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 1, 22, '2026-12-02 09:20:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 1 AND `project_id` = 22);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 1, 27, '2026-12-02 09:30:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 1 AND `project_id` = 27);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 2, 3, '2026-12-02 10:00:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 2 AND `project_id` = 3);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 2, 10, '2026-12-02 10:10:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 2 AND `project_id` = 10);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 2, 19, '2026-12-02 10:20:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 2 AND `project_id` = 19);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 3, 1, '2026-12-02 11:00:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 3 AND `project_id` = 1);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 3, 2, '2026-12-02 11:10:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 3 AND `project_id` = 2);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 3, 11, '2026-12-02 11:20:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 3 AND `project_id` = 11);

-- Проекты student1, его закладки и отзывы на них
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (31,'Портфолио студента','student-portfolio','Личный сайт-портфолио с проектами, навыками и контактами.','Одностраничный сайт-портфолио: адаптивная вёрстка, тёмная тема, разделы «Обо мне», «Проекты», «Навыки» и «Контакты». Собирает учебные работы в одном месте и помогает показать их преподавателям и работодателям.',NULL,4,0,0,4.53,3,'2026-11-29 10:00:00.000000','2026-12-02 10:00:00.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (32,'Трекер привычек','habit-tracker','Мобильное приложение для ежедневных привычек и статистики.','Приложение помогает заводить полезные привычки, отмечать выполнение и следить за серией дней. Есть напоминания, статистика за неделю и месяц, тёмная тема. Данные хранятся локально.',NULL,4,0,0,4.47,3,'2026-11-30 10:00:00.000000','2026-12-02 11:00:00.000000','rpo','mobile')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);

INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 31, id FROM `tags` WHERE `slug` = 'html-css';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 31, id FROM `tags` WHERE `slug` = 'react';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 31, id FROM `tags` WHERE `slug` = 'design';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 32, id FROM `tags` WHERE `slug` = 'typescript';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 32, id FROM `tags` WHERE `slug` = 'react';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 32, id FROM `tags` WHERE `slug` = 'product';

INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (57,31,1,5,5,5,4,5,'Аккуратная вёрстка и понятная структура. Портфолио хорошо показывает учебные работы.',0,'2026-12-01 12:00:00.000000','2026-12-01 12:30:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (58,31,2,4,5,4,5,4,'Хороший пример практической работы: адаптивность и тёмная тема сделаны уверенно.',0,'2026-12-01 12:10:00.000000','2026-12-01 12:40:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (59,31,3,5,4,5,4,4,'Понятная навигация и приятное оформление. Стоит добавить больше реальных проектов.',0,'2026-12-01 12:20:00.000000','2026-12-01 12:50:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (60,32,1,4,4,4,4,4,'Работает стабильно, базовая функциональность есть. Не хватает синхронизации между устройствами.',0,'2026-12-01 14:00:00.000000','2026-12-01 14:30:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (61,32,2,5,5,4,5,5,'Удобный сценарий отметки привычек и наглядная статистика. Хорошая учебная работа.',0,'2026-12-01 14:10:00.000000','2026-12-01 14:40:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`id`, `project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (62,32,3,4,5,5,4,5,'Понятный интерфейс и продуманные напоминания. Добавить бы экспорт данных.',0,'2026-12-01 14:20:00.000000','2026-12-01 14:50:00.000000')
ON DUPLICATE KEY UPDATE
    `project_id` = VALUES(`project_id`),
    `author_id` = VALUES(`author_id`),
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);

INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 4, 31, '2026-12-02 12:00:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 4 AND `project_id` = 31);
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 4, 32, '2026-12-02 12:10:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 4 AND `project_id` = 32);

-- ===========================================================================
-- Актуализация демо-данных: описания, ссылки, отзывы, комментарии, проект 33.
-- Блок идемпотентен: UPDATE по id, INSERT ... WHERE NOT EXISTS.
-- ===========================================================================

-- Полные описания: 600+ символов, чтобы вкладка «Описание» не оставалась пустой.
UPDATE `projects` SET `full_description` = 'Проект «HTML и CSS с нуля» — это пошаговое введение в вёрстку для тех, кто начинает с нуля. В первых модулях разбирается структура HTML-документа, семантика тегов, атрибуты, ссылки, изображения, списки и таблицы. Затем слушатели осваивают CSS: селекторы, каскад, наследование, специфичность, блочную модель, отступы и границы. Отдельный блок посвящён Flexbox и сеткам: как выравнивать элементы, строить карточки и делать простые раскладки без лишних обёрток. Практика идёт на реальном макете лендинга: от пустого файла до адаптивной страницы с формой и навигацией. В конце разбираются типичные ошибки новичков, вопросы доступности и базовые инструменты разработчика. Курс даёт уверенную базу, на которой строятся React, адаптивная вёрстка и другие фронтенд-направления.' WHERE `id` = 1;
UPDATE `projects` SET `full_description` = 'Проект «Адаптивная верстка» продолжает базовый курс и учит собирать интерфейсы, которые одинаково удобно выглядят на телефоне, планшете и большом мониторе. Начинаем с mobile-first подхода: как проектировать от узкого экрана, какие брейкпоинты выбирать и почему фиксированные ширины ломают макет. Затем подробно разбираются media-запросы, относительные единицы, гибкие изображения, Grid и Flexbox в связке. Отдельные занятия посвящены контейнерным запросам, работе с типографикой и таблицами на маленьких экранах. Слушатели собирают несколько реальных секций: шапку с меню, карточки товаров, галерею и форму обратной связи. В финале — аудит готовой страницы, исправление переполнений и проверка в devtools на разных устройствах. Результат курса — умение осознанно выбирать раскладку и объяснять свои решения на защите.' WHERE `id` = 2;
UPDATE `projects` SET `full_description` = 'Проект «React для начинающих» знакомит с компонентным подходом и современным фронтендом. Слушатели разбираются, зачем нужен React, как устроен виртуальный DOM и что происходит при изменении состояния. На практике осваиваются JSX, props, состояние компонента, обработка событий и условный рендеринг. Затем идут хуки: useEffect для побочных эффектов, useMemo и useCallback для оптимизации, собственные хуки для переиспользования логики. Отдельный блок посвящён формам, валидации, загрузке данных и обработке ошибок. В курсе есть маршрутизация, разбиение приложения на страницы и базовая структура проекта. Финальная работа — небольшое SPA с списком, фильтрами и сохранением данных. После курса слушатель может читать чужой React-код и уверенно добавлять новые компоненты.' WHERE `id` = 3;
UPDATE `projects` SET `full_description` = 'Проект «Node.js и Express» посвящён серверной разработке на JavaScript. Начинаем с устройства Node.js: event loop, асинхронность, промисы, модули и работа с файловой системой. Затем слушатели собирают HTTP-сервер и постепенно переходят на Express: роутинг, middleware, обработка запросов и ответов, статические файлы. Отдельные занятия посвящены подключению базы данных, валидации входных данных и обработке ошибок так, чтобы клиент получал понятные ответы. Разбираются переменные окружения, конфигурация, логирование и базовая структура проекта. Практика — REST API для учебного сервиса с авторизацией и набором CRUD-операций. В финале обсуждаются тестирование, деплой и типичные проблемы производительности. Курс даёт базу для перехода к TypeScript, PostgreSQL и полноценным бэкенд-проектам.' WHERE `id` = 4;
UPDATE `projects` SET `full_description` = 'Проект «TypeScript на практике» помогает перейти от JavaScript к типизированному коду без боли и переписывания всего проекта. Слушатели разбираются, зачем нужны типы, как работает вывод типов и когда аннотации действительно помогают. Затем изучаются интерфейсы, type-алиасы, объединения, дженерики, utility-типы и строгий режим компилятора. Отдельный блок посвящён типизации функций, массивов, объектов и асинхронного кода. На практике типы постепенно добавляются в небольшое приложение: модели данных, API-клиент, обработка ошибок и формы. Разбираются настройки tsconfig, интеграция с React и Node.js, а также типичные ошибки новичков. В финале слушатели рефакторят проект так, чтобы компилятор находил проблемы до запуска. Результат — умение писать предсказуемый код и уверенно читать типы в чужом проекте.' WHERE `id` = 5;
UPDATE `projects` SET `full_description` = 'Проект «Git и GitHub» — практический курс о том, как работать с кодом в команде и не терять изменения. Слушатели проходят путь от первого репозитория до pull request: установка и настройка Git, коммиты, ветки, слияния и разрешение конфликтов. Отдельно разбираются merge и rebase, когда какой подход уместен и как не сломать историю. Большой блок посвящён GitHub: Issues, pull request, code review, защищённые ветки и совместная работа над учебным проектом. Слушатели учатся писать понятные сообщения коммитов, оформлять изменения и откатываться к рабочей версии. Разбираются типичные ошибки: случайный коммит не туда, потерянные изменения, конфликт после долгой ветки. В финале — командная симуляция с распределением ролей и ревью. Курс даёт навыки, без которых не обходится ни один реальный проект.' WHERE `id` = 6;
UPDATE `projects` SET `full_description` = 'Проект «Docker для разработчиков» объясняет, зачем нужна контейнеризация и как перестать слышать «у меня локально работает». Начинаем с образов и контейнеров: чем они отличаются от виртуальных машин, как устроены слои и что такое реестр. Затем слушатели пишут собственный Dockerfile, учатся кэшировать зависимости и уменьшать размер образа. Отдельные занятия посвящены томам, переменным окружения, сети и взаимодействию нескольких сервисов через docker compose. На практике собирается приложение с базой данных, миграциями и запуском одной командой. Разбираются логи, healthcheck, ограничения ресурсов и базовые приёмы отладки контейнеров. В финале обсуждаются деплой, CI и типичные ошибки новичков. Курс даёт понимание, как упаковать учебный или рабочий проект так, чтобы он запускался одинаково на любой машине.' WHERE `id` = 7;
UPDATE `projects` SET `full_description` = 'Проект «Python для анализа данных» — вводный курс для тех, кто хочет работать с таблицами и цифрами, а не только с веб-страницами. Слушатели вспоминают синтаксис Python, учатся писать понятные функции и работать с файлами. Затем разбираются структуры данных, списки, словари, генераторы и обработка исключений. Большой блок посвящён чтению CSV и Excel, очистке данных, пропускам, дублям и приведению типов. На практике слушатели строят сводные таблицы, считают метрики и готовят данные для визуализации. Отдельно обсуждаются jupyter-ноутбуки, читаемость кода и воспроизводимость расчётов. В финале — небольшой аналитический отчёт по учебному датасету с выводами и графиками. Курс даёт базу для перехода к pandas, numpy и машинному обучению.' WHERE `id` = 8;
UPDATE `projects` SET `full_description` = 'Проект «Pandas и NumPy» посвящён двум библиотекам, на которых держится анализ данных на Python. Начинаем с NumPy: массивы, векторизация, broadcasting, индексация и базовая линейная алгебра. Затем переходим к pandas: Series и DataFrame, чтение данных, выборки, фильтры и сортировка. Слушатели осваивают группировки, агрегации, объединение таблиц, работу с пропусками и временными рядами. Отдельные занятия посвящены очистке грязных данных и подготовке признаков для моделей. Практика идёт на реальных учебных датасетах: от загрузки до итогового отчёта с графиками. Разбираются типичные ошибки: цепочки присваивания, лишние копии, неверные типы и медленные циклы. В финале слушатели собирают небольшой конвейер обработки данных. Курс даёт уверенность для аналитики, отчётности и перехода к машинному обучению.' WHERE `id` = 9;
UPDATE `projects` SET `full_description` = 'Проект «Машинное обучение с нуля» объясняет основные идеи ML без лишней математики, но с практикой на Python. Слушатели разбираются, чем обучение с учителем отличается от обучения без учителя и как оценивать качество модели. Затем изучаются линейная и логистическая регрессия, деревья решений и ансамбли. Отдельный блок посвящён подготовке признаков, масштабированию, разбиению на выборки и борьбе с переобучением. На практике собирается несколько учебных моделей: классификация, регрессия и кластеризация. Слушатели учатся читать метрики, строить матрицу ошибок и объяснять результаты заказчику. В финале обсуждаются этика, ограничения моделей и типичные ошибки новичков. Курс не делает из слушателя исследователя, но даёт понятную карту направления и первый портфель практических работ.' WHERE `id` = 10;
UPDATE `projects` SET `full_description` = 'Проект «Django: веб-разработка» — полноценный курс о создании сайтов на Python. Слушатели проходят путь от установки фреймворка до запуска учебного проекта: структура приложений, настройки, маршруты и представления. Затем разбираются модели, миграции и ORM: как описать данные, связать таблицы и делать запросы без ручного SQL. Отдельный блок посвящён шаблонам, формам, валидации и админке, которая позволяет быстро управлять контентом. На практике собирается сайт с регистрацией, авторизацией и личным кабинетом. Слушатели знакомятся с правами доступа, загрузкой файлов и обработкой ошибок. В финале обсуждаются тесты, безопасность, деплой и структура реального проекта. Курс даёт базу, после которой можно уверенно читать документацию и развивать собственный веб-сервис.' WHERE `id` = 11;
UPDATE `projects` SET `full_description` = 'Проект «FastAPI: API за час» — компактный курс для тех, кто хочет быстро поднять современный API на Python. Начинаем с маршрутов, параметров и схем данных: как FastAPI использует аннотации типов и Pydantic для валидации. Затем слушатели разбирают зависимости, обработку ошибок, коды ответов и документацию OpenAPI, которая генерируется автоматически. Отдельный блок посвящён асинхронности, работе с базой данных и фоновым задачам. На практике собирается API для учебного сервиса: создание, чтение, обновление и удаление записей. Разбираются авторизация, хеширование паролей и ограничение доступа к методам. В финале обсуждаются тесты, контейнеризация и деплой. Курс короткий, но даёт рабочий шаблон, который можно расширять под собственный проект и показывать на защите.' WHERE `id` = 12;
UPDATE `projects` SET `full_description` = 'Проект «Java с нуля» — системный вход в язык, который десятилетиями используется в промышленной разработке. Слушатели начинают с синтаксиса, типов, условий и циклов, а затем переходят к классам, интерфейсам и наследованию. Отдельный блок посвящён коллекциям, generics, исключениям и работе с файлами. Разбираются принципы ООП и то, как они проявляются в реальном коде, а не только в теории. На практике собирается консольное приложение с несколькими классами, сохранением данных и обработкой ошибок. Затем слушатели знакомятся с Maven, тестированием и структурой проекта. В финале обсуждаются потоки, память и типичные ошибки новичков. Курс даёт прочную базу для Android, Spring Boot и серверной разработки на Java.' WHERE `id` = 13;
UPDATE `projects` SET `full_description` = 'Проект «Spring Boot» продолжает изучение Java и показывает, как строить серверные приложения на популярном фреймворке. Слушатели разбираются с автоконфигурацией, стартерами и структурой Spring Boot проекта. Затем изучаются контроллеры, сервисы, репозитории и внедрение зависимостей. Отдельный блок посвящён работе с базой данных через JPA, миграциям и транзакциям. На практике собирается REST API с валидацией, обработкой ошибок и авторизацией. Слушатели учатся писать интеграционные тесты и проверять поведение приложения, а не только отдельные методы. В финале обсуждаются профили, конфигурация, логирование и деплой в контейнере. Курс даёт понимание, как устроен типичный Java-бэкенд, и готовит к собеседованиям и командной работе.' WHERE `id` = 14;
UPDATE `projects` SET `full_description` = 'Проект «C# и .NET» знакомит с языком и платформой, на которых строятся десктопные и серверные приложения. Слушатели разбираются с типами, свойствами, методами, исключениями и сборкой мусора. Затем изучаются классы, интерфейсы, наследование, generics и LINQ. Отдельный блок посвящён асинхронности, задачам и работе с файлами. На практике собирается небольшое приложение с моделью данных, валидацией и сохранением состояния. Слушатели знакомятся с NuGet, тестами и структурой решения из нескольких проектов. В финале обсуждаются Entity Framework, паттерны и типичные ошибки производительности. Курс даёт базу для WPF, ASP.NET Core и Unity, а также помогает понять, как устроен код в реальных .NET-командах.' WHERE `id` = 15;
UPDATE `projects` SET `full_description` = 'Проект «Unity: игры с нуля» — практическое введение в разработку игр. Слушатели знакомятся с редактором, сценой, префабами и компонентами, а затем пишут первые скрипты на C#. Разбираются движение персонажа, коллизии, физика, камера и пользовательский интерфейс. Отдельный блок посвящён анимации, звуку и простому игровому циклу. На практике собирается небольшая игра с уровнями, препятствиями и подсчётом очков. Слушатели учатся отлаживать сцены, профилировать производительность и организовывать проект по папкам. В финале обсуждаются сборка билда, публикация и типичные ошибки новичков. Курс даёт готовый игровой прототип в портфолио и понимание, с чего начинать собственный проект.' WHERE `id` = 16;
UPDATE `projects` SET `full_description` = 'Проект «Android на Kotlin» — курс о мобильной разработке для платформы Android. Слушатели начинают с основ Kotlin: типы, функции, классы, null-safety и коллекции. Затем переходят к структуре Android-приложения, Activity, фрагментам и жизненному циклу экрана. Отдельный блок посвящён вёрстке интерфейса, ресурсам, темам и навигации между экранами. На практике собирается приложение со списком, карточками и сохранением данных. Слушатели знакомятся с RecyclerView, ViewModel, корутинами и сетевыми запросами. В финале обсуждаются разрешения, локальное хранилище, тесты и сборка APK. Курс даёт базу для создания учебного мобильного приложения и понимание, как устроены реальные Android-проекты.' WHERE `id` = 17;
UPDATE `projects` SET `full_description` = 'Проект «iOS на Swift» знакомит с разработкой приложений для iPhone и iPad. Слушатели изучают синтаксис Swift, опционалы, структуры и классы, а затем переходят к SwiftUI и построению интерфейса. Разбираются состояния, навигация, списки, формы и работа с изображениями. Отдельный блок посвящён жизненному циклу приложения, сохранению данных и сетевым запросам. На практике собирается небольшое приложение с несколькими экранами и локальным хранилищем. Слушатели учатся работать с Xcode, отлаживать интерфейс и проверять поведение на разных размерах экрана. В финале обсуждаются публикация, ревью и типичные ошибки новичков. Курс даёт понятную базу для дальнейшего изучения iOS-разработки и первый проект в портфолио.' WHERE `id` = 18;
UPDATE `projects` SET `full_description` = 'Проект «PostgreSQL: продвинутый SQL» — курс для тех, кто уже знает основы баз данных и хочет писать сложные запросы осознанно. Слушатели разбираются с планами запросов, индексами и тем, почему один и тот же результат может считаться быстро или медленно. Затем изучаются оконные функции, CTE, рекурсивные запросы и агрегации. Отдельный блок посвящён транзакциям, уровням изоляции и блокировкам. На практике слушатели оптимизируют учебную базу: находят медленные запросы, добавляют индексы и проверяют результат. Разбираются ограничения, внешние ключи, представления и триггеры. В финале обсуждаются резервное копирование, миграции и типичные ошибки проектирования. Курс даёт навыки, которые напрямую влияют на скорость и надёжность приложений.' WHERE `id` = 19;
UPDATE `projects` SET `full_description` = 'Проект «MongoDB» объясняет, как устроены документные базы данных и когда они уместны. Слушатели начинают с коллекций и документов, а затем разбираются со схемой, вложенными объектами и массивами. Отдельный блок посвящён запросам, фильтрам, проекциям и агрегациям. На практике собирается небольшой сервис с гибкой структурой данных и сохранением JSON-документов. Слушатели сравнивают подход MongoDB с реляционными базами и учатся выбирать модель под задачу. Разбираются индексы, производительность и типичные ошибки при росте данных. В финале обсуждаются репликация, резервное копирование и безопасность. Курс даёт понимание, где документная модель упрощает жизнь, а где создаёт проблемы, и как принимать осознанные решения.' WHERE `id` = 20;
UPDATE `projects` SET `full_description` = 'Проект «Redis» посвящён быстрому хранилищу, которое часто используют для кеша, очередей и временных данных. Слушатели знакомятся с ключами, строками, списками, множествами и хешами. Затем разбираются TTL, инвалидация кеша и стратегии хранения горячих данных. Отдельный блок посвящён атомарным операциям, транзакциям и простым очередям. На практике Redis подключается к учебному приложению: кеширование ответов, счётчики и ограничение частоты запросов. Слушатели учатся измерять эффект и понимать, когда кеш помогает, а когда создаёт рассинхронизацию. В финале обсуждаются persistence, кластеры и типичные ошибки эксплуатации. Курс даёт практический инструмент, который пригодится в любом backend-проекте.' WHERE `id` = 21;
UPDATE `projects` SET `full_description` = 'Проект «Linux для начинающих» помогает уверенно работать в терминале и понимать, что происходит внутри системы. Слушатели начинают с файловой системы, путей, прав доступа и базовых команд. Затем изучаются процессы, сигналы, перенаправления, конвейеры и работа с текстом. Отдельный блок посвящён пакетным менеджерам, службам systemd и журналам. На практике слушатели настраивают учебный сервер: пользователи, SSH, сеть и запуск приложения. Разбираются переменные окружения, cron, дисковое пространство и типичные причины падения сервисов. В финале обсуждаются безопасность, обновления и базовые скрипты автоматизации. Курс даёт навыки, без которых сложно деплоить приложения и разбираться с ошибками на сервере.' WHERE `id` = 22;
UPDATE `projects` SET `full_description` = 'Проект «Сети и TCP/IP» объясняет, как данные путешествуют между компьютером, сервером и браузером. Слушатели разбираются с моделью OSI, стеком TCP/IP, IP-адресами, масками и портами. Затем изучаются DNS, DHCP, маршрутизация и основные протоколы прикладного уровня. Отдельный блок посвящён HTTP, HTTPS, заголовкам, cookie и кодам ответов. На практике слушатели диагностируют подключение: ping, traceroute, netstat, curl и анализ трафика. Разбираются типичные проблемы: неверный DNS, закрытый порт, потеря пакетов и медленный отклик. В финале обсуждаются прокси, NAT, VPN и основы безопасности. Курс даёт понятную картину, которая помогает разработчику быстрее находить причины сетевых ошибок.' WHERE `id` = 23;
UPDATE `projects` SET `full_description` = 'Проект «Кибербезопасность» — вводный курс о том, как защищать приложения и данные, не превращаясь в параноика. Слушатели разбираются с основными угрозами: утечки, подбор паролей, SQL-инъекции, XSS и CSRF. Затем изучаются аутентификация, авторизация, хеширование паролей и управление сессиями. Отдельный блок посвящён валидации входных данных, принципу минимальных прав и безопасным настройкам по умолчанию. На практике слушатели проверяют учебное приложение, находят слабые места и предлагают исправления. Разбираются логирование, резервное копирование и реакция на инциденты. В финале обсуждаются типичные ошибки разработчиков и ограничения учебных проектов. Курс даёт базовую гигиену безопасности и понимание, какие вопросы задавать до релиза.' WHERE `id` = 24;
UPDATE `projects` SET `full_description` = 'Проект «Figma: продвинутый уровень» — курс для дизайнеров, которые уже умеют собирать простые макеты и хотят работать системно. Слушатели разбираются с компонентами, вариантами, автолейаутом и ограничениями. Затем изучаются дизайн-токены, стили, библиотеки и передача макетов в разработку. Отдельный блок посвящён прототипированию, анимациям и проверке сценариев на пользователях. На практике собирается дизайн-система для учебного продукта: цвета, типографика, компоненты и состояния. Слушатели учатся организовывать слои, называть элементы и поддерживать порядок в командном файле. В финале обсуждаются handoff, комментарии и типичные конфликты с разработкой. Курс даёт навыки, которые ускоряют работу и делают макеты понятными всей команде.' WHERE `id` = 25;
UPDATE `projects` SET `full_description` = 'Проект «UX/UI дизайн» объясняет, как создавать интерфейсы, которыми удобно пользоваться, а не только красиво выглядящие. Слушатели начинают с исследования пользователей, сценариев и болей, а затем переходят к структуре экранов и навигации. Отдельный блок посвящён информационной архитектуре, прототипам и тестированию идей на ранних этапах. На практике собирается учебный продукт: карта сценариев, вайрфреймы, кликабельный прототип и визуальный макет. Разбираются типографика, сетка, контраст, состояния кнопок и доступность. Слушатели учатся аргументировать решения и принимать обратную связь без защиты «мне так нравится». В финале обсуждаются метрики, итерации и передача макета в разработку. Курс даёт целостный взгляд на продукт и навыки, которые помогают на собеседованиях.' WHERE `id` = 26;
UPDATE `projects` SET `full_description` = 'Проект «Продуктовая аналитика» учит принимать решения на основе данных, а не ощущений. Слушатели разбираются с метриками продукта: активность, удержание, конверсия, отток и вовлечённость. Затем изучаются воронки, когорты и способы формулировать проверяемые гипотезы. Отдельный блок посвящён сбору данных, качеству событий и типичным ошибкам измерения. На практике слушатели строят дашборд по учебному продукту и интерпретируют результаты. Разбираются A/B-тесты, размер выборки и ограничения статистики. В финале обсуждаются продуктовые решения, приоритизация и коммуникация выводов. Курс даёт навык задавать правильные вопросы к данным и не делать выводов из одной красивой цифры.' WHERE `id` = 27;
UPDATE `projects` SET `full_description` = 'Проект «Управление проектами» — практический курс о том, как доводить работу до результата в команде. Слушатели разбираются с целями, границами проекта, заинтересованными сторонами и критериями готовности. Затем изучаются планирование, декомпозиция задач, оценка сроков и управление рисками. Отдельный блок посвящён Agile, Scrum, Kanban и тому, как выбирать процесс под задачу, а не под моду. На практике слушатели ведут учебный проект: доска, встречи, отчётность и работа с изменениями. Разбираются конфликты, обратная связь и типичные причины срыва сроков. В финале обсуждаются ретроспектива, метрики и передача результата. Курс даёт инструменты, которые помогают и в учебных командных проектах, и в будущей работе.' WHERE `id` = 28;
UPDATE `projects` SET `full_description` = 'Проект «Технический английский» помогает читать документацию, писать понятные сообщения и уверенно обсуждать код. Слушатели разбираются с лексикой разработки: задачи, баги, ревью, релизы и инфраструктура. Затем изучаются типичные конструкции для описания проблемы, просьбы и предложения решения. Отдельный блок посвящён чтению документации и умению быстро находить нужный раздел. На практике слушатели пишут issue, комментарии к pull request и короткие письма команде. Разбираются сокращения, идиомы и разница между формальным и рабочим стилем. В финале обсуждаются созвоны, акценты и стратегии, когда не хватает слова. Курс не обещает свободный разговор за месяц, но снимает барьер перед англоязычной документацией.' WHERE `id` = 29;
UPDATE `projects` SET `full_description` = 'Проект «Алгоритмы и структуры данных» — курс для подготовки к собеседованиям и осознанного выбора решений. Слушатели разбираются с оценкой сложности и тем, почему O(n) может быть лучше O(n log n) на практике. Затем изучаются массивы, списки, стек, очередь, хеш-таблицы, деревья и графы. Отдельный блок посвящён сортировкам, поиску и динамическому программированию. На практике слушатели решают учебные задачи, разбирают решения и учатся объяснять ход мысли. Разбираются типичные вопросы с собеседований и ошибки при оценке сложности. В финале обсуждаются стратегии подготовки и выбор языка. Курс даёт не набор заученных ответов, а привычку думать о данных и ограничениях задачи.' WHERE `id` = 30;
UPDATE `projects` SET `full_description` = 'Проект «Портфолио студента» — личный сайт, который собирает учебные работы в одном месте. Слушатель начинает с цели: кому и что он хочет показать, какие проекты стоит вынести на первый экран и как рассказать о себе без лишнего. Затем собирается структура страницы: шапка, блок «Обо мне», карточки проектов, навыки и контакты. Отдельное внимание уделяется адаптивной вёрстке, тёмной теме, читаемости и скорости загрузки. На практике сайт наполняется реальными работами: описание задачи, стек, ссылка на репозиторий и демо. Слушатель учится оформлять скриншоты, писать короткие понятные тексты и проверять страницу на телефоне. В финале — публикация, базовая SEO-настройка и подготовка ссылки для резюме. Результат курса — аккуратное портфолио, которое не стыдно показать преподавателю или работодателю.' WHERE `id` = 31;
UPDATE `projects` SET `full_description` = 'Проект «Трекер привычек» — мобильное приложение для ежедневных привычек и наблюдения за прогрессом. Слушатель проектирует сценарий: создание привычки, отметка выполнения, серия дней и статистика за неделю и месяц. Отдельный блок посвящён напоминаниям, чтобы приложение помогало, но не раздражало. На практике собирается интерфейс со списком привычек, календарём, карточками прогресса и тёмной темой. Данные хранятся локально, поэтому слушатель разбирается с сохранением состояния, миграциями и восстановлением после перезапуска. В курсе обсуждаются пустые состояния, доступность и типичные ошибки мобильного UX. В финале — тестирование на разных размерах экрана, сборка и подготовка демо для защиты. Результат — рабочее приложение и понятная история о том, какую проблему оно решает.' WHERE `id` = 32;

-- Третий проект student1: десктопные заметки.
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (33,'Заметки для учёбы','study-notes','Десктопные заметки с тегами, поиском и чек-листами для учёбы.','Проект «Заметки для учёбы» — десктопное приложение для конспектов, задач и быстрого поиска по учебным материалам. Слушатель проектирует структуру: папки, заметки, теги, чек-листы и напоминания. Отдельный блок посвящён удобству ежедневной работы: горячие клавиши, автозапуск, тёмная тема и понятное пустое состояние. На практике собирается приложение с редактором текста, сохранением в локальную базу и поиском по содержимому. Слушатель разбирается с валидацией, обработкой ошибок и восстановлением данных после сбоя. В курсе обсуждаются горячие клавиши, доступность и типичные ошибки десктопного интерфейса. В финале — упаковка, установка и демонстрация сценария на защите. Результат — аккуратный инструмент, которым действительно удобно пользоваться каждый день.',NULL,4,0,0,4.47,3,'2026-12-03 10:00:00.000000','2026-12-03 12:00:00.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);

INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 33, id FROM `tags` WHERE `slug` = 'csharp';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 33, id FROM `tags` WHERE `slug` = 'design';

-- Два активных проекта без отзывов: проверка состояния «нет оценок» и сортировки.
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (34,'Go для начинающих','go-basics','Синтаксис, горутины и первый HTTP-сервис на Go.','Проект «Go для начинающих» — компактный курс о языке, который ценят за простоту и скорость. Слушатели начинают с синтаксиса, типов, условий и циклов, а затем переходят к функциям, структурам и интерфейсам. Отдельный блок посвящён горутинам, каналам и конкурентности без лишней сложности. На практике собирается небольшой HTTP-сервис с обработкой JSON, конфигурацией и логированием. Слушатели знакомятся с модулями, тестированием и сборкой бинарника под разные платформы. В финале обсуждаются типичные ошибки, работа с памятью и выбор между простотой и абстракцией. Курс даёт базу для бэкенда, CLI-утилит и понимания, почему Go удобен для небольших сервисов.',NULL,2,0,0,0,0,'2026-12-03 09:00:00.000000','2026-12-03 09:00:00.000000','rpo','desktop')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`, `category`, `app_type`) VALUES (35,'Основы тестирования','testing-basics','Виды тестов, тест-кейсы и автоматизация проверок.','Проект «Основы тестирования» объясняет, как проверять код так, чтобы ошибки находились до пользователя. Слушатели разбираются с видами тестов: модульные, интеграционные, end-to-end и ручные сценарии. Затем изучаются тест-кейсы, граничные значения, позитивные и негативные проверки. Отдельный блок посвящён автоматизации, читаемости тестов и работе с тестовыми данными. На практике слушатели покрывают учебный сервис тестами, находят регрессии и оформляют отчёт о дефектах. Разбираются mock-объекты, изоляция тестов и типичные ошибки, из-за которых тесты становятся хрупкими. В финале обсуждаются CI, покрытие и баланс между скоростью и надёжностью. Курс даёт привычку проверять гипотезы и писать тесты, которые действительно помогают.',NULL,3,0,0,0,0,'2026-12-03 09:30:00.000000','2026-12-03 09:30:00.000000','rpo','web')
ON DUPLICATE KEY UPDATE
    `title` = VALUES(`title`),
    `slug` = VALUES(`slug`),
    `short_description` = VALUES(`short_description`),
    `full_description` = VALUES(`full_description`),
    `cover_image` = VALUES(`cover_image`),
    `author_id` = VALUES(`author_id`),
    `is_verified` = VALUES(`is_verified`),
    `is_deleted` = VALUES(`is_deleted`),
    `rating` = VALUES(`rating`),
    `reviews_count` = VALUES(`reviews_count`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`),
    `category` = VALUES(`category`),
    `app_type` = VALUES(`app_type`);

INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 34, id FROM `tags` WHERE `slug` = 'api';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 34, id FROM `tags` WHERE `slug` = 'networking';
INSERT IGNORE INTO `project_tags` (`project_id`, `tag_id`) SELECT 35, id FROM `tags` WHERE `slug` = 'management';

-- Ссылки: по одной «Репозиторий» и «Демо» на каждый проект.
INSERT INTO `project_links` (`project_id`, `title`, `url`)
SELECT p.id, 'Репозиторий', CONCAT('https://github.com/studhub/', p.slug)
FROM `projects` p
WHERE NOT EXISTS (
    SELECT 1 FROM `project_links` l
    WHERE l.project_id = p.id AND l.title = 'Репозиторий'
);
INSERT INTO `project_links` (`project_id`, `title`, `url`)
SELECT p.id, 'Демо', CONCAT('https://demo.studhub.local/', p.slug)
FROM `projects` p
WHERE NOT EXISTS (
    SELECT 1 FROM `project_links` l
    WHERE l.project_id = p.id AND l.title = 'Демо'
);

-- Уникальные тексты отзывов.
UPDATE `reviews` SET `text` = 'Курс хорошо держит темп: от базовых тегов до Flexbox без резких прыжков. Больше всего понравился разбор реального макета — сразу видно, как теория превращается в страницу.' WHERE `id` = 1;
UPDATE `reviews` SET `text` = 'Для первого знакомства с вёрсткой всё понятно, но на блочной модели пришлось остановиться дважды. Спасибо за примеры с отступами и подсказки по devtools.' WHERE `id` = 2;
UPDATE `reviews` SET `text` = 'Адаптив объяснён спокойно и по делу: mobile-first, брейкпоинты и Grid без магии. Отдельно полезен блок про переполнение — раньше я просто уменьшал шрифт.' WHERE `id` = 3;
UPDATE `reviews` SET `text` = 'Курс закрыл мой главный пробел: я наконец понимаю, почему макет ломается на планшете. Хотелось бы больше примеров с контейнерными запросами.' WHERE `id` = 4;
UPDATE `reviews` SET `text` = 'React подан через практику: компоненты, состояние и хуки появляются постепенно. Финальное SPA небольшое, но его действительно можно собрать самому.' WHERE `id` = 5;
UPDATE `reviews` SET `text` = 'Понравилось, как разобраны useEffect и зависимости. Местами хотелось больше внимания к отладке, но в целом база уверенная.' WHERE `id` = 6;
UPDATE `reviews` SET `text` = 'Express объяснён без лишней теории: middleware, роутинг и обработка ошибок сразу закрепляются практикой. Пригодился блок про структуру проекта.' WHERE `id` = 7;
UPDATE `reviews` SET `text` = 'Курс помог собрать первый REST API, но подключение базы данных разобрано довольно быстро. Возможно, стоит добавить отдельный урок по миграциям.' WHERE `id` = 8;
UPDATE `reviews` SET `text` = 'После JavaScript типы сначала пугают, но примеры с дженериками и utility-типами постепенно всё ставят на место. Компилятор действительно начинает помогать.' WHERE `id` = 9;
UPDATE `reviews` SET `text` = 'Сильный курс про типизацию: много практики и понятные ошибки компилятора. Не хватило разбора интеграции с тестами.' WHERE `id` = 10;
UPDATE `reviews` SET `text` = 'Git наконец перестал быть набором заклинаний: ветки, конфликты и rebase разобраны на понятных ситуациях. Раздел про pull request особенно полезен для командной работы.' WHERE `id` = 11;
UPDATE `reviews` SET `text` = 'Курс практичный и без воды. Понравилась симуляция командной работы, хотя на разборе конфликтов хотелось больше примеров.' WHERE `id` = 12;
UPDATE `reviews` SET `text` = 'Docker объяснён от образов до compose: наконец понятно, зачем нужны слои и как не тащить в образ лишнее. Сборка учебного проекта одной командой — отличный финал.' WHERE `id` = 13;
UPDATE `reviews` SET `text` = 'Полезный курс, но настройка сети между контейнерами далась не сразу. Помогли примеры с healthcheck и логами.' WHERE `id` = 14;
UPDATE `reviews` SET `text` = 'Pandas и NumPy поданы через реальные таблицы: фильтры, группировки и объединения сразу применяются на практике. Понравился разбор типичных ошибок с копиями.' WHERE `id` = 15;
UPDATE `reviews` SET `text` = 'Курс дал уверенность в обработке данных, но темп ближе к концу заметно ускоряется. Блок про временные ряды стоит пройти дважды.' WHERE `id` = 16;
UPDATE `reviews` SET `text` = 'Машинное обучение без пугающей математики: идеи, метрики и ограничения объяснены человеческим языком. Практика с моделями помогает увидеть, где они ошибаются.' WHERE `id` = 17;
UPDATE `reviews` SET `text` = 'Понравился разбор переобучения и матрицы ошибок. Хотелось бы больше примеров с текстовыми данными, но база дана хорошо.' WHERE `id` = 18;
UPDATE `reviews` SET `text` = 'Django наконец сложился в целостную картину: модели, ORM, шаблоны и админка работают вместе. Особенно полезен блок про миграции.' WHERE `id` = 19;
UPDATE `reviews` SET `text` = 'Курс хорошо подходит для первого веб-проекта на Python. Безопасность и деплой разобраны кратко, но направление понятно.' WHERE `id` = 20;
UPDATE `reviews` SET `text` = 'FastAPI действительно позволяет быстро поднять API: схемы, валидация и документация появляются почти сами. Понравился блок про зависимости.' WHERE `id` = 21;
UPDATE `reviews` SET `text` = 'Компактный и практичный курс. Асинхронность объяснена доступно, хотя хотелось бы больше примеров с реальной базой.' WHERE `id` = 22;
UPDATE `reviews` SET `text` = 'Java дана системно: синтаксис, ООП и коллекции идут в правильном порядке. Практика с консольным приложением помогает закрепить классы и исключения.' WHERE `id` = 23;
UPDATE `reviews` SET `text` = 'Для новичка курс плотный, но понятный. Больше всего помогли примеры с generics и разбор ошибок компилятора.' WHERE `id` = 24;
UPDATE `reviews` SET `text` = 'Spring Boot раскрыт через практику: контроллеры, сервисы и репозитории складываются в рабочее приложение. Понравился блок про тесты.' WHERE `id` = 25;
UPDATE `reviews` SET `text` = 'Курс даёт хорошую базу, но требует уверенного Java. Конфигурация и профили разобраны подробно, это помогает на реальном проекте.' WHERE `id` = 26;
UPDATE `reviews` SET `text` = 'C# и .NET объяснены спокойно: от типов и LINQ до асинхронности. Примеры близки к реальному коду, а не к учебным задачам ради задач.' WHERE `id` = 27;
UPDATE `reviews` SET `text` = 'Понравилась структура курса и разбор EF Core. Хотелось бы больше про WPF, но для базы материала достаточно.' WHERE `id` = 28;
UPDATE `reviews` SET `text` = 'Unity затягивает: уже после первых уроков есть сцена, персонаж и управление. Разбор коллизий и камеры избавил от кучи мелких ошибок.' WHERE `id` = 29;
UPDATE `reviews` SET `text` = 'Курс даёт рабочий прототип, но требует терпения к редактору. Помогли советы по организации папок и отладке сцены.' WHERE `id` = 30;
UPDATE `reviews` SET `text` = 'Android на Kotlin подан через понятные шаги: экран, навигация, список и сохранение данных. Корутины объяснены лучше, чем я ожидал.' WHERE `id` = 31;
UPDATE `reviews` SET `text` = 'Хорошая база для мобильной разработки. Не хватило глубины по разрешениям и публикации, но для первого приложения всё есть.' WHERE `id` = 32;
UPDATE `reviews` SET `text` = 'Swift и SwiftUI даны доступно: интерфейс собирается быстро, а состояние не превращается в хаос. Понравился блок про навигацию.' WHERE `id` = 33;
UPDATE `reviews` SET `text` = 'Курс полезен, если есть Mac и терпение к Xcode. Больше всего помогли примеры с локальным хранением и отладкой размеров экрана.' WHERE `id` = 34;
UPDATE `reviews` SET `text` = 'PostgreSQL раскрыт с инженерной стороны: планы запросов, индексы и транзакции объяснены на конкретных примерах. Наконец понятно, как измерять оптимизацию.' WHERE `id` = 35;
UPDATE `reviews` SET `text` = 'Сильный курс для тех, кто уже знает SQL. Оконные функции и CTE разобраны подробно, но практики хотелось бы ещё больше.' WHERE `id` = 36;
UPDATE `reviews` SET `text` = 'MongoDB показана честно: и удобство документной модели, и проблемы, которые она создаёт. Агрегации разобраны на понятных данных.' WHERE `id` = 37;
UPDATE `reviews` SET `text` = 'Курс помогает понять, когда документная база уместна. Не хватило примеров миграции с реляционной схемы.' WHERE `id` = 38;
UPDATE `reviews` SET `text` = 'Redis объяснён через задачи: кеш, счётчики, TTL и ограничение запросов. Сразу видно, где он экономит время, а где создаёт рассинхронизацию.' WHERE `id` = 39;
UPDATE `reviews` SET `text` = 'Практичный курс без лишней теории. Понравился блок про инвалидацию кеша, хотя хотелось бы больше про кластеры.' WHERE `id` = 40;
UPDATE `reviews` SET `text` = 'Linux стал понятнее: файлы, права, процессы и systemd разложены по полочкам. Настройка учебного сервера — самый полезный блок.' WHERE `id` = 41;
UPDATE `reviews` SET `text` = 'Курс хорошо снимает страх перед терминалом. Больше всего помогли примеры с логами и разбором упавшего сервиса.' WHERE `id` = 42;
UPDATE `reviews` SET `text` = 'Сети объяснены от пакетов до HTTP: наконец понятно, что происходит между браузером и сервером. Диагностика через curl и traceroute очень пригодилась.' WHERE `id` = 43;
UPDATE `reviews` SET `text` = 'Курс даёт ясную картину, но местами плотный. Понравился разбор DNS и типичных причин медленного отклика.' WHERE `id` = 44;
UPDATE `reviews` SET `text` = 'Кибербезопасность подана как набор практических привычек, а не страшилок. Особенно полезны блоки про пароли, XSS и минимальные права.' WHERE `id` = 45;
UPDATE `reviews` SET `text` = 'Хороший вводный курс: показывает, какие вопросы задавать до релиза. Хотелось бы больше практики с реальным аудитом приложения.' WHERE `id` = 46;
UPDATE `reviews` SET `text` = 'Figma на продвинутом уровне: компоненты, варианты и автолейаут наконец складываются в систему. Передача макетов в разработку стала понятнее.' WHERE `id` = 47;
UPDATE `reviews` SET `text` = 'Понравился блок про дизайн-токены и порядок в файле. Курс требует практики, но результат заметен уже через неделю.' WHERE `id` = 48;
UPDATE `reviews` SET `text` = 'Продуктовая аналитика объяснена через вопросы, а не через формулы: какие метрики важны и что они не показывают. Разбор воронок и когорт особенно полезен.' WHERE `id` = 49;
UPDATE `reviews` SET `text` = 'Курс помогает не тонуть в дашбордах. Понравился блок про качество данных и типичные ошибки измерения.' WHERE `id` = 50;
UPDATE `reviews` SET `text` = 'Управление проектами без культа методологий: сначала цель и риски, потом процесс. Практика с доской и ретроспективой хорошо закрепляет материал.' WHERE `id` = 51;
UPDATE `reviews` SET `text` = 'Полезно для командных учебных проектов. Больше всего помогли советы по декомпозиции задач и работе с изменениями.' WHERE `id` = 52;
UPDATE `reviews` SET `text` = 'Технический английский стал понятнее: документацию читаю увереннее, а issue пишу без паники. Понравился разбор реальных формулировок.' WHERE `id` = 53;
UPDATE `reviews` SET `text` = 'Курс снимает барьер перед англоязычными источниками. Хотелось бы больше аудирования, но для чтения и переписки база хорошая.' WHERE `id` = 54;
UPDATE `reviews` SET `text` = 'Алгоритмы разобраны через сложность и практику, а не через заучивание. Особенно полезны задачи на графы и динамическое программирование.' WHERE `id` = 55;
UPDATE `reviews` SET `text` = 'Курс хорошо готовит к обсуждению решений на собеседовании. Понравилось, что упор на объяснение хода мысли, а не на ответ.' WHERE `id` = 56;
UPDATE `reviews` SET `text` = 'Аккуратная вёрстка и понятная структура: портфолио действительно показывает учебные работы, а не просто перечисляет их. Понравилась тёмная тема.' WHERE `id` = 57;
UPDATE `reviews` SET `text` = 'Хороший пример практической работы: адаптивность и навигация сделаны уверенно. Стоит добавить больше реальных проектов и ссылок на демо.' WHERE `id` = 58;
UPDATE `reviews` SET `text` = 'Понятная подача и приятное оформление. Раздел «Обо мне» можно сократить, но в целом сайт выглядит собранно.' WHERE `id` = 59;
UPDATE `reviews` SET `text` = 'Работает стабильно, базовая функциональность есть. Не хватает синхронизации между устройствами и экспорта данных.' WHERE `id` = 60;
UPDATE `reviews` SET `text` = 'Удобный сценарий отметки привычек и наглядная статистика. Хорошая учебная работа с понятным интерфейсом.' WHERE `id` = 61;
UPDATE `reviews` SET `text` = 'Понятный интерфейс и продуманные напоминания. Добавить бы экспорт и более гибкие настройки серий.' WHERE `id` = 62;

-- Уникальные комментарии.
UPDATE `comments` SET `text` = 'Отличный материал, особенно понравилась практика с реальным макетом.' WHERE `id` = 1;
UPDATE `comments` SET `text` = 'Подскажите, подойдёт ли курс новичку без опыта в дизайне?' WHERE `id` = 2;
UPDATE `comments` SET `text` = 'Прошёл за неделю и наконец перестал бояться медиазапросов.' WHERE `id` = 3;
UPDATE `comments` SET `text` = 'Структура курса логичная, но хотелось бы больше примеров с useEffect.' WHERE `id` = 4;
UPDATE `comments` SET `text` = 'Спасибо за разбор зависимостей в хуках — стало намного понятнее.' WHERE `id` = 5;
UPDATE `comments` SET `text` = 'Полезно, уже применил middleware и обработку ошибок на учебном проекте.' WHERE `id` = 6;
UPDATE `comments` SET `text` = 'Дженерики дались не сразу, но примеры с API-клиентом очень помогли.' WHERE `id` = 7;
UPDATE `comments` SET `text` = 'Стоит добавить урок про типизацию тестов и mock-данных.' WHERE `id` = 8;
UPDATE `comments` SET `text` = 'Раздел про конфликты особенно полезен — наконец понял, что делать.' WHERE `id` = 9;
UPDATE `comments` SET `text` = 'Собрал учебный проект одной командой, это было приятно.' WHERE `id` = 10;
UPDATE `comments` SET `text` = 'А можно пример compose с базой и миграциями при старте?' WHERE `id` = 11;
UPDATE `comments` SET `text` = 'Группировки и merge объяснены понятно, спасибо за таблицы.' WHERE `id` = 12;
UPDATE `comments` SET `text` = 'Помогло с очисткой данных, но временные ряды всё ещё сложные.' WHERE `id` = 13;
UPDATE `comments` SET `text` = 'Матрица ошибок наконец перестала быть страшной картинкой.' WHERE `id` = 14;
UPDATE `comments` SET `text` = 'Миграции и ORM стали понятнее, но хочется больше про тесты.' WHERE `id` = 15;
UPDATE `comments` SET `text` = 'Хороший курс для первого сайта на Python, спасибо.' WHERE `id` = 16;
UPDATE `comments` SET `text` = 'Документация OpenAPI генерируется сама — это выглядит как магия.' WHERE `id` = 17;
UPDATE `comments` SET `text` = 'Коллекции и generics разобраны лучше, чем в учебнике.' WHERE `id` = 18;
UPDATE `comments` SET `text` = 'Подскажите, какой проект лучше сделать после курса для портфолио?' WHERE `id` = 19;
UPDATE `comments` SET `text` = 'Тесты с Spring Boot дались тяжело, но примеры помогают.' WHERE `id` = 20;
UPDATE `comments` SET `text` = 'LINQ и асинхронность объяснены очень практично.' WHERE `id` = 21;
UPDATE `comments` SET `text` = 'Хотелось бы больше про WPF и работу с изображениями.' WHERE `id` = 22;
UPDATE `comments` SET `text` = 'Коллизии и камера — самые полезные уроки, спасибо.' WHERE `id` = 23;
UPDATE `comments` SET `text` = 'Корутины стали понятнее, но разрешения всё ещё пугают.' WHERE `id` = 24;
UPDATE `comments` SET `text` = 'Хорошая база, особенно для первого мобильного приложения.' WHERE `id` = 25;
UPDATE `comments` SET `text` = 'SwiftUI приятно удивил, но Xcode требует терпения.' WHERE `id` = 26;
UPDATE `comments` SET `text` = 'Планы запросов — лучший блок курса, сразу видно эффект индексов.' WHERE `id` = 27;
UPDATE `comments` SET `text` = 'А будет продолжение про партиционирование и репликацию?' WHERE `id` = 28;
UPDATE `comments` SET `text` = 'Агрегации в MongoDB оказались логичнее, чем ожидал.' WHERE `id` = 29;
UPDATE `comments` SET `text` = 'TTL и инвалидация кеша — то, что нужно знать перед продакшеном.' WHERE `id` = 30;
UPDATE `comments` SET `text` = 'Интересно было бы посмотреть на сравнение с Memcached.' WHERE `id` = 31;
UPDATE `comments` SET `text` = 'Настройка SSH и systemd наконец стала понятной.' WHERE `id` = 32;
UPDATE `comments` SET `text` = 'DNS и порты объяснены так, что больше не приходится гадать.' WHERE `id` = 33;
UPDATE `comments` SET `text` = 'Помогло разобраться, почему приложение не открывалось снаружи.' WHERE `id` = 34;
UPDATE `comments` SET `text` = 'Блок про XSS и права доступа стоит пройти каждому разработчику.' WHERE `id` = 35;
UPDATE `comments` SET `text` = 'Автолейаут и варианты компонентов экономят кучу времени.' WHERE `id` = 36;
UPDATE `comments` SET `text` = 'Подскажите, как лучше передавать токены разработчикам?' WHERE `id` = 37;
UPDATE `comments` SET `text` = 'Когорты и воронки наконец сложились в понятную картину.' WHERE `id` = 38;
UPDATE `comments` SET `text` = 'Хотелось бы больше про A/B-тесты и размер выборки.' WHERE `id` = 39;
UPDATE `comments` SET `text` = 'Декомпозиция задач — самый практичный урок курса.' WHERE `id` = 40;
UPDATE `comments` SET `text` = 'Теперь читаю документацию без переводчика, пусть и медленно.' WHERE `id` = 41;
UPDATE `comments` SET `text` = 'Помогли шаблоны для issue и комментариев к pull request.' WHERE `id` = 42;
UPDATE `comments` SET `text` = 'Задачи на графы объяснены лучше, чем в трёх других курсах.' WHERE `id` = 43;

-- Отзывы на третий проект student1.
INSERT INTO `reviews` (`project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (33,1,5,5,4,5,5,'Приложение получилось аккуратным: заметки, теги и поиск работают предсказуемо. Особенно понравилась тёмная тема и горячие клавиши.',0,'2026-12-03 13:00:00.000000','2026-12-03 13:30:00.000000')
ON DUPLICATE KEY UPDATE
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (33,2,4,5,4,4,5,'Хорошая учебная работа: видно продуманный сценарий ежедневного использования. Стоит добавить синхронизацию и экспорт в Markdown.',0,'2026-12-03 13:10:00.000000','2026-12-03 13:40:00.000000')
ON DUPLICATE KEY UPDATE
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `reviews` (`project_id`, `author_id`, `task_and_relevance_score`, `technical_implementation_score`, `interface_and_usability_score`, `performance_and_demo_score`, `documentation_and_presentation_score`, `text`, `is_hidden`, `created_at`, `updated_at`) VALUES (33,3,4,4,5,4,4,'Понятная структура и приятный интерфейс. Пустые состояния и восстановление после сбоя сделаны лучше, чем в большинстве учебных проектов.',0,'2026-12-03 13:20:00.000000','2026-12-03 13:50:00.000000')
ON DUPLICATE KEY UPDATE
    `task_and_relevance_score` = VALUES(`task_and_relevance_score`),
    `technical_implementation_score` = VALUES(`technical_implementation_score`),
    `interface_and_usability_score` = VALUES(`interface_and_usability_score`),
    `performance_and_demo_score` = VALUES(`performance_and_demo_score`),
    `documentation_and_presentation_score` = VALUES(`documentation_and_presentation_score`),
    `text` = VALUES(`text`),
    `is_hidden` = VALUES(`is_hidden`),
    `created_at` = VALUES(`created_at`),
    `updated_at` = VALUES(`updated_at`);

-- Комментарии к третьему проекту student1.
INSERT INTO `comments` (`project_id`, `author_id`, `text`, `is_hidden`, `created_at`)
SELECT 33, 2, 'Понравился поиск по заметкам и аккуратные пустые состояния.', 0, '2026-12-03 14:00:00.000000' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `comments` WHERE `project_id` = 33 AND `author_id` = 2);
INSERT INTO `comments` (`project_id`, `author_id`, `text`, `is_hidden`, `created_at`)
SELECT 33, 3, 'Стоит добавить экспорт и синхронизацию, но основа уже удобная.', 0, '2026-12-03 14:10:00.000000' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `comments` WHERE `project_id` = 33 AND `author_id` = 3);

-- Закладка student1 на новый проект.
INSERT INTO `bookmarks` (`user_id`, `project_id`, `created_at`)
SELECT 4, 33, '2026-12-03 15:00:00' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `bookmarks` WHERE `user_id` = 4 AND `project_id` = 33);

COMMIT;
