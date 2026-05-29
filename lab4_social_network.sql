

USE VMPTF;
GO

-- Таблиця користувачів
CREATE TABLE Users (
    id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    created_at DATETIME DEFAULT GETDATE()
);

-- Таблиця друзів
CREATE TABLE Friends (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    friend_id INT NOT NULL,

    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES Users(id),

    CONSTRAINT fk_friend
        FOREIGN KEY (friend_id)
        REFERENCES Users(id),

    CONSTRAINT unique_friendship
        UNIQUE(user_id, friend_id)
);

-- Таблиця постів
CREATE TABLE Posts (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NOT NULL,
    content VARCHAR(MAX) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_post_user
        FOREIGN KEY (user_id)
        REFERENCES Users(id)
        ON DELETE CASCADE
);

-- Таблиця коментарів
CREATE TABLE Comments (
    id INT PRIMARY KEY IDENTITY(1,1),
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text VARCHAR(MAX) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_comment_post
        FOREIGN KEY (post_id)
        REFERENCES Posts(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_comment_user
        FOREIGN KEY (user_id)
        REFERENCES Users(id)
);

-- Таблиця лайків
CREATE TABLE Likes (
    id INT PRIMARY KEY IDENTITY(1,1),
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_like_post
        FOREIGN KEY (post_id)
        REFERENCES Posts(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_like_user
        FOREIGN KEY (user_id)
        REFERENCES Users(id),

    CONSTRAINT unique_like
        UNIQUE(post_id, user_id)
);

-- Тестові дані
INSERT INTO Users (username, email)
VALUES
('Polina', 'polina@gmail.com'),
('Anna', 'anna@gmail.com'),
('Max', 'max@gmail.com');

INSERT INTO Friends (user_id, friend_id)
VALUES
(1,2),
(1,3);

INSERT INTO Posts (user_id, content)
VALUES
(1,'Мій перший пост'),
(2,'Привіт усім!'),
(3,'Сьогодні гарний день');

INSERT INTO Comments (post_id, user_id, comment_text)
VALUES
(1,2,'Класний пост!'),
(2,1,'Дякую!'),
(3,2,'Згоден');

INSERT INTO Likes (post_id, user_id)
VALUES
(1,2),
(1,3),
(2,1);