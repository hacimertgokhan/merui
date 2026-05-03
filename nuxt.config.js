export default defineNuxtConfig({
  compatibilityDate: '2024-11-01',
  css: ['~/design/variables.css', '~/assets/css/main.css'],
  devtools: { enabled: true },
  app: {
    head: {
      htmlAttrs: { lang: 'tr' },
      title: 'Mer UI — Vue 3 Bileşen Kütüphanesi',
      titleTemplate: '%s — Mer UI',
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        { name: 'description', content: 'Mer UI, Nuxt 3 için hazırlanmış token tabanlı Vue bileşen kütüphanesi. CSS token sistemi ile hızlı ve tutarlı arayüz geliştirme.' },
        { name: 'keywords', content: 'Vue 3, Nuxt 3, UI Components, CSS Tokens, Vue bileşenleri, frontend, web geliştirme' },
        { name: 'author', content: 'Hacimert Gökhan' },
        { name: 'robots', content: 'index, follow' },
        { property: 'og:title', content: 'Mer UI — Vue 3 Bileşen Kütüphanesi' },
        { property: 'og:description', content: 'Nuxt 3 için hazırlanmış, token tabanlı Vue bileşen kütüphanesi. CSS token sistemi ile hızlı arayüz geliştirme.' },
        { property: 'og:type', content: 'website' },
        { property: 'og:url', content: 'https://merui.dev' },
        { property: 'og:image', content: '/OnlyLogo.png' },
        { property: 'twitter:card', content: 'summary_large_image' },
        { property: 'twitter:title', content: 'Mer UI — Vue 3 Bileşen Kütüphanesi' },
        { property: 'twitter:description', content: 'Nuxt 3 için hazırlanmış, token tabanlı Vue bileşen kütüphanesi.' },
        { name: 'theme-color', content: '#9D91D6' },
      ],
      link: [
        { rel: 'icon', type: 'image/png', href: '/OnlyLogo.png' },
        { rel: 'apple-touch-icon', href: '/OnlyLogo.png' },
        { rel: 'preconnect', href: 'https://fonts.googleapis.com' },
        { rel: 'preconnect', href: 'https://fonts.gstatic.com', crossorigin: '' },
        {
          rel: 'stylesheet',
          href: 'https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=Poppins:wght@300;400;500;600&display=swap',
        },
      ],
    },
  },
  site: {
    url: 'https://merui.dev',
    name: 'Mer UI',
    description: 'Vue 3 bileşen kütüphanesi',
  },
})
