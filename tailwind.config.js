export default {
  content: [
    './components/**/*.{vue,js,ts}',
    './layouts/**/*.vue',
    './pages/**/*.vue',
    './app.vue',
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: '#9D91D6',
          hover: '#B3A9E2',
        },
        surface: {
          card: '#13152A',
          raised: '#181B2E',
        },
      },
      fontFamily: {
        sans: ['Poppins', 'sans-serif'],
        mono: ['IBM Plex Mono', 'monospace'],
      },
    },
  },
  plugins: [],
}