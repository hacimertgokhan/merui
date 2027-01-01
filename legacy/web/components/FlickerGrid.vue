<script setup>
const props = defineProps({
  cols: { type: Number, default: 32 },
  rows: { type: Number, default: 9 },
})

const cells = ref([])

onMounted(() => {
  cells.value = Array.from({ length: props.cols * props.rows }, (_, i) => ({
    id: i,
    delay: `${(Math.random() * 6).toFixed(2)}s`,
    duration: `${(Math.random() * 3 + 1.8).toFixed(2)}s`,
  }))
})
</script>

<template>
  <div class="flicker-grid" :style="{ '--cols': cols }">
    <span
      v-for="cell in cells"
      :key="cell.id"
      class="flicker-grid__cell"
      :style="{ '--delay': cell.delay, '--dur': cell.duration }"
    />
  </div>
</template>

<style scoped>
.flicker-grid {
  display: grid;
  grid-template-columns: repeat(var(--cols), 1fr);
  gap: 4px;
  pointer-events: none;
  user-select: none;
}

@keyframes flicker {
  0%, 85%, 100% {
    opacity: 0.1;
    background: var(--color-light-gray-border);
    box-shadow: none;
  }
  92% {
    opacity: 0.85;
    background: var(--color-sky-blue);
    box-shadow: 0 0 10px rgba(43, 127, 255, 0.45);
  }
}

.flicker-grid__cell {
  aspect-ratio: 1;
  border-radius: 999px;
  background: var(--color-light-gray-border);
  opacity: 0.1;
  animation: flicker var(--dur, 2.5s) var(--delay, 0s) ease-in-out infinite;
}
</style>
