PRAGMA foreign_keys = ON;

/* DROP TABLE IF EXISTS Author; */
/* DROP TABLE IF EXISTS Article;  */
/* DROP TABLE IF EXISTS Category; */
/* DROP TABLE IF EXISTS ArticleWriter; */
/* DROP TABLE IF EXISTS Art-Cat; */ 

/* CREATE TABLE Author (
    AuthorID INTEGER PRIMARY KEY,
    authorName TEXT NOT NULL
); */


/* CREATE TABLE Article (
    ArticleID INTEGER PRIMARY KEY, 
    ArticleTitle TEXT NOT NULL
); */

/* CREATE TABLE Category (
    CategoryID INTEGER PRIMARY KEY,
    CategoryName TEXT NOT NULL
);  */

/* CREATE TABLE ArticleWriters (
    AuthorID INTEGER NOT NULL REFERENCES Author(AuthorID),
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID)
); */

/* CREATE TABLE Art_Cat (
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    CategoryID INTEGER NOT NULL REFERENCES Article(ArtidleID)
); */
