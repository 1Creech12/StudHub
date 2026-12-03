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
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (2,'ivan_petrov','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Иван Петров','Teacher',NULL,'Преподаватель Python','2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
    `role` = VALUES(`role`),
    `avatar_url` = VALUES(`avatar_url`),
    `bio` = VALUES(`bio`),
    `created_at` = VALUES(`created_at`),
    `is_blocked` = VALUES(`is_blocked`),
    `must_change_password` = VALUES(`must_change_password`);
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (3,'maria_s','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Мария Смирнова','Teacher',NULL,'Дизайнер и преподаватель','2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
    `role` = VALUES(`role`),
    `avatar_url` = VALUES(`avatar_url`),
    `bio` = VALUES(`bio`),
    `created_at` = VALUES(`created_at`),
    `is_blocked` = VALUES(`is_blocked`),
    `must_change_password` = VALUES(`must_change_password`);
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (4,'student1','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Алексей Кузнецов','Student',NULL,NULL,'2026-12-01 18:44:17.000000',0,0)
ON DUPLICATE KEY UPDATE
    `login` = VALUES(`login`),
    `password_hash` = VALUES(`password_hash`),
    `name` = VALUES(`name`),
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

-- Обязательные теги: категория и тип приложения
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

COMMIT;
