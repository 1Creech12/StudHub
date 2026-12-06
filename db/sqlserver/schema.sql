IF DB_ID(N'StudHub') IS NULL
    CREATE DATABASE StudHub;
GO

USE StudHub;
GO

CREATE TABLE users (
    id INT IDENTITY(1,1) NOT NULL,
    login NVARCHAR(32) NOT NULL,
    password_hash NVARCHAR(100) NOT NULL,
    name NVARCHAR(60) NOT NULL,
    first_name NVARCHAR(60) NULL,
    middle_name NVARCHAR(60) NULL,
    surname NVARCHAR(60) NULL,
    role NVARCHAR(16) NOT NULL,
    avatar_url NVARCHAR(500) NULL,
    bio NVARCHAR(500) NULL,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_users_created_at DEFAULT SYSUTCDATETIME(),
    is_blocked BIT NOT NULL CONSTRAINT DF_users_is_blocked DEFAULT 0,
    must_change_password BIT NOT NULL CONSTRAINT DF_users_must_change_password DEFAULT 0,
    CONSTRAINT PK_users PRIMARY KEY (id),
    CONSTRAINT UQ_users_login UNIQUE (login),
    CONSTRAINT CK_users_login CHECK (LEN(login) BETWEEN 3 AND 32),
    CONSTRAINT CK_users_name CHECK (LEN(name) BETWEEN 2 AND 60),
    CONSTRAINT CK_users_role CHECK (role IN (N'Student', N'Teacher', N'Admin'))
);
GO

CREATE TABLE tags (
    id INT IDENTITY(1,1) NOT NULL,
    name NVARCHAR(40) NOT NULL,
    slug NVARCHAR(60) NOT NULL,
    group_name NVARCHAR(16) NOT NULL CONSTRAINT DF_tags_group_name DEFAULT 'general',
    CONSTRAINT PK_tags PRIMARY KEY (id),
    CONSTRAINT UQ_tags_name UNIQUE (name),
    CONSTRAINT UQ_tags_slug UNIQUE (slug),
    CONSTRAINT CK_tags_name CHECK (LEN(name) BETWEEN 2 AND 40),
    CONSTRAINT CK_tags_slug CHECK (LEN(slug) BETWEEN 2 AND 60),
    CONSTRAINT CK_tags_group_name CHECK (group_name IN ('general', 'category', 'app_type'))
);
GO

CREATE TABLE projects (
    id INT IDENTITY(1,1) NOT NULL,
    title NVARCHAR(80) NOT NULL,
    slug NVARCHAR(120) NOT NULL,
    short_description NVARCHAR(160) NOT NULL,
    full_description NVARCHAR(MAX) NOT NULL,
    cover_image VARBINARY(MAX) NULL,
    author_id INT NOT NULL,
    is_verified BIT NOT NULL CONSTRAINT DF_projects_is_verified DEFAULT 0,
    is_deleted BIT NOT NULL CONSTRAINT DF_projects_is_deleted DEFAULT 0,
    rating FLOAT NOT NULL CONSTRAINT DF_projects_rating DEFAULT 0,
    reviews_count INT NOT NULL CONSTRAINT DF_projects_reviews_count DEFAULT 0,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_projects_created_at DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2 NOT NULL CONSTRAINT DF_projects_updated_at DEFAULT SYSUTCDATETIME(),
    category NVARCHAR(16) NOT NULL,
    app_type NVARCHAR(16) NULL,
    CONSTRAINT PK_projects PRIMARY KEY (id),
    CONSTRAINT UQ_projects_slug UNIQUE (slug),
    CONSTRAINT CK_projects_title CHECK (LEN(title) BETWEEN 3 AND 80),
    CONSTRAINT CK_projects_short_description CHECK (LEN(short_description) BETWEEN 20 AND 160),
    CONSTRAINT CK_projects_full_description CHECK (LEN(full_description) <= 20000),
    CONSTRAINT CK_projects_rating CHECK (rating BETWEEN 0 AND 5),
    CONSTRAINT CK_projects_reviews_count CHECK (reviews_count >= 0),
    CONSTRAINT CK_projects_category CHECK (category IN ('rpo', 'kgid', 'epk')),
    CONSTRAINT CK_projects_app_type CHECK (app_type IN ('', 'mobile', 'web', 'desktop')),
    CONSTRAINT FK_projects_users FOREIGN KEY (author_id) REFERENCES users (id) ON DELETE NO ACTION
);
GO

