-- Демо-данные витрины StudHub: пользователи-авторы и проекты.
-- Выполнять ПОСЛЕ db/seed/01_admin.sql: проекты ссылаются на admin (id = 1).
--
-- Скрипт идемпотентен: повторный запуск обновляет строки по id.
-- Запуск:
--   Get-Content db/seed/02_demo_data.sql | docker exec -i studhub-mysql mysql -ustudhub -pstudhub studhub
--
-- Пароль демо-пользователей: password (BCrypt-хеш-заглушка).

SET NAMES utf8mb4;

START TRANSACTION;

INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (2,'ivan_petrov','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Иван Петров','Teacher',NULL,'Преподаватель Python','2026-12-01 18:44:17.000000',0,0)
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
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (3,'maria_s','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Мария Смирнова','Teacher',NULL,'Дизайнер и преподаватель','2026-12-01 18:44:17.000000',0,0)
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
INSERT INTO `users` (`id`, `login`, `password_hash`, `name`, `role`, `avatar_url`, `bio`, `created_at`, `is_blocked`, `must_change_password`) VALUES (4,'student1','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Алексей Кузнецов','Student',NULL,NULL,'2026-12-01 18:44:17.000000',0,0)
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

INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (1,'HTML и CSS с нуля','html-css-basics','Создайте первую страницу и сверстайте её по макету.','Основы HTML-тегов, CSS-селекторов, блочной модели и Flexbox. Практика на реальном макете лендинга.',NULL,3,1,0,4.6,210,'2026-10-12 18:46:33.000000','2026-11-26 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (2,'Адаптивная верстка','responsive-layout','Научитесь верстать сайты под любые экраны.','Media-запросы, мобильный-first подход, Grid, контейнерные запросы и типичные ошибки адаптива.',NULL,3,1,0,4.4,98,'2026-10-14 18:46:33.000000','2026-11-27 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (3,'React для начинающих','react-for-beginners','Компоненты, хуки и состояние приложения.','JSX, props, state, useEffect, работа с формами и маршрутизация. В финале — SPA-приложение.',NULL,2,1,0,4.7,156,'2026-10-16 18:46:33.000000','2026-11-28 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (4,'Node.js и Express','nodejs-express','Создайте REST API на JavaScript.','Event loop, модули, middleware, роутинг, работа с БД и обработка ошибок в Express.',NULL,2,1,0,4.3,74,'2026-10-18 18:46:33.000000','2026-11-25 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (5,'TypeScript на практике','typescript-in-practice','Типизация, которая реально помогает.','Типы, интерфейсы, дженерики, утилитарные типы и постепенный переход с JavaScript. Курс на модерации.',NULL,2,0,0,0,0,'2026-10-20 18:46:33.000000','2026-10-20 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (6,'Git и GitHub','git-github','Ветки, коммиты и командная работа.','Основы Git, merge и rebase, разрешение конфликтов, pull request и code review.',NULL,1,1,0,4.9,320,'2026-10-22 18:46:33.000000','2026-11-29 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (7,'Docker для разработчиков','docker-for-developers','Контейнеры без боли.','Образы, контейнеры, Dockerfile, volumes, docker compose и деплой приложения.',NULL,2,1,0,4.5,63,'2026-10-24 18:46:33.000000','2026-11-24 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (8,'Python для анализа данных','python-data-analysis','От таблиц Excel к настоящему анализу.','Загрузка данных, очистка, агрегация, визуализация и первые выводы на реальных датасетах. Курс снят с публикации.',NULL,2,1,1,4.2,51,'2026-10-26 18:46:33.000000','2026-11-19 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (9,'Pandas и NumPy','pandas-numpy','Главные библиотеки для работы с данными.','Series и DataFrame, индексация, группировки, join и векторизованные вычисления.',NULL,2,1,0,4.6,88,'2026-10-28 18:46:33.000000','2026-11-28 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (10,'Машинное обучение с нуля','machine-learning-basics','Регрессия, классификация и кластеризация.','Подготовка признаков, обучение моделей, метрики качества и переобучение. Практика на sklearn.',NULL,2,1,0,4.8,140,'2026-10-30 18:46:33.000000','2026-11-30 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (11,'Django: веб-разработка','django-web-development','Полноценный сайт на Python.','Модели, ORM, представления, шаблоны, админка, формы и аутентификация.',NULL,3,1,0,4.4,67,'2026-11-01 18:46:33.000000','2026-11-26 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (12,'FastAPI: API за час','fastapi-quickstart','Быстрый современный API на Python.','Pydantic-схемы, зависимости, асинхронность, документация и тестирование. Курс на модерации.',NULL,2,0,0,0,0,'2026-11-03 18:46:33.000000','2026-11-03 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (13,'Java с нуля','java-basics','Синтаксис и ООП на практике.','Переменные, классы, наследование, коллекции, исключения и первые консольные приложения.',NULL,3,1,0,4.1,45,'2026-11-05 18:46:33.000000','2026-11-27 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (14,'Spring Boot','spring-boot','Бэкенд на Java для реальных проектов.','REST-контроллеры, JPA, валидация, безопасность и конфигурация приложения.',NULL,2,1,0,4.5,59,'2026-11-07 18:46:33.000000','2026-11-29 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (15,'C# и .NET','csharp-dotnet','Разработка приложений на платформе .NET.','Типы, LINQ, async/await, ASP.NET Core и работа с базами данных.',NULL,3,1,0,4.3,38,'2026-11-09 18:46:33.000000','2026-11-25 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (16,'Unity: игры с нуля','unity-game-dev','Создайте свою первую игру.','Сцены, префабы, физика, скрипты на C# и публикация проекта.',NULL,1,1,0,4.7,112,'2026-11-11 18:46:33.000000','2026-11-28 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (17,'Android на Kotlin','android-kotlin','Мобильная разработка под Android.','Activity, Compose, навигация, работа с сетью и локальным хранилищем. Курс на модерации.',NULL,2,0,0,0,0,'2026-11-13 18:46:33.000000','2026-11-13 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (18,'iOS на Swift','ios-swift','Приложения для iPhone и iPad.','SwiftUI, навигация, работа с API, хранение данных и публикация в App Store.',NULL,3,1,0,4.2,29,'2026-11-15 18:46:33.000000','2026-11-26 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (19,'PostgreSQL: продвинутый SQL','postgresql-advanced','Индексы, планы и оптимизация запросов.','EXPLAIN, индексы, оконные функции, CTE, транзакции и уровни изоляции.',NULL,2,1,0,4.8,94,'2026-11-17 18:46:33.000000','2026-11-30 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (20,'MongoDB','mongodb-basics','Документная база данных на практике.','Коллекции, документы, запросы, агрегации и моделирование данных.',NULL,3,1,0,4,33,'2026-11-18 18:46:33.000000','2026-11-27 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (21,'Redis','redis-caching','Кэширование и быстрые структуры данных.','Строки, списки, хеши, TTL, pub/sub и кэширование запросов.',NULL,2,1,0,4.4,27,'2026-11-19 18:46:33.000000','2026-11-29 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (22,'Linux для начинающих','linux-basics','Терминал, файлы и процессы.','Команды, права доступа, пакеты, процессы, systemd и основы администрирования.',NULL,1,1,0,4.9,180,'2026-11-20 18:46:33.000000','2026-11-30 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (23,'Сети и TCP/IP','networking-tcp-ip','Как данные путешествуют по сети.','Модель OSI, IP-адресация, DNS, TCP/UDP, маршрутизация и диагностика.',NULL,2,1,0,4.5,76,'2026-11-21 18:46:33.000000','2026-11-28 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (24,'Кибербезопасность','cybersecurity-basics','Базовые принципы защиты систем.','Уязвимости, аутентификация, шифрование, OWASP Top 10 и безопасная разработка. Курс на модерации.',NULL,3,0,0,0,0,'2026-11-22 18:46:33.000000','2026-11-22 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (25,'Figma: продвинутый уровень','figma-advanced','Компоненты, варианты и автолейаут.','Дизайн-система, переменные, интерактивные прототипы и передача макетов в разработку.',NULL,3,1,0,4.6,102,'2026-11-23 18:46:33.000000','2026-11-29 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (26,'UX/UI дизайн','ux-ui-design','От исследования до готового интерфейса.','Пользовательские сценарии, wireframes, визуальный стиль и тестирование гипотез. Курс снят с публикации.',NULL,3,1,1,4.3,64,'2026-11-24 18:46:33.000000','2026-11-25 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (27,'Продуктовая аналитика','product-analytics','Метрики, воронки и A/B-тесты.','Выбор метрик, дашборды, когортный анализ и корректная интерпретация экспериментов.',NULL,1,1,0,4.4,48,'2026-11-25 18:46:33.000000','2026-11-30 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (28,'Управление проектами','project-management','От идеи до релиза в срок.','Scrum, Kanban, планирование, риски и коммуникация с командой.',NULL,1,1,0,4.1,36,'2026-11-26 18:46:33.000000','2026-11-29 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (29,'Технический английский','tech-english','Английский для разработчиков.','Документация, code review, письменная коммуникация и разговорные конструкции. Курс на модерации.',NULL,3,0,0,0,0,'2026-11-27 18:46:33.000000','2026-11-27 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
INSERT INTO `projects` (`id`, `title`, `slug`, `short_description`, `full_description`, `cover_image`, `author_id`, `is_verified`, `is_deleted`, `rating`, `reviews_count`, `created_at`, `updated_at`) VALUES (30,'Алгоритмы и структуры данных','algorithms-data-structures','Подготовка к собеседованиям.','Сложность O(n), массивы, связные списки, деревья, графы и динамическое программирование.',NULL,2,1,0,4.9,205,'2026-11-28 18:46:33.000000','2026-11-30 18:46:33.000000')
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
    `updated_at` = VALUES(`updated_at`);
COMMIT;
