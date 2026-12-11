// Make json object here

const API = "https://api.adviceslip.com/advice" // WIP, add API path here

const app = {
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


  