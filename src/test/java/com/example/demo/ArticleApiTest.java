package com.example.demo;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.client.RestClient;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class ArticleApiTest {

    @LocalServerPort
    private int port;

    @Test
    void getArticleFromSqlite() {
        int articleId = 3;
        String expectedTitle = "The art of building a news website";

        ResponseEntity<Article> response = RestClient.create()
                .get()
                .uri("http://localhost:" + port + "/api/articles/" + articleId)
                .retrieve()
                .toEntity(Article.class);

        assertEquals(HttpStatus.OK, response.getStatusCode());

        Article article = response.getBody();
        assertNotNull(article);
        assertEquals(articleId, article.articleId());
        assertEquals(expectedTitle, article.title());
        assertNotNull(article.authors());
        assertNotNull(article.categoryIds());

        System.out.println(article);
    }
}
