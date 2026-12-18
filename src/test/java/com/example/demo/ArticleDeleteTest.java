package com.example.demo;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.client.RestClient;

import static org.junit.jupiter.api.Assertions.assertEquals;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class ArticleDeleteTest {
    @LocalServerPort
    private int port;

    @Test
    void deleteArticleFromSqlite() {
        int articleId = 2; //id for the article to delete

        System.out.println("DELETE /api/articles/" + articleId);

        ResponseEntity<Void> response = RestClient.create()
                .delete()
                .uri("http://127.0.0.1:" + port + "/api/articles/{id}", articleId)
                .retrieve()
                .toBodilessEntity();

        assertEquals(HttpStatus.NO_CONTENT, response.getStatusCode());
        System.out.println("Slettet artikel " + articleId + " -> " + response.getStatusCode());
    }
}