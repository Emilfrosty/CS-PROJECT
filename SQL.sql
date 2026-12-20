/* DROP TABLE IF EXISTS Author; */
/* DROP TABLE IF EXISTS Article;  */
/* DROP TABLE IF EXISTS Category; */
/* DROP TABLE IF EXISTS ArticleWriters; */
/* DROP TABLE IF EXISTS Art_Cat;  */

PRAGMA foreign_keys = ON;

/* CREATE TABLE Author (
    AuthorID INTEGER PRIMARY KEY,
    firstName TEXT NOT NULL,
    lastName TEXT NOT NULL
); */


/* CREATE TABLE Article (
    ArticleID INTEGER PRIMARY KEY, 
    Title TEXT NOT NULL,
    description TEXT NOT NULL,
    content TEXT NOT NULL,
    publishedAt TEXT NOT NULL
);  */

/* CREATE TABLE Category (
    CategoryID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    active BOOLEAN
);  */

/* CREATE TABLE ArticleWriters (
    AuthorID INTEGER NOT NULL REFERENCES Author(AuthorID),
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    PRIMARY KEY (ArticleID, authorID)
    ); */
/* 
CREATE TABLE Art_Cat (
    ArticleID INTEGER NOT NULL REFERENCES Article(ArticleID),
    CategoryID INTEGER NOT NULL REFERENCES Category(CategoryID),
    PRIMARY KEY (ArticleID, CategoryID)
    ); */


/* INSERT INTO Author (AuthorID, firstName, lastName)
    VALUES 
    (1, "John", "Software"),
    (2, "Emil", "Frost"),
    (3, "Mikkel", "Poulsen"),
    (4, "Nova", "Sewerin"); */


/* INSERT INTO Article (ArticleID, Title, description, content, publishedAt)
    VALUES 
    (1, 'Learing to cooperate with imaginary people', 

    'As the demand for dummy data for computer science projects skyrockets, computer scientists find themselves inventing imaginary people for their dummy data',

    'Increasingly, in our modern age, computer scientists find the need to create imaginary people for their test data. In a project group at RUC, three bachelor students have approached this problem by inventing a person called John Software. "Hi, my name is John Software", says the imaginary test person. The RUC students have refused requests for additional comments on this.',

    '2026-4-1'),

    (2, 'The nightmare on Universitsvej: How RUC students find bugs in their code right before the deadline',

    'In these spooky halloween times, RUC students find themselves scared about how they are gonna fix their broken code',

    'There is a myth at Roskilde Unviersity regarding haunted code. As the story goes, if you look into a mirror, and say the words "DROP TABLE" 3 times, all your code will break. A group of non-superstitious RUC students decided to test this myth, but made a grave mistake. "I thought it was a myth" comments Nova Sewerin, one of the group members. "But then suddenly all of our code broke!"',

    '2026-10-31'),

    (3, 'The art of building a news website',

    'A database, REST API and frontend: how to integrate all 3 components of a news website',
    
    'The way to integrate all these 3 components is quite simple. You make a database, you code an API and you code your frontend. Simple.',

    '2026-12-3'); */


 /* INSERT INTO Category (categoryID, Name, active)
    VALUES
    (1, "Psychology", true),
    (2, "Computer science", false);  */ 

/* INSERT INTO ArticleWriters(authorID, articleID)
    VALUES
    (1,1),
    (2,1),
    (3,2),
    (4,2),
    (2,3),
    (3,3),
    (4,3); */

/* INSERT INTO Art_Cat(ArticleID, CategoryID)
    VALUES 
    (1,1),
    (1,2),
    (2,2),
    (3,2); */