package com.example.demo;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.client.RestClient;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class ArticlePostTest {
    @LocalServerPort
    private int port;

    @Autowired
    private JdbcClient db;

    @Test
    void postArticleToSqlite() {
        String database = db.sql("SELECT file FROM pragma_database_list WHERE name = 'main'")
                .query(String.class).single();
        assertFalse(database.isBlank(), "Tjek spring.datasource.url. Testen kræver en SQLite-fil.");
        System.out.println("SQLite-fil = " + database);

        List<Integer> authorIds = List.of(1, 2);
        List<Integer> categoryIds = List.of(1, 2);

        CreateArticle input = new CreateArticle(
                "Testartikel fra JUnit",
                "Vi tester oprettelse af en artikel.",
                "Denne artikel blev sendt til API'et uden en hjemmeside.",
                authorIds,
                categoryIds
        );

        RestClient client = RestClient.create("http://127.0.0.1:" + port);
        ResponseEntity<CreatedArticle> response = client.post()
                .uri("/api/articles")
                .contentType(MediaType.APPLICATION_JSON)
                .body(input)
                .retrieve()
                .toEntity(CreatedArticle.class);

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
        assertNotNull(response.getBody());
        int articleId = response.getBody().articleId();
        System.out.println("POST /api/articles -> " + response.getStatusCode());
        System.out.println("Nyt articleID = " + articleId);
        assertTrue(articleId > 0, "API'et skal returnere et positivt artikel-ID.");
        assertEquals("/api/articles/" + articleId, response.getHeaders().getFirst("Location"));
    }
}
