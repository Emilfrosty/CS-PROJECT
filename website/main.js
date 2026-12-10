// Make json object here

const API = "https://api.adviceslip.com/advice" // WIP, add API path here

const app = Vue.createApp({
    data() {
        return {
            responsedata: {}
        }
    },
    methods: {
        async fetchAPI() {
            await axios.get(API)
            .then((response)=>{
                console.log("Repsonse!!")
                this.responsedata = response.data
                this.responsedata = "testTHEN"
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
  })

const mountedApp = Vue.createApp(app).mount('#app')

mountedApp.fetchAPI()
console.log("aaa")
  