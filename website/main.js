

// JSON STUFF HERE (remove later)

// This json string doesnt work
//const jsonString = "{ 'arid':1, 'authors': [ {'firstName':'Nova Ravn Rasmussen','lastName':'Sewerin'} {'firstName':'Emil Frost','lastName':'Andersen'} ], 'title':'Poop', 'description':'Yep, that\'s poop!', 'content':'There\'s a lot of poop', 'publishedAt':'20 October 2026 16:48 UTC' } "

// This json string 100% works
//const jsonString = '{"title":"TESTING"}';

// This json string also 100% works
const jsonString = '{"title":"Test title", "description":"Test description", "authors":[{"firstName":"Nova Ravn Rasmussen","lastName":"Sewerin"}, {"firstName":"Emil Frost","lastName":"Andersen"}, {"firstName":"Mikkel Gliese","lastName":"Poulsen"}], "content":"Test content"}';

// json parse!
const jsonObject = JSON.parse(jsonString);



const API = "https://api.adviceslip.com/advice" // WIP, add API path here

const app = {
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
        async fetchAPI() {
            await axios.get(API)
            .then((response)=>{
                console.log("Repsonse!!")
                this.responsedata = response.data // For testing purposes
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
            })
            .catch((error)=>{
                console.log(error)
                this.responsedata = "testERROR"
            })
            // This is where we fetch the api
        }
    },
    mounted(){
        console.log("Mounted!")
        this.fetchAPI()
    }
  }

const mountedApp = Vue.createApp(app).mount('#app')


  