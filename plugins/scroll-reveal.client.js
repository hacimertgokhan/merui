export default defineNuxtPlugin((nuxtApp) => {
  nuxtApp.vueApp.directive('reveal', {
    mounted(el, binding) {
      const opts = binding.value || {}
      const delay   = opts.delay    ?? 0
      const dy      = opts.dy       ?? 18
      const dur     = opts.duration ?? 520

      el.style.opacity   = '0'
      el.style.transform = `translateY(${dy}px)`
      el.style.transition = [
        `opacity ${dur}ms cubic-bezier(0.25, 0.46, 0.45, 0.94) ${delay}ms`,
        `transform ${dur}ms cubic-bezier(0.25, 0.46, 0.45, 0.94) ${delay}ms`,
      ].join(', ')

      const io = new IntersectionObserver(
        (entries) => {
          entries.forEach(entry => {
            if (entry.isIntersecting) {
              el.style.opacity   = '1'
              el.style.transform = 'translateY(0)'
              io.unobserve(el)
            }
          })
        },
        { threshold: 0.08, rootMargin: '0px 0px -32px 0px' },
      )
      io.observe(el)
    },
  })
})
