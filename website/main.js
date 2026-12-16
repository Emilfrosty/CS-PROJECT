

// JSON STUFF HERE (remove later)

// This json string doesnt work
//const jsonString = "{ 'arid':1, 'authors': [ {'firstName':'Nova Ravn Rasmussen','lastName':'Sewerin'} {'firstName':'Emil Frost','lastName':'Andersen'} ], 'title':'Poop', 'description':'Yep, that\'s poop!', 'content':'There\'s a lot of poop', 'publishedAt':'20 October 2026 16:48 UTC' } "

// This json string 100% works
//const jsonString = '{"title":"TESTING"}';

// This json string also 100% works
const jsonString = '{"title":"Test title", "description":"Test description", "authors":[{"firstName":"Nova Ravn Rasmussen","lastName":"Sewerin"}, {"firstName":"Emil Frost","lastName":"Andersen"}, {"firstName":"Mikkel Gliese","lastName":"Poulsen"}], "content":"Test content"}';
const jsonDummyData = '{"title":"RUC students learn how to use Vue.js and Axios", "description":"In a small group room at Roskilde University, a group of 3 students have finally managed to learn how Vue.js and Axios work.", "authors":[{"firstName":"Nova Ravn Rasmussen","lastName":"Sewerin"}, {"firstName":"Emil Frost","lastName":"Andersen"}, {"firstName":"Mikkel Gliese","lastName":"Poulsen"}], "content":"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam eget lacinia odio. Cras posuere auctor libero, at blandit tellus pulvinar vel. Aliquam posuere dictum urna sed laoreet. Donec sit amet finibus arcu. Praesent tortor risus, porttitor semper urna vitae, hendrerit mollis mauris. Nunc tristique nec nisi sed elementum. Nunc aliquam in massa non sodales. Nam rutrum metus orci, nec euismod nisi aliquam nec. Praesent magna erat, ultricies in lorem eget, tempus fermentum nibh. Nulla nec fermentum lacus. Pellentesque eu purus ut diam facilisis gravida eu quis enim.\\n\\nPellentesque tincidunt vel erat vel congue. Nam quis luctus est, eu commodo orci. Vivamus ac dui eget elit auctor porttitor vitae et nulla. Integer feugiat posuere libero ac pretium. Proin ut ipsum ex. Aenean eu sollicitudin ligula. Praesent ut odio volutpat, lacinia lacus in, consectetur turpis. Nullam posuere ante leo, eu imperdiet purus rutrum eget. Nullam efficitur orci vel malesuada pellentesque. Nullam ac augue sagittis, scelerisque elit ac, commodo orci\\n\\nVestibulum maximus tortor viverra, viverra erat at, facilisis sem. Sed sed porta tortor, non lobortis ipsum. Phasellus non nibh vitae ipsum tempus varius a sed diam. Nulla scelerisque tortor a sapien tincidunt, quis gravida ante aliquet. Ut sed enim non dolor suscipit dignissim quis nec eros. Aliquam erat volutpat. Pellentesque sed ultricies nisi, ac tincidunt justo. Praesent id sapien elit. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam a tincidunt turpis, sed condimentum ante. Nullam efficitur semper metus sit amet mattis. Nulla sollicitudin ex ut auctor porta. Fusce luctus, justo id venenatis efficitur, ligula ex dignissim lacus, nec dignissim tortor nulla sit amet mauris. Phasellus ac auctor dolor. Aliquam pretium ac purus quis dignissim."}';

// json parse!
const jsonObject = JSON.parse(jsonDummyData);



const testAPI = "https://api.adviceslip.com/advice" // WIP, add API path here
const API = "http://127.0.0.1:8080/api" // Actual API

const articleApp = {
    data() {
        return {
            responsedata: {},
            title: {},
            description: {},
            author: {},
            content: {}
        }
    },
    methods: {
        // Test API method
        async fetchTestAPI() {
            await axios.get(testAPI)
            .then((response)=>{
                console.log("Repsonse!!")
                //this.responsedata = response.data // For testing purposes
                this.title = jsonObject.title
                this.description = jsonObject.description

                // For loop adding all the author names to this.authors
                this.authors = ""
                for (i = 0; i < jsonObject.authors.length; i++) {
                    this.authors += jsonObject.authors[i].firstName
                    this.authors += " "
                    this.authors += jsonObject.authors[i].lastName
                    if (i+1 < jsonObject.authors.length) {
                        this.authors += ", "
                    }
                }
                
                this.content = jsonObject.content

                document.title = jsonObject.title; // Changes the <title> tag
            })
            .catch((error)=>{
                console.log(error)
                this.responsedata = "testERROR"
            })
            // This is where we fetch the api
        },

        // Get article
        async getArticle(articleID) {
            await axios.get(API + "/articles/" + articleID)
            .then((response)=>{
                this.responsedata = response.data // For testing purposes

                this.title = response.data.title
                this.description = response.data.description

                // For loop adding all the author names to this.authors
                this.authors = ""
                for (i = 0; i < response.data.authors.length; i++) {
                    this.authors += response.data.authors[i].firstName
                    this.authors += " "
                    this.authors += response.data.authors[i].lastName
                    if (i+1 < response.data.authors.length) {
                        this.authors += ", "
                    }
                }
                
                this.content = response.data.content

                document.title = response.data.title; // Changes the <title> tag
            })
            .catch((error)=>{
                console.log(error)
            })
        }
    },
    mounted(){
        console.log("Mounted!")
        //this.fetchTestAPI()

        const queryString = window.location.search;
        console.log(queryString);
        const urlParams = new URLSearchParams(queryString);
        articleID = urlParams.get("articleID")
        console.log(articleID)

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
        async getArticles() {
            let articles = [
                //"articles":[]
            ]
            
            // Debug test
            /*await axios.get(API + "/articles/")
            .then((response)=>{
                console.log(response.data)
            })
            .catch((error)=>{
                console.log("Help our code is cooked")
                console.log(error)
            })*/

            
            // This for loop is currently set to loop until a hardcoded number (10), but should be the length of the array of article ids.
            // This cant be fixed until we have a get request that gets all article ids
            // The current version causes a lot of lag, since we have to iterate through unnecessarily many ids that dont even exist
            for (i = 1; i <= 10; i++) {
                await axios.get(API + "/articles/" + i)
                .then((response)=>{
                    articles.push(response.data)
                })
                .catch((error)=>{
                    console.log(error)
                })
            }
            
            // Reverses the order of the articles
            let sortedArticles = articles.reverse();
            console.log(sortedArticles)

            this.articles = sortedArticles
        }
    },
    mounted(){
        this.getArticles()
    }
}


const mountedArticleApp = Vue.createApp(articleApp).mount('#articleApp')
const mountedIndexApp = Vue.createApp(indexApp).mount("#indexApp")

  