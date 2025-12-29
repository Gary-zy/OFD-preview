import { createApp } from 'vue'
import { createRouter, createWebHistory } from 'vue-router'
import App from './App.vue'
import OfdView from './views/OfdView.vue'

import './assets/main.css'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', redirect: '/ofd' },
    { path: '/ofd', component: OfdView }
  ]
})

const app = createApp(App)
app.use(router)
app.mount('#app')
