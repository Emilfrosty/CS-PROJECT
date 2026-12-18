const API = "http://127.0.0.1:8080/api" // Path for our API (hosted locally)

const articleApp = {
    data() {
        return {
            article: {}
        }
    },
    methods: {
        // Get article
        async getArticle(articleID) {
            await axios.get(API + "/articles/" + articleID)
            .then((response)=>{
                this.article = response.data
                document.title = response.data.title; // Changes the <title> tag
            })
            .catch((error)=>{
                console.log(error)
            })
        },

        // Delete article
        async deleteArticle() {
            const queryString = window.location.search;
            //console.log(queryString);
            const urlParams = new URLSearchParams(queryString);
            articleID = urlParams.get("articleID")
            //console.log(articleID)

            await axios.delete(API + "/articles/" + articleID)
            .then((response)=>{
                console.log(response.data)
            })
            .catch((error)=>{
                console.error(error)
            })
            .finally(()=>{
                console.log("Delete request completed.")
                window.location.replace("index.html")
            })
        }
    },
    mounted(){
        // Gets articleID parameter from url
        const queryString = window.location.search;
        console.log(queryString);
        const urlParams = new URLSearchParams(queryString);
        articleID = urlParams.get("articleID")
        console.log(articleID)

        // Calls getArticle with the articleID from the URL
        this.getArticle(articleID)
    }
}

const indexApp = {
    data() {
        return {
            articles: {}
        }
    },
    methods: {
        // Get all articles in reverse order by article ID
        async getArticles() {
            let articles = [
            ]
            
            // Used to store articleIDs
            let articleIDs

            // Gets all article ids
            await axios.get(API + "/articles/ids")
            .then((response)=>{
                articleIDs = response.data
                console.log(articleIDs)
            })
            .catch((error)=>{
                console.log(error)
            })

            // Reverses order of articleIDs
            articleIDs.reverse()

            // Loops through all articleIDs and gets their articles
            for (i = 0; i < articleIDs.length; i++) {
                await axios.get(API + "/articles/" + articleIDs[i])
                .then((response)=>{
                    articles.push(response.data)
                })
                .catch((error)=>{
                    console.log(error)
                })
            }

            this.articles = articles
        },

        // Post new article
        async postArticle(title, description, content, authorIDs, categoryIDs) {
            console.log("POST request (article)")
            console.log("Title: " + title)
            console.log("Description: " + description)
            console.log("Content: " + content)
            console.log("AuthorsIDs: " + authorIDs)
            console.log("CategoryIDs: " + categoryIDs)
            
            await axios.post(API + "/articles", {
                title: title,
                description: description,
                content: content,
                authorIds: authorIDs,
                categoryIds: categoryIDs
            })
            .then((response)=>{
                console.log(response.data)
                window.location.replace("article.html?articleID="+response.data.articleId)
            })
            .catch((error)=>{
                console.error(error)
            })
            .finally(()=>{
                console.log("Post request completed")
            })
        }
    },
    mounted(){
        this.getArticles()
    }
}


const mountedArticleApp = Vue.createApp(articleApp).mount('#articleApp')
const mountedIndexApp = Vue.createApp(indexApp).mount("#indexApp")

  