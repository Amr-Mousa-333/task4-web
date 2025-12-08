CREATE DATABASE Digital_Library;
use Digital_Library;

CREATE TABLE [Admin] (
    [Id] INT IDENTITY(1,1) PRIMARY KEY,
    [FirstName] VARCHAR(25) NOT NULL,
    [LastName] VARCHAR(25) NOT NULL,
    [Email] VARCHAR(30) NOT NULL,
    [Password] VARCHAR(100) NOT NULL
);

CREATE TABLE [Authors] (
    [Id] INT IDENTITY(1,1),
    [Name] VARCHAR(25) NOT NULL,
    CONSTRAINT [authors_pk] PRIMARY KEY ([Id])
);

CREATE TABLE [Categories] (
    [Id] INT IDENTITY(1,1),
    [Name] VARCHAR(255) NOT NULL,
    CONSTRAINT [categories_pk] PRIMARY KEY ([Id])
);

CREATE TABLE [Books] (
    [Id] INT IDENTITY(1,1),
    [Title] VARCHAR(50) NOT NULL,
    [AuthorId] INT NOT NULL,
    [Description] VARCHAR(MAX) NOT NULL,
    [CategoryId] INT NOT NULL,
    [Cover] VARCHAR(50) NOT NULL,
    [File] VARCHAR(255) NOT NULL,
    CONSTRAINT [books_pk] PRIMARY KEY ([Id]),
    CONSTRAINT [fk_books_author] FOREIGN KEY ([AuthorId])
        REFERENCES [Authors]([Id])
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT [fk_books_category] FOREIGN KEY ([CategoryId])
        REFERENCES [Categories]([Id])
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE [Comments] (
    [Id] INT IDENTITY(1,1) PRIMARY KEY,
    [BookId] INT NOT NULL,
    [UserName] VARCHAR(255) NOT NULL,
    [CommentText] VARCHAR(MAX) NOT NULL,
    [CreatedAt] DATETIME DEFAULT GETDATE(),
    FOREIGN KEY ([BookId]) REFERENCES [Books]([Id])
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
