package com.example.demo;

import java.util.List;
import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.setup.MockMvcBuilders.standaloneSetup;

class ArticleControllerTest {

    private final TestRepository articles = new TestRepository();
    private final MockMvc api = standaloneSetup(new ArticleController(articles)).build();

    @Test
    void getArticleReturnsArticleAsJson() throws Exception {
        api.perform(get("/api/articles/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.articleId").value(1))
                .andExpect(jsonPath("$.title").value("overskrift"))
                .andExpect(jsonPath("$.authors[0].firstName").value("Nova"));
    }

    @Test
    void getArticleReturns404ForUnknownId() throws Exception {
        api.perform(get("/api/articles/999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void postArticleCreatesArticle() throws Exception {
        String json = """
                {
                    "title": "overskrift",
                    "description": "beskrivelse",
                    "content": "tekst",
                    "authorIds": [2],
                    "categoryIds": [3]
                }
                """;

        api.perform(post("/api/articles")
                .contentType(MediaType.APPLICATION_JSON)
                .content(json))
                    .andExpect(status().isCreated())
                    .andExpect(header().string("Location", "/api/articles/1"))
                    .andExpect(jsonPath("$.articleId").value(1));

                    
        CreateArticle expected = new CreateArticle(
                "overskrift", "beskrivelse", "tekst",
                List.of(2), List.of(3)
        );
        assertEquals(expected, articles.lastCreated);
    }

    private static class TestRepository implements ArticleRepository {
        private CreateArticle lastCreated;

        @Override
        public int create(CreateArticle input) {
            lastCreated = input;
            return 1;
        }

        @Override
        public Optional<Article> findById(int articleId) {
            if (articleId != 1) {
                return Optional.empty();
            }

            return Optional.of(new Article(
                    1,
                    "overskrift",
                    "beskrivelse",
                    "tekst",
                    List.of(new Author(2, "Nova", "Sewerin")),
                    List.of(3),
                    "2026-10-20T16:48:00Z"
            ));
        }

        @Override
        public boolean deleteById(int articleId) {
            throw new UnsupportedOperationException("DELETE testes separat i ArticleDeleteTest.");
        }
    
    
     @Override
        public List<Integer> findAllIds() {
            return List.of(42);
        }
    }
}