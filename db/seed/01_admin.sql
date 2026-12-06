-- Первый администратор StudHub.
-- Выполнять ПОСЛЕ `dotnet ef database update`.
--
-- Логин:  admin
-- Пароль: admin12345
-- При первом входе приложение потребует сменить пароль.
--
-- Пароль хранится только как BCrypt-хеш (ФТ-3).
-- Чтобы выпустить свой хеш: dotnet run --project tools/... либо любой BCrypt-генератор.

INSERT INTO users (login, password_hash, name, first_name, middle_name, surname, role, created_at, is_blocked, must_change_password)
SELECT 'admin',
       '$2a$11$C7TdSH6BkWp9z9xgazau5eP3v/VPXaQvulGDK8uxtKDv4m8CASzQC',
       'Администратор',
       NULL,
       NULL,
       NULL,
       'Admin',
       UTC_TIMESTAMP(),
       0,
       1
WHERE NOT EXISTS (SELECT 1 FROM users WHERE login = 'admin');

UPDATE users
SET first_name = NULL,
    middle_name = NULL,
    surname = NULL
WHERE login = 'admin';
