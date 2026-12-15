package com.example.demo;

import java.util.Optional;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.json.JsonMapper;

@Repository
public class SqliteArticleRepository implements ArticleRepository {
    private final JdbcClient db;
    private final JsonMapper mapper;

    public SqliteArticleRepository(JdbcClient db, JsonMapper mapper) {
        this.db = db;
        this.mapper = mapper;
    }


    @Override
    public Optional<Article> findById(int articleId) {
        return db.sql("""
                SELECT json_object(
                    'articleId', a.articleID,
                    'title', a.title,
                    'description', a.description,
                    'content', a.content,
                    'publishedAt', a.publishedAt,
                    'authors', (
                        SELECT json_group_array(json_object(
                            'authorId', authorID,
                            'firstName', firstName,
                            'lastName', lastName
                        ))
                        FROM (
                            SELECT au.authorID, au.firstName, au.lastName
                            FROM ArticleWriters w
                            JOIN Author au ON au.authorID = w.authorID
                            WHERE w.articleID = a.articleID
                            ORDER BY au.authorID
                        )
                    ),
                    'categoryIds', (
                        SELECT json_group_array(categoryID)
                        FROM (
                            SELECT c.categoryID
                            FROM "Art_Cat" c
                            WHERE c.articleID = a.articleID
                            ORDER BY c.categoryID
                        )
                    )
                )
                FROM Article a
                WHERE a.articleID = :id
                """)
                .param("id", articleId)
                .query(String.class)
                .optional()
                .map(json -> mapper.readValue(json, Article.class));
    }

    @Override
    public int create(CreateArticle input) {
        throw new ResponseStatusException(HttpStatus.NOT_IMPLEMENTED,
                "Oprettelse af artikler i SQLite er endnu ikke implementeret.");
    }
}



















//prøv at lave 1 kald i stedet for 3
/*@Transactional
    public Optional<Article> findById(int articleId) {
        return db.sql("""
                SELECT title, description, content, publishedAt
                FROM Article
                WHERE articleID = :id
                """)
                .param("id", articleId)
                .query(ArticleFields.class)
                .optional()
                .map(row -> new Article(
                        articleId, row.title(), row.description(), row.content(),
                        findAuthors(articleId), findCategoryIds(articleId), row.publishedAt()
                ));
    }

    private List<Author> findAuthors(int articleId) {
        return db.sql("""
                SELECT a.authorID AS authorId, a.firstName, a.lastName
                FROM ArticleWriters AS w
                JOIN Author AS a ON a.authorID = w.authorID
                WHERE w.articleID = :id
                ORDER BY a.authorID
                """)
                .param("id", articleId)
                .query(Author.class)
                .list();
    }

    private List<Integer> findCategoryIds(int articleId) {
        return db.sql("""
                SELECT categoryID
                FROM ArticleCategories
                WHERE articleID = :id
                ORDER BY categoryID
                """)
                .param("id", articleId)
                .query(Integer.class)
                .list();
    }

    private record ArticleFields(String title, String description, String content, String publishedAt) {}
*/