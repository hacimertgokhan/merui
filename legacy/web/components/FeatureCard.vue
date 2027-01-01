<script setup>
defineProps({
  title:       { type: String, required: true },
  description: { type: String, required: true },
  meta:        { type: String, default: '' },
})
</script>

<template>
  <article class="feature-card">
    <p v-if="meta" class="feature-card__meta">{{ meta }}</p>
    <h3 class="feature-card__title">{{ title }}</h3>
    <p class="feature-card__body">{{ description }}</p>
  </article>
</template>

<style scoped>
.feature-card {
  display: grid;
  gap: var(--spacing-8);
  min-height: 160px;
  padding: var(--spacing-20) var(--spacing-20);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-cards);
  background: var(--surface-card);
  box-shadow: var(--shadow-subtle-2);
  transition: border-color 0.15s, background 0.15s;
}

.feature-card:hover {
  border-color: rgba(157, 145, 214, 0.45);
  background: var(--surface-raised);
}

.feature-card__meta {
  margin: 0;
  color: var(--color-primary);
  font-family: var(--font-zed-mono);
  font-size: 10px;
  letter-spacing: 0.07em;
  line-height: 1.5;
  text-transform: uppercase;
  opacity: 0.8;
}

.feature-card__title {
  margin: 0;
  color: var(--color-off-black-text);
  font-family: var(--font-plex-serif);
  font-size: 18px;
  font-weight: 400;
  letter-spacing: -0.3px;
  line-height: 1.3;
}

.feature-card__body {
  margin: 0;
  color: var(--color-carbon-gray);
  font-size: 13px;
  line-height: 1.65;
}
</style>