CREATE TABLE project_links (
    id INT IDENTITY(1,1) NOT NULL,
    project_id INT NOT NULL,
    title NVARCHAR(60) NOT NULL,
    url NVARCHAR(500) NOT NULL,
    CONSTRAINT PK_project_links PRIMARY KEY (id),
    CONSTRAINT CK_project_links_title CHECK (LEN(title) BETWEEN 2 AND 60),
    CONSTRAINT CK_project_links_url CHECK (LEN(url) BETWEEN 10 AND 500),
    CONSTRAINT FK_project_links_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);
GO

CREATE TABLE project_tags (
    project_id INT NOT NULL,
    tag_id INT NOT NULL,
    CONSTRAINT PK_project_tags PRIMARY KEY (project_id, tag_id),
    CONSTRAINT FK_project_tags_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE,
    CONSTRAINT FK_project_tags_tags FOREIGN KEY (tag_id) REFERENCES tags (id) ON DELETE CASCADE
);
GO

CREATE TABLE reviews (
    id INT IDENTITY(1,1) NOT NULL,
    project_id INT NOT NULL,
    author_id INT NOT NULL,
    task_and_relevance_score INT NOT NULL,
    technical_implementation_score INT NOT NULL,
    interface_and_usability_score INT NOT NULL,
    performance_and_demo_score INT NOT NULL,
    documentation_and_presentation_score INT NOT NULL,
    [text] NVARCHAR(4000) NOT NULL,
    is_hidden BIT NOT NULL CONSTRAINT DF_reviews_is_hidden DEFAULT 0,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_reviews_created_at DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2 NOT NULL CONSTRAINT DF_reviews_updated_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_reviews PRIMARY KEY (id),
    CONSTRAINT UQ_reviews_project_author UNIQUE (project_id, author_id),
    CONSTRAINT CK_reviews_text CHECK (LEN([text]) BETWEEN 20 AND 4000),
    CONSTRAINT CK_reviews_scores CHECK (
        task_and_relevance_score BETWEEN 1 AND 5
        AND technical_implementation_score BETWEEN 1 AND 5
        AND interface_and_usability_score BETWEEN 1 AND 5
        AND performance_and_demo_score BETWEEN 1 AND 5
        AND documentation_and_presentation_score BETWEEN 1 AND 5
    ),
    CONSTRAINT FK_reviews_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE,
    CONSTRAINT FK_reviews_users FOREIGN KEY (author_id) REFERENCES users (id) ON DELETE CASCADE
);
GO

CREATE TABLE comments (
    id INT IDENTITY(1,1) NOT NULL,
    project_id INT NOT NULL,
    author_id INT NOT NULL,
    [text] NVARCHAR(MAX) NOT NULL,
    is_hidden BIT NOT NULL CONSTRAINT DF_comments_is_hidden DEFAULT 0,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_comments_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_comments PRIMARY KEY (id),
    CONSTRAINT CK_comments_text CHECK (LEN([text]) BETWEEN 1 AND 10000),
    CONSTRAINT FK_comments_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE,
    CONSTRAINT FK_comments_users FOREIGN KEY (author_id) REFERENCES users (id) ON DELETE CASCADE
);
GO

CREATE TABLE favorites (
    user_id INT NOT NULL,
    project_id INT NOT NULL,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_favorites_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_favorites PRIMARY KEY (user_id, project_id),
    CONSTRAINT FK_favorites_users FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT FK_favorites_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);
GO
CREATE TABLE bookmarks (
    user_id INT NOT NULL,
    project_id INT NOT NULL,
    created_at DATETIME2 NOT NULL CONSTRAINT DF_bookmarks_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_bookmarks PRIMARY KEY (user_id, project_id),
    CONSTRAINT FK_bookmarks_users FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT FK_bookmarks_projects FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);
GO

-- Не больше 8 закладок на пользователя.
CREATE TRIGGER trg_bookmarks_limit
ON bookmarks
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM bookmarks
        GROUP BY user_id
        HAVING COUNT(*) > 8
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, N'Нельзя добавить больше 8 закладок', 1;
    END
END;
GO

CREATE INDEX IX_projects_author_id ON projects (author_id);
CREATE INDEX IX_project_links_project_id ON project_links (project_id);
CREATE INDEX IX_project_tags_tag_id ON project_tags (tag_id);
CREATE INDEX IX_reviews_author_id ON reviews (author_id);
CREATE INDEX IX_comments_project_id_created_at ON comments (project_id, created_at);
CREATE INDEX IX_comments_author_id ON comments (author_id);
CREATE INDEX IX_bookmarks_project_id ON bookmarks (project_id);
CREATE INDEX IX_favorites_project_id ON favorites (project_id);
GO
