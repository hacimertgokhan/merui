<script setup>
const containerRef = ref(null)
const svgWidth = ref(1200)
const pathD = ref('M 0 35 Q 600 35 1200 35')

let rafId = null
let currentQx = 600
let currentQy = 35
let targetQx = 600
let targetQy = 35

function lerp(a, b, t) {
  return a + (b - a) * t
}

function tick() {
  currentQx = lerp(currentQx, targetQx, 0.07)
  currentQy = lerp(currentQy, targetQy, 0.07)
  const w = svgWidth.value
  pathD.value = `M 0 35 Q ${currentQx.toFixed(1)} ${currentQy.toFixed(1)} ${w} 35`
  rafId = requestAnimationFrame(tick)
}

function onMouseMove(e) {
  const el = containerRef.value
  if (!el) return
  const rect = el.getBoundingClientRect()
  const x = e.clientX - rect.left
  const y = e.clientY - rect.top
  const dist = Math.abs(y - 35)
  if (dist > 140) {
    targetQx = svgWidth.value / 2
    targetQy = 35
    return
  }
  const strength = Math.max(0, 1 - dist / 140)
  targetQx = Math.max(0, Math.min(svgWidth.value, x))
  targetQy = 35 + (y - 35) * strength * 0.8
}

function onMouseLeave() {
  targetQx = svgWidth.value / 2
  targetQy = 35
}

onMounted(() => {
  svgWidth.value = containerRef.value?.offsetWidth || 1200
  currentQx = svgWidth.value / 2
  targetQx = svgWidth.value / 2
  tick()
  window.addEventListener('mousemove', onMouseMove)
  containerRef.value?.addEventListener('mouseleave', onMouseLeave)
})

onUnmounted(() => {
  if (rafId) cancelAnimationFrame(rafId)
  window.removeEventListener('mousemove', onMouseMove)
})
</script>

<template>
  <div ref="containerRef" class="magnetic-line">
    <svg
      :viewBox="`0 0 ${svgWidth} 70`"
      preserveAspectRatio="none"
      class="magnetic-line__svg"
      aria-hidden="true"
    >
      <path
        :d="pathD"
        stroke="var(--color-light-gray-border)"
        stroke-width="1.5"
        fill="none"
        stroke-linecap="round"
      />
    </svg>
    <p class="magnetic-line__hint">Çizgiye dokunun</p>
  </div>
</template>

<style scoped>
.magnetic-line {
  position: relative;
  width: 100%;
  cursor: crosshair;
}

.magnetic-line__svg {
  display: block;
  width: 100%;
  height: 70px;
}

.magnetic-line__hint {
  position: absolute;
  bottom: 4px;
  left: 50%;
  transform: translateX(-50%);
  margin: 0;
  color: var(--color-medium-gray);
  font-family: var(--font-zed-mono);
  font-size: 10px;
  letter-spacing: 0.05em;
  pointer-events: none;
}
</style>
