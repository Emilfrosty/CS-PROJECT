package com.example.demo;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Instant;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
//import java.util.ArrayList;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Repository
public class SqliteArticleRepository implements ArticleRepository {
    private final JdbcClient db;

    public SqliteArticleRepository(JdbcClient db) {
        this.db = db;
    }

    @Override
    public Optional<Article> findById(int articleId) {
        return db.sql("""
                SELECT ar.articleID, ar.title, ar.description, ar.content, ar.publishedAt,
                       au.authorID, au.firstName, au.lastName, ac.categoryID
                FROM Article ar
                LEFT JOIN ArticleWriters aw ON aw.articleID = ar.articleID
                LEFT JOIN Author au ON au.authorID = aw.authorID
                LEFT JOIN Art_Cat ac ON ac.articleID = ar.articleID
                WHERE ar.articleID = :id
                ORDER BY au.authorID, ac.categoryID
                """)
                .param("id", articleId)
                .query(this::readArticle);
    }

    
    private Optional<Article> readArticle(ResultSet rows) throws SQLException {
        if (!rows.next()) {
            return Optional.empty();
        }

        int articleId = rows.getInt("articleID");
        String title = rows.getString("title");
        String description = rows.getString("description");
        String content = rows.getString("content");
        String publishedAt = rows.getString("publishedAt");

        Set<Author> authors = new LinkedHashSet<>();
        Set<Integer> categoryIds = new LinkedHashSet<>();

        // List<Author> authors = new ArrayList<>();
        // List<Integer> categoryIds = new ArrayList<>();

        do {
            int authorId = rows.getInt("authorID");
            if (!rows.wasNull()) {
                authors.add(new Author(authorId, rows.getString("firstName"),
                        rows.getString("lastName")));
            }

            int categoryId = rows.getInt("categoryID");
            if (!rows.wasNull()) {
                categoryIds.add(categoryId);
            }
        } while (rows.next());

        return Optional.of(new Article(articleId, title, description, content,
                List.copyOf(authors), List.copyOf(categoryIds), publishedAt));
    }

    @Override
    @Transactional
    public int create(CreateArticle input) {
        if (input.title() == null || input.title().isBlank()
                || input.content() == null || input.content().isBlank()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Artiklen skal have en titel og en tekst.");
        }

        int articleId = db.sql("""
                INSERT INTO Article (title, description, content, publishedAt)
                VALUES (:title, :description, :content, :publishedAt)
                RETURNING articleID
                """)
                .param("title", input.title())
                .param("description", input.description())
                .param("content", input.content())
                .param("publishedAt", Instant.now().toString())
                .query(Integer.class)
                .single();

        addAuthors(articleId, input.authorIds());
        addCategories(articleId, input.categoryIds());
        return articleId;
    }

    private void addAuthors(int articleId, List<Integer> authorIds) {
        if (authorIds == null || authorIds.isEmpty()) {
            return;
        }

        Set<Integer> ids = new HashSet<>(authorIds);
        int inserted = db.sql("""
                INSERT INTO ArticleWriters (articleID, authorID)
                SELECT :articleId, authorID FROM Author
                WHERE authorID IN (:ids)
                """)
                .param("articleId", articleId)
                .param("ids", ids)
                .update();

        if (inserted != ids.size()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Mindst ét forfatter-ID findes ikke.");
        }
    }

    private void addCategories(int articleId, List<Integer> categoryIds) {
        if (categoryIds == null || categoryIds.isEmpty()) {
            return;
        }

        Set<Integer> ids = new HashSet<>(categoryIds);
        int inserted = db.sql("""
                INSERT INTO Art_Cat (articleID, categoryID)
                SELECT :articleId, categoryID FROM Category
                WHERE categoryID IN (:ids)
                """)
                .param("articleId", articleId)
                .param("ids", ids)
                .update();

        if (inserted != ids.size()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Mindst ét kategori-ID findes ikke.");
        }
    }

    @Override
    @Transactional
    public boolean deleteById(int articleId) {
        db.sql("DELETE FROM ArticleWriters WHERE articleID = :id")
                .param("id", articleId)
                .update();

        db.sql("DELETE FROM Art_Cat WHERE articleID = :id")
                .param("id", articleId)
                .update();

        int deleted = db.sql("DELETE FROM Article WHERE articleID = :id")
                .param("id", articleId)
                .update();

        return deleted == 1;
    }

    @Override
    public List<Integer> findAllIds() {
        return db.sql("""
                SELECT ar.articleID
                FROM Article ar
                ORDER BY ar.articleID ASC
                """)
                .query(Integer.class)
                .list();
    }
}
