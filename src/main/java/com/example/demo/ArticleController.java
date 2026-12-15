package com.example.demo;

import java.net.URI;
import java.util.List;
import java.util.Optional;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/articles")
public class ArticleController {

    private final ArticleRepository articles;

    public ArticleController(ArticleRepository articles) {
        this.articles = articles;
    }

    
    @PostMapping
    public ResponseEntity<CreatedArticle> postArticle(@RequestBody CreateArticle input) {
        int id = articles.create(input);

        return ResponseEntity
                .created(URI.create("/api/articles/" + id))
                .body(new CreatedArticle(id));
    }

   
    @GetMapping("/{articleId}")
    public ResponseEntity<Article> getArticle(@PathVariable("articleId") int articleId) {
        return ResponseEntity.of(articles.findById(articleId));
    }
}


record CreateArticle(
        String title, String description, String content,
        List<Integer> authorIds, List<Integer> categoryIds
) {}


record CreatedArticle(int articleId) {}

record Author(int authorId, String firstName, String lastName) {}

record Article(
        int articleId, String title, String description, String content,
        List<Author> authors, List<Integer> categoryIds, String publishedAt
) {}


interface ArticleRepository {
    int create(CreateArticle input);
    Optional<Article> findById(int articleId);
}
