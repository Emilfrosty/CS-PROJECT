
/* DROP TABLE IF EXISTS Author; */
/* DROP TABLE IF EXISTS Article;  */
/* DROP TABLE IF EXISTS Category; */
/* DROP TABLE IF EXISTS ArticleWriter; */
/* DROP TABLE IF EXISTS Art-Cat; */ 

/* PRAGMA foreign_keys = ON; */

/* CREATE TABLE Author (
    AuthorID INTEGER PRIMARY KEY,
    firstName TEXT NOT NULL,
    lastName TEXT NOT NULL
); */


/* CREATE TABLE Article (
    ArticleID INTEGER PRIMARY KEY, 
    Title TEXT NOT NULL,
    description NOT NULL,
    content NOT NULL,
    publishedAt NOT NULL
); */

/* CREATE TABLE Category (
    CategoryID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    active BOOLEAN
);  */

/* CREATE TABLE ArticleWriters (
    authorID INTEGER NOT NULL REFERENCES Author(AuthorID),
    articleID INTEGER NOT NULL REFERENCES Article(ArticleID)
); */

/* CREATE TABLE Art_Cat (
    articleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    categoryID INTEGER NOT NULL REFERENCES Article(ArtidleID)
); */


/* INSERT INTO Author (AuthorID, firstName, lastName)
    VALUES 
    (1, "Vittoria", "Traverso");
 */

/* INSERT INTO Article (ArticleID, Title, description, content, publishedAt)
    VALUES 
    (1, 
    "'its like a vacation for the soul': The italian hotel where guests live like monks",
    "Set deep in a protected forest and built atop a 14th-Century hermitage, this mountain retreat doesn't offer wi-fi, TV or mobile reception – which is exactly the point.",
    "https://www.bbc.com/travel/article/20261126-the-italian-hotel-where-guests-live-like-monks",
    "BBC"); */
/* 
INSERT INTO Category (categoryID, Name, active)
    VALUES
    (1, "travel", true); */

/* INSERT INTO ArticleWriters(authorID, articleID)
    VALUES
    (1, 1); */

/* INSERT INTO Art_Cat(articleID, categoryID)
    VALUES 
    (1, 1); */