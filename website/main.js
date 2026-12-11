// Make json object here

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
                this.responsedata = response.data
                this.title = "Test title"
                this.description = "Test description"
                this.authors = "Test authors"
                this.content = "Test content"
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


  